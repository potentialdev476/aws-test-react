#!/bin/bash

# React Frontend Deployment Script
echo "🚀 Deploying React Frontend..."

# Install dependencies
echo "📦 Installing dependencies..."
npm ci --production

# Build for production with subpath
echo "🔨 Building for production..."
npm run build:prod

# Set permissions
echo "🔐 Setting permissions..."
sudo chown -R www-data:www-data build/
sudo chmod -R 755 build/

echo "✅ React Frontend deployment completed!"
echo "📁 Build output: $(pwd)/build"
echo "🌐 Access at: http://your-ec2-ip/react/"
