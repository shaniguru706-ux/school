# Aziz-e-Millat School Website - Enhanced for Vercel Deployment

## 🚀 Quick Deploy to Vercel

### Option 1: One-Click Deploy
[![Deploy with Vercel](https://vercel.com/button)](https://vercel.com/new/clone?repository-url=https://github.com/YOUR_USERNAME/aziz-e-millat-school)

### Option 2: Manual Deployment

1. **Install Vercel CLI**
   ```bash
   npm install -g vercel
   ```

2. **Login to Vercel**
   ```bash
   vercel login
   ```

3. **Deploy**
   ```bash
   cd "C:\Users\DC\Downloads\aziz-e-millat-school\aziz-e-millat-school"
   vercel
   ```

4. **Set Environment Variables**
   
   In Vercel Dashboard → Your Project → Settings → Environment Variables, add:
   ```
   NEXT_PUBLIC_SUPABASE_URL=https://lwmptzlavvebcpqjcsdk.supabase.co
   NEXT_PUBLIC_SUPABASE_ANON_KEY=sb_publishable_vKLC-Uzz4GyEQMi9fuxxHg_nswQYStq
   NEXT_PUBLIC_SITE_URL=https://your-domain.vercel.app
   ```

5. **Deploy to Production**
   ```bash
   vercel --prod
   ```

## ✨ Enhancements Added

### Animations & Transitions
- **Scroll Reveal**: Elements animate in as you scroll (fade up, left, right, scale)
- **Page Transitions**: Smooth loading states between pages
- **Hover Effects**: Cards lift, images zoom, buttons have ripple effects
- **Mobile Menu**: Animated slide-in navigation for mobile
- **Staggered Animations**: Grid items appear one by one

### Visual Improvements
- Enhanced card hover states with shine effects
- Image zoom on hover
- Button ripple and lift effects
- Smooth navigation underline animations
- Loading spinner for page transitions

### Database Integration
- **Supabase Connected**: Admission forms submit directly to your Supabase database
- **Gallery**: Dynamic images from Supabase Storage
- **Row Level Security**: Proper access controls configured

### Performance
- Image optimization (AVIF/WebP)
- Lazy loading for images
- Optimized fonts
- Security headers configured

## 📊 Supabase Setup

Your Supabase project is already configured:
- **URL**: https://lwmptzlavvebcpqjcsdk.supabase.co
- **Anon Key**: sb_publishable_vKLC-Uzz4GyEQMi9fuxxHg_nswQYStq

### Apply Database Schema

1. Go to [Supabase SQL Editor](https://supabase.com/dashboard/project/lwmptzlavvebcpqjcsdk)
2. Run the migration: `supabase/migrations/0001_initial.sql`
3. This creates all tables, policies, and storage buckets

### Storage Setup

The migration creates a `school-media` bucket for:
- Gallery images
- School photos
- Public media

## 🔧 Local Development

```bash
# Install dependencies
npm install

# Run development server
npm run dev

# Open http://localhost:3000
```

## 📁 Project Structure

```
aziz-e-millat-school/
├── src/
│   ├── app/                    # Next.js 15 app router
│   │   ├── page.tsx           # Homepage with animations
│   │   ├── about/             # About page
│   │   ├── admissions/        # Admission form (→ Supabase)
│   │   ├── campuses/          # Campus information
│   │   ├── contact/           # Contact details
│   │   ├── gallery/           # Photo gallery (Supabase)
│   │   ├── admin/             # Admin dashboard
│   │   └── login/             # User authentication
│   ├── components/
│   │   ├── Header.tsx         # Animated header with mobile menu
│   │   ├── Footer.tsx         # Footer with hover effects
│   │   ├── Reveal.tsx         # Scroll reveal animation component
│   │   └── PageTransition.tsx # Page loading animation
│   └── lib/
│       └── supabase/          # Supabase client & server utils
├── supabase/
│   └── migrations/            # Database schema
├── vercel.json                # Vercel configuration
└── next.config.ts             # Next.js config with image optimization
```

## 🎨 Features

### Public Pages
- **Homepage**: Hero section, welcome message, campus cards, facilities grid
- **About**: School history, mission, leadership team
- **Admissions**: Form that submits to Supabase database
- **Campuses**: Campus I & II information with images
- **Gallery**: Dynamic photo gallery from Supabase Storage
- **Contact**: Contact information with icons

### Admin Features
- **Admin Dashboard**: Manage content
- **Gallery Uploader**: Upload images to Supabase Storage
- **Submissions Review**: Review admission enquiries
- **Role-based Access**: Super admin, campus admin, editor roles

## 🔐 Security

- Row Level Security (RLS) enabled on all tables
- Public can only read published content
- Admin-only write operations
- Secure admission form submissions
- Security headers configured in `vercel.json`

## 📱 Responsive Design

- Mobile-first approach
- Animated mobile menu
- Touch-friendly interactions
- Optimized for all screen sizes

## 🚀 Deployment Checklist

- [x] Animations and transitions added
- [x] Supabase integration configured
- [x] Environment variables set
- [x] Image optimization enabled
- [x] Security headers configured
- [x] Mobile responsive
- [x] Database migration ready
- [ ] Apply migration to Supabase (run SQL)
- [ ] Deploy to Vercel
- [ ] Set custom domain (optional)
- [ ] Configure Supabase Auth (for admin users)

## 📞 Support

For issues or questions:
- Supabase Dashboard: https://supabase.com/dashboard/project/lwmptzlavvebcpqjcsdk
- Vercel Dashboard: https://vercel.com/dashboard

## 📝 Notes

- The school should verify all content before going live
- Leadership names and roles need confirmation
- Office hours should be verified
- Images are loaded from azizemillat.edu.pk - consider migrating to Supabase Storage
