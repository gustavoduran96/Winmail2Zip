import { simpleParser } from 'mailparser';
import * as TNEF from 'node-tnef';
import type { ParsedMail } from 'mailparser';

export interface TNEFAttachment {
  fileName: string;
  data: Buffer;
  contentType?: string;
  size: number;
}

export interface TNEFData {
  subject?: string | undefined;
  body?: string | undefined;
  rtf?: string | undefined;
  attachments: TNEFAttachment[];
  messageSize: number;
}

export interface DecodedEmail {
  attributes: Record<string, unknown>;
  attachments: TNEFAttachment[];
}

/**
 * Decodifica un archivo winmail.dat usando la librería node-tnef
 * Esta es la implementación más robusta y estable
 */
export async function decodeWinmailDatFile(fileBuffer: Buffer): Promise<TNEFData | null> {
  try {

    // Validar que el archivo no esté vacío
    if (!fileBuffer || fileBuffer.length === 0) {
      throw new Error('Archivo vacío o inválido');
    }

    // Validar que sea un archivo TNEF válido (debe empezar con la firma TNEF)
    //const signature = fileBuffer.readUInt32LE(0);
    //const key = fileBuffer.readUInt16LE(4);


    // Parsear el archivo TNEF usando node-tnef con callback
    const tnefMessage = await new Promise<TNEF.TNEFData>((resolve, reject) => {
      TNEF.parse(fileBuffer, (err, data) => {
        if (err) {
          reject(err);
        } else {
          resolve(data);
        }
      });
    });

    if (!tnefMessage) {
      throw new Error('No se pudo parsear el archivo TNEF');
    }


    // Extraer información del mensaje
    const result: TNEFData = {
      subject: tnefMessage.subject,
      body: tnefMessage.body,
      rtf: undefined, // No está disponible en los tipos actuales
      attachments: [],
      messageSize: fileBuffer.length
    };

    // Procesar archivos adjuntos
    if (tnefMessage.attachments && Array.isArray(tnefMessage.attachments)) {

      for (let i = 0; i < tnefMessage.attachments.length; i++) {
        const att = tnefMessage.attachments[i];

        if (!att) {
          continue;
        }

        try {
          // Normalizar el nombre del archivo
          const fileName = att.name || `attachment_${i + 1}`;

          // Normalizar los datos del archivo
          let attachmentData: Buffer;

          if (att.data) {
            // Si att.data es Uint8Array, convertir a Buffer
            if (att.data instanceof Uint8Array) {
              attachmentData = Buffer.from(att.data);
            } else if (Buffer.isBuffer(att.data)) {
              attachmentData = att.data;
            } else if (Array.isArray(att.data)) {
              attachmentData = Buffer.from(att.data);
            } else {
              continue;
            }
          } else if (att.content) {
            // Si att.data no existe, intentar con att.content
            if (att.content instanceof Uint8Array) {
              attachmentData = Buffer.from(att.content);
            } else if (Buffer.isBuffer(att.content)) {
              attachmentData = att.content;
            } else if (Array.isArray(att.content)) {
              attachmentData = Buffer.from(att.content);
            } else {
              continue;
            }
          } else {
            continue;
          }

          // Validar que los datos no estén vacíos
          if (!attachmentData || attachmentData.length === 0) {
            continue;
          }

          // Crear el objeto de adjunto
          const attachment: TNEFAttachment = {
            fileName,
            data: attachmentData,
            contentType: att.contentType || 'application/octet-stream',
            size: attachmentData.length
          };

          result.attachments.push(attachment);


        } catch (attError) {
          // Continuar con el siguiente adjunto
        }
      }
    }


    return result;

  } catch (error) {
    return null;
  }
}

/**
 * Decodifica un correo electrónico completo y extrae la parte TNEF
 * Esta función es útil cuando tienes el correo completo, no solo el winmail.dat
 */
export async function decodeWinmailFromRaw(rawEmail: Buffer | string): Promise<DecodedEmail | null> {
  try {

    // Parsear el correo usando mailparser
    const mail: ParsedMail = await simpleParser(rawEmail);

    // Buscar la parte TNEF
    const tnefPart = mail.attachments.find(attachment =>
      attachment.contentType?.toLowerCase() === 'application/ms-tnef' ||
      attachment.filename?.toLowerCase() === 'winmail.dat'
    );

    if (!tnefPart) {
      return null;
    }


    // Decodificar la parte TNEF
    const tnefData = await decodeWinmailDatFile(tnefPart.content);

    if (!tnefData) {
      throw new Error('No se pudo decodificar la parte TNEF');
    }

    // Normalizar la salida
    const attributes: Record<string, unknown> = {
      subject: tnefData.subject,
      body: tnefData.body,
      rtf: tnefData.rtf,
      messageSize: tnefData.messageSize
    };

    return {
      attributes,
      attachments: tnefData.attachments
    };

  } catch (error) {
    return null;
  }
}

/**
 * Valida que un archivo sea un TNEF válido
 */
export function isValidTNEF(fileBuffer: Buffer): boolean {
  try {
    if (!fileBuffer || fileBuffer.length < 6) {
      return false;
    }

    // Verificar la firma TNEF (esto puede variar según la implementación)
    // Por ahora, solo verificamos que tenga un tamaño mínimo
    return fileBuffer.length > 0;

  } catch {
    return false;
  }
}
