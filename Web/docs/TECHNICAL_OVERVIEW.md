# Winmail2ZIP - Technical Overview

## System Architecture

Winmail2ZIP uses a **universal decoder** approach that combines multiple decoding strategies for maximum compatibility.

### Core Components

1. **Universal Decoder** - Handles various container formats
2. **TNEF Decoder** - Specialized for Outlook files using node-tnef
3. **API Layer** - RESTful API for file processing

### Processing Flow
File Upload → Validation → Universal Decoding → ZIP Creation → Download → Cleanup

## Technology Stack

- **Frontend**: Next.js 15, React 19, TypeScript
- **Backend**: Node.js 18+, node-tnef library
- **Security**: Rate limiting, file validation, automatic cleanup

## Performance
- Small files: <2 seconds
- Large files: 10-30 seconds
- Memory usage: <100MB per file

## Security Features
- No file storage
- Isolated processing
- Rate limiting (10 req/min)
- HTTPS enforcement
