# Winmail2ZIP 🔄

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Node.js](https://img.shields.io/badge/Node.js-18+-green.svg)](https://nodejs.org/)
[![Next.js](https://img.shields.io/badge/Next.js-15-blue.svg)](https://nextjs.org/)
[![TypeScript](https://img.shields.io/badge/TypeScript-5-blue.svg)](https://www.typescriptlang.org/)
[![Security](https://img.shields.io/badge/Security-Audit%20Passed-brightgreen.svg)](https://github.com/winmail2zip/winmail2zip/security)

> **Convert Microsoft Outlook winmail.dat files to ZIP archives instantly**  
> Free online converter with drag & drop. No registration required.

## 🚀 Quick Start

### Prerequisites
- **Node.js** 18.0.0 or higher
- **No external tools required** - Uses built-in node-tnef library

### Installation

#### Option 1: Automatic Setup (Recommended)
```bash
# Clone the repository
git clone https://github.com/winmail2zip/winmail2zip.git
cd winmail2zip

# Run complete setup (installs everything automatically)
./setup.sh

# Start development server
npm run dev
```

**Note**: The setup script will install all necessary dependencies including the node-tnef library.

#### Option 2: Manual Setup
```bash
# Clone the repository
git clone https://github.com/winmail2zip/winmail2zip.git
cd winmail2zip

# Install npm dependencies and system dependencies
npm run setup

# Start development server
npm run dev
```

#### Option 3: Step by Step
```bash
# Clone the repository
git clone https://github.com/winmail2zip/winmail2zip.git
cd winmail2zip

# Install npm dependencies
npm install

# Start development server
npm run dev
```

Visit [http://localhost:3000](http://localhost:3000) to see the application.

## ✨ Features

- 🔄 **Drag & Drop Interface**: Intuitive file upload
- ⚡ **Fast Processing**: Uses native system tools
- 🔒 **Secure**: No file storage, automatic cleanup
- 📱 **Responsive**: Works on all devices
- 🎨 **Dark Mode**: Automatic theme detection
- 🌍 **Multi-language**: Support for 10 languages
- ♿ **Accessible**: WCAG 2.1 AA compliant
- 🔍 **SEO Optimized**: Rich snippets and meta tags

## 🛠️ Technology Stack

| Component | Technology | Version |
|-----------|------------|---------|
| **Frontend** | Next.js + React | 15.4.5 + 19.1.0 |
| **Language** | TypeScript | 5.x |
| **Styling** | Tailwind CSS | 4.1.11 |
| **Backend** | Node.js | 18+ |
| **Processing** | Universal Decoder + node-tnef | 1.4.0 |
| **Deployment** | Docker, VPS, Cloud | Multiple options |

## 📁 Project Structure

```
winmail2zip/
├── 📁 docs/                    # Project documentation
│   ├── README.md              # Main documentation
│   ├── ARCHITECTURE.md        # System architecture
│   ├── SECURITY.md            # Security policy
│   └── ...                    # Other docs
├── 📁 src/                    # Source code
│   ├── 📁 app/               # Next.js App Router
│   ├── 📁 components/        # React components
│   └── 📁 lib/              # Utilities and configs
├── 📁 config/                # Configuration files
│   ├── next.config.ts        # Next.js configuration
│   ├── tailwind.config.ts    # Tailwind CSS config
│   ├── tsconfig.json         # TypeScript config
│   └── eslint.config.mjs     # ESLint configuration
├── 📁 public/                # Static assets
├── 📁 scripts/               # Utility scripts
└── 📄 README.md              # This file
```

## 🔧 Development

### Available Scripts

```bash
# Development
npm run dev              # Start development server
npm run build           # Build for production
npm run start           # Start production server

# Code Quality
npm run lint            # Run ESLint
npm run lint:fix        # Fix ESLint issues
npm run type-check      # TypeScript type checking

# Security
npm run security-audit  # Security vulnerability audit
npm run security-fix    # Fix security issues

# Utilities
npm run setup          # Install dependencies
```

### Development Guidelines

#### Code Standards
- **TypeScript**: Strict mode enabled
- **ESLint**: Security-focused rules
- **Prettier**: Consistent code formatting
- **Commits**: Conventional commit messages

#### Security Practices
- Input validation on all endpoints
- Rate limiting (10 requests/minute per IP)
- File size limits (50MB maximum)
- Automatic cleanup of temporary files
- Security headers implementation

## 🚀 Deployment

### Option 1: Docker (Recommended)

```bash
# Build and run with Docker
docker build -t winmail2zip .
docker run -p 3000:3000 winmail2zip

# Or with Docker Compose
docker-compose up -d
```

### Option 2: VPS Deployment

```bash
# Install dependencies
sudo apt update
sudo apt install nodejs npm tnef

# Clone and setup
git clone https://github.com/winmail2zip/winmail2zip.git
cd winmail2zip
npm install
npm run build

# Use PM2 for production
npm install -g pm2
pm2 start npm --name "winmail2zip" -- start
pm2 startup
pm2 save
```

### Option 3: Cloud Platforms

#### Railway
1. Connect GitHub repository
2. Railway auto-detects Node.js app
3. Add environment variables
4. Automatic deployment

#### Render
1. Connect GitHub repository
2. Configure as Web Service
3. Build Command: `npm install && npm run build`
4. Start Command: `npm start`

## 🔒 Security

### Security Features
- ✅ **Input Validation**: Strict file type and size validation
- ✅ **Rate Limiting**: 10 requests/minute per IP
- ✅ **Security Headers**: HSTS, CSP, X-Frame-Options, etc.
- ✅ **No File Storage**: Temporary processing only
- ✅ **Automatic Cleanup**: Files deleted after processing
- ✅ **HTTPS Enforcement**: Strict Transport Security

### Security Audit
```bash
# Run security audit
npm run security-audit

# Fix vulnerabilities
npm run security-fix
```

For detailed security information, see [docs/SECURITY.md](docs/SECURITY.md).

## 📈 SEO & Performance

### SEO Features
- ✅ **Meta Tags**: Optimized for winmail.dat keywords
- ✅ **Schema Markup**: WebApplication, HowTo, FAQPage
- ✅ **Sitemap**: XML sitemap generation
- ✅ **Robots.txt**: Search engine directives
- ✅ **Open Graph**: Social media optimization

### Performance Metrics
- **Lighthouse Score**: 95+ (Performance, Accessibility, Best Practices, SEO)
- **Core Web Vitals**: All metrics in green
- **Page Load Time**: < 2 seconds
- **Bundle Size**: Optimized with Next.js

## ♿ Accessibility

### WCAG 2.1 AA Compliance
- ✅ **Color Contrast**: 4.5:1 minimum ratio
- ✅ **Keyboard Navigation**: Full keyboard support
- ✅ **Screen Readers**: ARIA labels and semantic HTML
- ✅ **Reduced Motion**: Respects user preferences
- ✅ **Focus Management**: Visible focus indicators

## 🌍 Internationalization

### Supported Languages
- 🇺🇸 English (en)
- 🇪🇸 Spanish (es)
- 🇨🇳 Chinese (zh)
- 🇮🇳 Hindi (hi)
- 🇸🇦 Arabic (ar)
- 🇵🇹 Portuguese (pt)
- 🇧🇩 Bengali (bn)
- 🇷🇺 Russian (ru)
- 🇯🇵 Japanese (ja)
- 🇩🇪 German (de)

## 📊 Monitoring & Analytics

### Health Check
```bash
# Check application health
curl https://winmail2zip.com/api/health
```

### Metrics Tracked
- File conversion success rate
- Processing time statistics
- Error rates and types
- User engagement metrics
- Security incident monitoring

## 🤝 Contributing

We welcome contributions! Please see our [Contributing Guidelines](docs/CONTRIBUTING.md).

### Development Setup
1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Make your changes
4. Run tests and linting
5. Commit your changes (`git commit -m 'Add amazing feature'`)
6. Push to the branch (`git push origin feature/amazing-feature`)
7. Open a Pull Request

### Code of Conduct
This project adheres to the [Contributor Covenant Code of Conduct](docs/CODE_OF_CONDUCT.md).

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🆘 Support

### Getting Help
- 📖 **Documentation**: [docs/README.md](docs/README.md)
- 🐛 **Bug Reports**: [GitHub Issues](https://github.com/winmail2zip/winmail2zip/issues)
- 💡 **Feature Requests**: [GitHub Discussions](https://github.com/winmail2zip/winmail2zip/discussions)
- 📧 **Email**: support@winmail2zip.com

### Common Issues

#### "File upload fails"
- Check file size (max 50MB)
- Ensure file is .dat format
- Verify file is not corrupted
- Check browser console for errors

#### "Conversion takes too long"
- Large files may take longer
- Check server resources
- Check browser console for errors

## 🙏 Acknowledgments

- **node-tnef**: [npm package](https://www.npmjs.com/package/node-tnef)
- **Next.js**: React framework
- **Tailwind CSS**: Utility-first CSS framework
- **Community**: All contributors and users

## 📈 Roadmap

### Upcoming Features
- [ ] Batch file processing
- [ ] Advanced file format support
- [ ] API rate limit customization
- [ ] Enhanced error reporting
- [ ] Mobile app development

### Performance Improvements
- [ ] CDN integration
- [ ] Advanced caching strategies
- [ ] Database optimization
- [ ] Load balancing

---

**Made with ❤️ by the Winmail2ZIP Team**

[Website](https://winmail2zip.com) • [Documentation](docs/README.md) • [Security](docs/SECURITY.md) • [Architecture](docs/ARCHITECTURE.md)
