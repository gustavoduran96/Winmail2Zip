export {};

declare global {
  interface Window {
    TNEF: {
      parse: (buffer: ArrayBuffer) => {
        attachments: {
          name: string;
          data: Uint8Array;
        }[];
      };
    };
  }
}