# 🚀 Quick Start - Deploy in 5 Minutes

## Step 1: Install Dependencies (1 minute)
```bash
cd "C:\Users\DC\Downloads\aziz-e-millat-school\aziz-e-millat-school"
npm install
```

## Step 2: Test Locally (1 minute)
```bash
npm run dev
```
Open http://localhost:3000 and verify:
- ✅ Homepage loads with animations
- ✅ Mobile menu works
- ✅ All pages accessible

## Step 3: Apply Database Migration (1 minute)

1. Open [Supabase SQL Editor](https://supabase.com/dashboard/project/lwmptzlavvebcpqjcsdk/sql)

2. Copy contents of `supabase/migrations/0001_initial.sql`

3. Paste and click "Run"

4. Verify tables created (check Table Editor in sidebar)

## Step 4: Deploy to Vercel (2 minutes)

### Option A: Using Script (Windows)
```bash
deploy.bat
```
Then choose option 2 (production)

### Option B: Manual
```bash
npm install -g vercel
vercel --prod
```

Follow prompts:
- Login to Vercel
- Accept defaults
- Deploy

## Step 5: Verify (30 seconds)

1. Open your Vercel URL (shown after deploy)
2. Test:
   - ✅ Homepage animations work
   - ✅ Click "Apply Now" → form loads
   - ✅ Submit test admission → check Supabase table
   - ✅ Mobile menu works
   - ✅ Gallery loads (if images uploaded)

## ✅ That's It!

Your site is live! Share the Vercel URL with the school.

---

## 🆘 Troubleshooting

### "vercel: command not found"
```bash
npm install -g vercel
```

### Build fails
```bash
npm run build
```
Fix any errors, then deploy again

### Animations not working
- Clear browser cache (Ctrl+Shift+R)
- Check browser console for errors
- Verify all files uploaded to Vercel

### Form not submitting
- Check Supabase migration was applied
- Verify environment variables in Vercel
- Check browser console for errors

---

## 📚 Need More Help?

- **VERCEL-DEPLOYMENT.md** - Detailed deployment guide
- **ANIMATIONS.md** - Animation showcase
- **SUMMARY.md** - Complete feature list
- **DEPLOYMENT.md** - Full documentation

---

**Good luck! 🎉**
