#!/bin/bash

# Aziz-e-Millat School Website - Quick Deploy Script
# This script helps you deploy to Vercel

echo "🚀 Aziz-e-Millat School Website - Deployment Script"
echo "=================================================="
echo ""

# Check if Vercel CLI is installed
if ! command -v vercel &> /dev/null; then
    echo "❌ Vercel CLI is not installed"
    echo ""
    echo "Install it with:"
    echo "  npm install -g vercel"
    echo ""
    exit 1
fi

echo "✅ Vercel CLI found"
echo ""

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "📦 Installing dependencies..."
    npm install
    echo ""
fi

echo "🎯 Ready to deploy!"
echo ""
echo "Before deploying, make sure you:"
echo "  1. Have applied the database migration in Supabase"
echo "  2. Have verified all content is correct"
echo "  3. Have tested locally with 'npm run dev'"
echo ""
echo "Deployment options:"
echo "  1. Deploy to preview (vercel)"
echo "  2. Deploy to production (vercel --prod)"
echo "  3. Cancel"
echo ""

read -p "Choose option (1-3): " choice

case $choice in
    1)
        echo ""
        echo "🚀 Deploying to preview..."
        vercel
        ;;
    2)
        echo ""
        echo "🚀 Deploying to production..."
        vercel --prod
        ;;
    3)
        echo ""
        echo "❌ Deployment cancelled"
        exit 0
        ;;
    *)
        echo ""
        echo "❌ Invalid option"
        exit 1
        ;;
esac

echo ""
echo "✅ Deployment complete!"
echo ""
echo "Next steps:"
echo "  1. Visit your Vercel URL"
echo "  2. Test all pages and forms"
echo "  3. Check mobile responsiveness"
echo "  4. Verify Supabase connection"
echo ""
echo "Need help? Check VERCEL-DEPLOYMENT.md"
echo ""
