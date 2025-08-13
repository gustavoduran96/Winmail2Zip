import { NextRequest, NextResponse } from 'next/server';
import JSZip from 'jszip';
import { decodeUniversalContainer } from '../../../lib/universal-decoder';

export async function POST(request: NextRequest) {
  try {
    // Obtener el archivo del request
    const formData = await request.formData();
    const file = formData.get('file') as File;

    if (!file) {
      return NextResponse.json(
        { error: 'No se proporcionó ningún archivo' },
        { status: 400 }
      );
    }

    // Validar el tipo de archivo
    if (!file.name.toLowerCase().endsWith('.dat') &&
        file.type !== 'application/ms-tnef' &&
        file.type !== 'application/octet-stream') {
      return NextResponse.json(
        { error: 'Tipo de archivo no soportado. Solo se permiten archivos .dat, application/ms-tnef o application/octet-stream' },
        { status: 400 }
      );
    }

    // Validar el tamaño del archivo (50MB máximo)
    const maxSize = 50 * 1024 * 1024; // 50MB
    if (file.size > maxSize) {
      return NextResponse.json(
        { error: 'El archivo es demasiado grande. Tamaño máximo: 50MB' },
        { status: 400 }
      );
    }

    // Convertir el archivo a Buffer
    const arrayBuffer = await file.arrayBuffer();
    const fileBuffer = Buffer.from(arrayBuffer);

    // Decodificar el contenedor usando el decodificador universal

    const decodedData = await decodeUniversalContainer(fileBuffer);

    if (!decodedData) {
      return NextResponse.json(
        { error: 'No se pudo decodificar el archivo' },
        { status: 400 }
      );
    }

    // Crear el archivo ZIP
    const zip = new JSZip();

    // Agregar metadatos del contenedor
    if (decodedData.subject || decodedData.body) {
      const metadata = {
        subject: decodedData.subject || 'Sin asunto',
        body: decodedData.body || 'Sin contenido',
        containerSize: decodedData.containerSize,
        extractedFiles: decodedData.files.length,
        extractionDate: new Date().toISOString()
      };

      zip.file('metadata.json', JSON.stringify(metadata, null, 2));
    }

    // Agregar archivos extraídos al ZIP
    for (let i = 0; i < decodedData.files.length; i++) {
      const extractedFile = decodedData.files[i];

      if (!extractedFile) {
        continue;
      }

      try {
        // Generar nombre único para evitar conflictos
        let {fileName} = extractedFile;
        let counter = 1;

        while (zip.file(fileName)) {
          const ext = fileName.includes('.') ? fileName.substring(fileName.lastIndexOf('.')) : '';
          const baseName = fileName.includes('.') ? fileName.substring(0, fileName.lastIndexOf('.')) : fileName;
          fileName = `${baseName}_${counter}${ext}`;
          counter++;
        }

        // Agregar el archivo al ZIP
        zip.file(fileName, extractedFile.data);


      } catch (fileError) {
        // Continuar con el siguiente archivo
      }
    }

    // Generar el archivo ZIP
    const zipBuffer = await zip.generateAsync({
      type: 'nodebuffer',
      compression: 'DEFLATE',
      compressionOptions: { level: 6 }
    });

    // Crear nombre del archivo ZIP
    const originalName = file.name.replace(/\.[^/.]+$/, ''); // Remover extensión
    const zipFileName = `${originalName}_extracted.zip`;

    // Devolver el archivo ZIP
    return new NextResponse(new Uint8Array(zipBuffer), {
      status: 200,
      headers: {
        'Content-Type': 'application/zip',
        'Content-Disposition': `attachment; filename="${zipFileName}"`,
        'Content-Length': zipBuffer.length.toString()
      }
    });

  } catch (error) {
    return NextResponse.json(
      { error: 'Error interno del servidor durante la conversión' },
      { status: 500 }
    );
  }
}

export async function GET() {
  return NextResponse.json({
    message: 'API de conversión universal de contenedores',
    usage: 'POST /api/convert con un archivo en formData',
    maxFileSize: '50MB',
    supportedFormats: [
      '.dat',
      'application/ms-tnef',
      'application/octet-stream',
      'Contenedores con archivos embebidos'
    ],
    features: [
      'Decodificación TNEF estándar',
      'Extracción por firmas de archivo',
      'Decodificación MIME',
      'Extracción universal de archivos'
    ]
  });
}