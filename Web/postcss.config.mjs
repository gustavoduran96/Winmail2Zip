const config = {
  plugins: [
    '@tailwindcss/postcss',
    'autoprefixer',
    ...(process.env.NODE_ENV === 'production' ? [
      'cssnano',
      'postcss-preset-env'
    ] : [])
  ],
};

export default config;
