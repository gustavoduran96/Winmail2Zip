import { simpleParser } from 'mailparser';

export interface ExtractedFile {
  fileName: string;
  data: Buffer;
  contentType: string;
  size: number;
}

export interface DecodedContainer {
  subject?: string | undefined;
  body?: string | undefined;
  files: ExtractedFile[];
  containerSize: number;
}

/**
 * Decodificador universal que puede extraer archivos de diferentes tipos de contenedores
 * Incluye soporte para TNEF, archivos comprimidos, y contenedores personalizados
 */
export async function decodeUniversalContainer(fileBuffer: Buffer): Promise<DecodedContainer | null> {
  try {

    const result: DecodedContainer = {
      files: [],
      containerSize: fileBuffer.length
    };

    // 1. Buscar firma TNEF estándar
    const tnefSignature = Buffer.from([0x57, 0x4E, 0x45, 0x46]); // "WNEF"
    const tnefIndex = fileBuffer.indexOf(tnefSignature);

    if (tnefIndex !== -1) {
      return await decodeStandardTNEF(fileBuffer, tnefIndex);
    }

    // 2. Buscar archivos embebidos por firmas
    const extractedFiles = await extractFilesBySignatures(fileBuffer);

    if (extractedFiles.length > 0) {
      result.files = extractedFiles;
      return result;
    }

    // 3. Intentar decodificar como correo MIME
    try {
      const mailData = await simpleParser(fileBuffer);
      if (mailData.attachments && mailData.attachments.length > 0) {

        result.subject = mailData.subject || undefined;
        result.body = (mailData.text || mailData.html) || undefined;

        for (const attachment of mailData.attachments) {
          if (attachment.content) {
            result.files.push({
              fileName: attachment.filename || `attachment_${result.files.length}`,
              data: Buffer.from(attachment.content),
              contentType: attachment.contentType || 'application/octet-stream',
              size: attachment.content.length
            });
          }
        }

        return result;
      }
    } catch (mimeError) {
      console.error('Error decoding MIME:', mimeError);
    }
    // 4. Búsqueda final de patrones de texto
    const textPatterns = ['Subject:', 'From:', 'To:', 'Date:', 'Content-Type:', 'MIME-Version:'];
    let hasTextContent = false;

    textPatterns.forEach(pattern => {
      const index = fileBuffer.indexOf(pattern);
      if (index !== -1) {
        hasTextContent = true;
      }
    });

    if (hasTextContent) {
      result.files.push({
        fileName: 'extracted_content.txt',
        data: fileBuffer,
        contentType: 'text/plain',
        size: fileBuffer.length
      });
    }

    if (result.files.length === 0) {
      return null;
    }

    return result;

  } catch (error) {
    return null;
  }
}

/**
 * Decodifica un TNEF estándar
 */
async function decodeStandardTNEF(fileBuffer: Buffer, startIndex: number): Promise<DecodedContainer | null> {
  try {

    const result: DecodedContainer = {
      files: [],
      containerSize: fileBuffer.length
    };

    let offset = startIndex;

    while (offset < fileBuffer.length - 8) {
      try {
        // Leer el nivel del atributo
        //const attrLevel = fileBuffer.readUInt8(offset);

        // Leer el ID del atributo
        const attrId = fileBuffer.readUInt16LE(offset + 1);

        // Leer la longitud del atributo
        const attrLength = fileBuffer.readUInt32LE(offset + 3);

        // Verificar que la longitud sea razonable
        if (attrLength > 0 && attrLength < 1000000 && offset + 7 + attrLength <= fileBuffer.length) {
          // Leer los datos del atributo
          const attrData = fileBuffer.slice(offset + 7, offset + 7 + attrLength);

          // Procesar atributos específicos
          if (attrId === 0x8000) { // Subject
            result.subject = attrData.toString('utf8').replace(/\0/g, '');
          } else if (attrId === 0x8001) { // Body
            result.body = attrData.toString('utf8').replace(/\0/g, '');
          } else if (attrId === 0x8008) { // Attachment
            // Extraer archivo adjunto
            const fileName = `tnef_attachment_${attrId.toString(16)}.bin`;
            result.files.push({
              fileName,
              data: attrData,
              contentType: 'application/octet-stream',
              size: attrData.length
            });
          }

          offset += 7 + attrLength;
        } else {
          break;
        }

      } catch (readError) {
        break;
      }
    }

    return result;

  } catch (error) {
    return null;
  }
}

/**
 * Extrae archivos basándose en firmas conocidas
 */
async function extractFilesBySignatures(fileBuffer: Buffer): Promise<ExtractedFile[]> {
  const files: ExtractedFile[] = [];

  // Definir firmas de archivo conocidas
  const signatures = {
    'ZIP': [0x50, 0x4B, 0x03, 0x04],
    'PNG': [0x89, 0x50, 0x4E, 0x47],
    'JPEG': [0xFF, 0xD8, 0xFF],
    'GIF': [0x47, 0x49, 0x46],
    'PDF': [0x25, 0x50, 0x44, 0x46],
    'DOC': [0xD0, 0xCF, 0x11, 0xE0],
    'XLS': [0xD0, 0xCF, 0x11, 0xE0],
    'PPT': [0xD0, 0xCF, 0x11, 0xE0]
  };

  Object.entries(signatures).forEach(([format, signature]) => {
    let index = 0;
    let fileCount = 0;

    while (true) {
      index = fileBuffer.indexOf(Buffer.from(signature), index);
      if (index === -1) break;

      // Determinar el final del archivo
      let fileEnd = index;

      if (format === 'PNG') {
        // Buscar el final del PNG (IEND chunk)
        const iendSignature = Buffer.from([0x49, 0x45, 0x4E, 0x44]);
        const iendIndex = fileBuffer.indexOf(iendSignature, index);
        if (iendIndex !== -1) {
          fileEnd = iendIndex + 8; // IEND + CRC
        }
      } else if (format === 'JPEG') {
        // Buscar el final del JPEG (FF D9)
        const jpegEnd = Buffer.from([0xFF, 0xD9]);
        const jpegEndIndex = fileBuffer.indexOf(jpegEnd, index);
        if (jpegEndIndex !== -1) {
          fileEnd = jpegEndIndex + 2;
        }
      } else if (format === 'ZIP') {
        // Para ZIP, buscar el final del archivo central directory
        // Esto es más complejo, por ahora usamos un tamaño máximo
        fileEnd = Math.min(index + 1000000, fileBuffer.length);
      } else {
        // Para otros formatos, usar un tamaño máximo razonable
        fileEnd = Math.min(index + 1000000, fileBuffer.length);
      }

      if (fileEnd > index) {
        const fileName = `extracted_${format}_${index}_${fileCount}.${format.toLowerCase()}`;
        const fileData = fileBuffer.slice(index, fileEnd);

        files.push({
          fileName,
          data: fileData,
          contentType: getContentType(format),
          size: fileData.length
        });

        fileCount++;
      }

      index += signature.length;
    }
  });

  return files;
}

/**
 * Obtiene el tipo de contenido MIME para un formato de archivo
 */
function getContentType(format: string): string {
  const mimeTypes: Record<string, string> = {
    'ZIP': 'application/zip',
    'PNG': 'image/png',
    'JPEG': 'image/jpeg',
    'GIF': 'image/gif',
    'PDF': 'application/pdf',
    'DOC': 'application/msword',
    'XLS': 'application/vnd.ms-excel',
    'PPT': 'application/vnd.ms-powerpoint'
  };

  return mimeTypes[format] || 'application/octet-stream';
}
