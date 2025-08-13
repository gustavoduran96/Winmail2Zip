declare module 'node-tnef' {
  interface TNEFAttachment {
    name: string;
    content: Buffer | Uint8Array;
    data?: Buffer | Uint8Array;
    contentType?: string;
  }

  interface TNEFData {
    attachments: TNEFAttachment[];
    subject?: string | undefined;
    body?: string | undefined;
  }

  export function parse(buffer: Buffer, callback: (err: any, data: TNEFData) => void): void;
  export function parseBuffer(buffer: Buffer, callback: (err: any, data: TNEFData) => void): void;
}
