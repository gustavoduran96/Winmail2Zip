#!/bin/bash

echo "🧹 Cleaning development environment..."

# Remove Next.js build cache
echo "Removing .next directory..."
rm -rf .next

# Remove node modules cache
echo "Removing node_modules/.cache..."
rm -rf node_modules/.cache

# Remove package-lock.json for fresh install
echo "Removing package-lock.json..."
rm -f package-lock.json

# Clear browser caches (macOS)
echo "Clearing browser caches..."
if command -v open &> /dev/null; then
    # Clear Chrome cache
    rm -rf ~/Library/Caches/Google/Chrome/Default/Cache/*
    rm -rf ~/Library/Application\ Support/Google/Chrome/Default/Service\ Worker/
    
    # Clear Safari cache
    rm -rf ~/Library/Caches/com.apple.Safari/*
    
    # Clear Firefox cache
    rm -rf ~/Library/Caches/Firefox/*
    
    echo "Browser caches cleared!"
else
    echo "Browser cache clearing skipped (not on macOS)"
fi

# Reinstall dependencies
echo "Reinstalling dependencies..."
npm install

echo "✅ Development environment cleaned!"
echo "🚀 Run 'npm run dev' to start fresh"
