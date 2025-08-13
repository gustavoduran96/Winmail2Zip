const fs = require('fs');
const path = require('path');

async function debugTNEF() {
  try {

    // Leer el archivo winmail-1.dat
    const filePath = path.join(__dirname, 'winmail-1.dat');
    const fileBuffer = fs.readFileSync(filePath);

    // Verificar header TNEF
    const header = fileBuffer.slice(0, 4);

    // Importar la librería node-tnef
    const TNEFParser = require('node-tnef');

    // Probar la función parse con callback

    const result = await new Promise((resolve, reject) => {
      TNEFParser.parse(fileBuffer, (err, tnefData) => {
        if (err) {
          reject(err);
          return;
        }

        if (tnefData.attachments && tnefData.attachments.length > 0) {
          tnefData.attachments.forEach((attachment, index) => {
          });
        }

        resolve(tnefData);
      });
    });

  } 
}

debugTNEF();
