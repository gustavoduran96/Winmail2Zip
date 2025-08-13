import { dirname } from "path";
import { fileURLToPath } from "url";
import { FlatCompat } from "@eslint/eslintrc";

const __filename = fileURLToPath(import.meta.url);
const __dirname = dirname(__filename);

const compat = new FlatCompat({
  baseDirectory: dirname(__dirname),
});

const eslintConfig = [
  ...compat.extends("next/core-web-vitals", "next/typescript"),
  {
    files: ["**/*.{js,ts,jsx,tsx}"],
    ignores: [
      "node_modules/**",
      ".next/**",
      "out/**",
      "dist/**",
      "build/**",
      "*.config.js",
      "*.config.mjs",
      "*.config.ts"
    ],
    languageOptions: {
      parser: "@typescript-eslint/parser",
      parserOptions: {
        project: "./config/tsconfig.json",
        tsconfigRootDir: ".",
        ecmaVersion: "latest",
        sourceType: "module",
        ecmaFeatures: {
          jsx: true,
        },
      },
    },
    rules: {
      // Security rules - keep these as errors
      "no-eval": "error",
      "no-implied-eval": "error",
      "no-new-func": "error",
      "no-script-url": "error",
      "no-unsafe-finally": "error",
      
      // Best practices - relaxed for development
      "no-console": "off",
      "no-debugger": "warn",
      "no-alert": "warn",
      "no-var": "warn",
      "prefer-const": "off",
      
      // TypeScript specific - relaxed for development
      "@typescript-eslint/no-unused-vars": ["warn", { "argsIgnorePattern": "^_" }],
      "@typescript-eslint/no-explicit-any": "off",
      "@typescript-eslint/no-require-imports": "off",
      "@typescript-eslint/prefer-nullish-coalescing": "off",
      "@typescript-eslint/prefer-optional-chain": "off",
      "@typescript-eslint/no-unnecessary-type-assertion": "off",
      "@typescript-eslint/no-non-null-assertion": "off",
      "@typescript-eslint/strict-boolean-expressions": "off",
      "@typescript-eslint/no-floating-promises": "off",
      
      // React specific - relaxed for development
      "react/no-danger": "warn",
      "react/no-danger-with-children": "warn",
      "react/no-unsafe": "warn",
      "react/jsx-no-bind": "off",
      "react/jsx-no-constructed-context-values": "off",
      
      // Next.js specific - relaxed for development
      "@next/next/no-img-element": "off",
      "@next/next/no-assign-module-variable": "warn",
      
      // Accessibility rules - disabled for development
      "jsx-a11y/click-events-have-key-events": "off",
      "jsx-a11y/no-static-element-interactions": "off",
      
      // Code style rules - disabled for development
      "no-trailing-spaces": "off",
      "prefer-destructuring": "off",
    },
  },
  // Specific configuration for TypeScript files
  {
    files: ["**/*.ts", "**/*.tsx"],
    languageOptions: {
      parser: "@typescript-eslint/parser",
      parserOptions: {
        project: "./config/tsconfig.json",
        tsconfigRootDir: ".",
        ecmaVersion: "latest",
        sourceType: "module",
        ecmaFeatures: {
          jsx: true,
        },
      },
    },
  },
];

export default eslintConfig;
