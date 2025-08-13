# Contributing to Winmail2ZIP

Thank you for your interest in contributing to Winmail2ZIP! This document provides guidelines and information for contributors.

## 📋 Table of Contents

1. [Code of Conduct](#code-of-conduct)
2. [Getting Started](#getting-started)
3. [Development Setup](#development-setup)
4. [Contributing Guidelines](#contributing-guidelines)
5. [Code Standards](#code-standards)
6. [Testing](#testing)
7. [Pull Request Process](#pull-request-process)
8. [Release Process](#release-process)

## 🤝 Code of Conduct

This project adheres to the [Contributor Covenant Code of Conduct](CODE_OF_CONDUCT.md). By participating, you are expected to uphold this code.

## 🚀 Getting Started

### Prerequisites
- **Node.js** 18.0.0 or higher
- **npm** 8.0.0 or higher
- **Git** for version control
- **tnef** tool installed on your system

### Fork and Clone
1. Fork the repository on GitHub
2. Clone your fork locally:
   ```bash
   git clone https://github.com/YOUR_USERNAME/winmail2zip.git
   cd winmail2zip
   ```
3. Add the upstream repository:
   ```bash
   git remote add upstream https://github.com/winmail2zip/winmail2zip.git
   ```

## 🛠️ Development Setup

### Installation
```bash
# Install dependencies
npm install

# Verify tnef installation
npm run check-tnef

# Start development server
npm run dev
```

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
npm run cleanup-temp    # Clean temporary files
npm run monitor-temp    # Monitor temp files
```

## 📝 Contributing Guidelines

### Issue Reporting
Before creating an issue, please:
1. Check existing issues to avoid duplicates
2. Use the appropriate issue template
3. Provide detailed information including:
   - Steps to reproduce
   - Expected vs actual behavior
   - Environment details (OS, Node.js version, etc.)
   - Error messages or logs

### Feature Requests
When requesting features:
1. Describe the problem you're trying to solve
2. Explain why this feature would be useful
3. Provide examples of how it would work
4. Consider implementation complexity

### Bug Reports
When reporting bugs:
1. Use the bug report template
2. Include minimal reproduction steps
3. Attach relevant logs or error messages
4. Specify your environment details

## 🎯 Code Standards

### TypeScript
- Use strict mode (enabled in `tsconfig.json`)
- Prefer explicit types over `any`
- Use interfaces for object shapes
- Follow naming conventions:
  - `PascalCase` for types and interfaces
  - `camelCase` for variables and functions
  - `UPPER_SNAKE_CASE` for constants

### React/Next.js
- Use functional components with hooks
- Prefer `const` over `let` when possible
- Use proper TypeScript types for props
- Follow the component structure:
  ```typescript
  interface ComponentProps {
    // Props definition
  }
  
  export function Component({ prop1, prop2 }: ComponentProps) {
    // Component logic
    return (
      // JSX
    );
  }
  ```

### CSS/Styling
- Use Tailwind CSS utility classes
- Follow mobile-first responsive design
- Use CSS custom properties for theming
- Maintain accessibility standards

### File Organization
```
src/
├── app/                    # Next.js App Router
│   ├── api/               # API routes
│   ├── (routes)/          # Page components
│   └── layout.tsx         # Root layout
├── components/            # Reusable components
│   ├── ui/               # Basic UI components
│   └── features/         # Feature-specific components
└── lib/                  # Utilities and configurations
    ├── utils/            # Utility functions
    ├── types/            # TypeScript types
    └── constants/        # Application constants
```

## 🧪 Testing

### Running Tests
```bash
# Run all tests
npm test

# Run tests in watch mode
npm run test:watch

# Run tests with coverage
npm run test:coverage
```

### Writing Tests
- Use Jest and React Testing Library
- Test user interactions, not implementation details
- Write descriptive test names
- Follow AAA pattern (Arrange, Act, Assert)

### Test Structure
```typescript
describe('ComponentName', () => {
  it('should render correctly', () => {
    // Arrange
    const props = { /* test props */ };
    
    // Act
    render(<Component {...props} />);
    
    // Assert
    expect(screen.getByText('expected text')).toBeInTheDocument();
  });
  
  it('should handle user interactions', async () => {
    // Test user interactions
  });
});
```

## 🔄 Pull Request Process

### Before Submitting
1. **Update your fork**: Keep your fork up to date
   ```bash
   git fetch upstream
   git checkout main
   git merge upstream/main
   ```

2. **Create a feature branch**:
   ```bash
   git checkout -b feature/your-feature-name
   ```

3. **Make your changes**:
   - Write clean, well-documented code
   - Follow the coding standards
   - Add tests for new functionality
   - Update documentation if needed

4. **Run quality checks**:
   ```bash
   npm run lint
   npm run type-check
   npm run security-audit
   npm test
   ```

### Submitting the PR
1. **Push your changes**:
   ```bash
   git push origin feature/your-feature-name
   ```

2. **Create a Pull Request**:
   - Use the PR template
   - Provide a clear description
   - Link related issues
   - Include screenshots for UI changes

3. **PR Title Format**:
   ```
   type(scope): description
   
   Examples:
   feat(api): add rate limiting to file upload
   fix(ui): resolve dark mode toggle issue
   docs(readme): update installation instructions
   ```

### PR Review Process
1. **Automated Checks**: CI/CD pipeline runs automatically
2. **Code Review**: Maintainers review your code
3. **Address Feedback**: Make requested changes
4. **Merge**: Once approved, your PR will be merged

## 🚀 Release Process

### Versioning
We follow [Semantic Versioning](https://semver.org/):
- **MAJOR**: Breaking changes
- **MINOR**: New features (backward compatible)
- **PATCH**: Bug fixes (backward compatible)

### Release Steps
1. **Create release branch**:
   ```bash
   git checkout -b release/v1.2.3
   ```

2. **Update version**:
   ```bash
   npm version patch|minor|major
   ```

3. **Update changelog**:
   - Document all changes
   - Credit contributors
   - Note breaking changes

4. **Create release**:
   - Tag the release
   - Generate release notes
   - Deploy to production

## 📚 Additional Resources

### Documentation
- [Project Documentation](README.md)
- [Architecture Guide](ARCHITECTURE.md)
- [Security Policy](SECURITY.md)
- [API Documentation](API.md)

### Tools and Services
- **GitHub**: Issue tracking and code hosting
- **GitHub Actions**: CI/CD pipeline
- **Codecov**: Test coverage reporting
- **Dependabot**: Dependency updates

### Communication
- **GitHub Issues**: Bug reports and feature requests
- **GitHub Discussions**: General questions and ideas
- **Email**: support@winmail2zip.com

## 🙏 Recognition

Contributors are recognized in:
- [Contributors list](https://github.com/winmail2zip/winmail2zip/graphs/contributors)
- Release notes
- Project documentation
- Website acknowledgments

## 📄 License

By contributing to Winmail2zip, you agree that your contributions will be licensed under the MIT License.

---

Thank you for contributing to Winmail2ZIP! 🎉

For questions or support, please open an issue or contact the maintainers. 