# Aziz-e-Millat English Medium School — Full-stack starter

This project is configured for **Next.js + TypeScript + Supabase PostgreSQL/Auth/Storage + Vercel**. The original MySQL selection has been replaced by Supabase as requested. Supabase is preferred here because database, authentication, row-level security and file storage are integrated.

## Included
- Premium responsive public site: home, about/history, campuses, gallery, admissions, contact.
- Supabase Auth login; no public account creation.
- Role model in database: `super_admin`, `campus_admin`, `editor`, `teacher`, `parent`, `student`.
- Campus-scoped database access through RLS.
- Admin dashboard with counts; submission review queue; gallery upload that stays pending.
- Public admission enquiry form and public published gallery.
- Initial SQL schema, RLS policies, media bucket setup.
- Database and storage backup scripts.

## Important: this is a deployable foundation, not a fully commissioned school information system
Before real school use, finish and test: administrator provisioning UI, approval/publish actions, document upload workflows, parent/student/teacher portal features, notification/email provider, contact spam controls, rate limiting, audit log event coverage, and restore drills. Admissions currently collect an initial enquiry, not sensitive identity documents. Do not add child documents until private storage and stricter access workflows are configured.

## 1. Create Supabase
1. Create a Supabase project in the region suitable for your school.
2. Open SQL Editor and run `supabase/migrations/0001_initial.sql`.
3. In Project Settings → API, copy Project URL and anon/publishable key into `.env.local`.
4. Create Auth users for the first administrator in Supabase Auth. Then assign their profile role using SQL in the SQL Editor:

```sql
insert into public.profiles(id, full_name, role, campus, is_active)
values ('AUTH_USER_UUID', 'School Super Administrator', 'super_admin', 'both', true);
```

For additional campus administrators, create Auth users first, then assign `campus_admin` and the correct campus. Never allow an account holder to change their own role. Keep at least two trusted super-admins for continuity.

## 2. Local setup
```bash
npm install
cp .env.example .env.local
npm run dev
```
Set `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_ANON_KEY`. Visit `http://localhost:3000`.

## 3. Deploy to Vercel
1. Push this folder to a private GitHub repository.
2. Import the repository in Vercel.
3. Add the two `NEXT_PUBLIC_SUPABASE_*` environment variables to Preview and Production.
4. Deploy. Add your production domain to Supabase Auth → URL Configuration and allowed redirect URLs.
5. Use a private repository and protect the production branch.

## 4. Multiple administrator model
- **Super Admin:** all campuses, administrator roles, settings, publication, audit.
- **Campus Admin:** assigned campus only.
- **Editor:** content and gallery management within assigned campus.
- Other roles are reserved for future student/parent/teacher portals.
Database RLS is the security boundary; hiding links in the UI is not security.

## 5. Backups — database AND uploaded files
- Supabase database backups/PITR availability and retention depend on your selected Supabase plan. Enable the best suitable option in the dashboard.
- Independently export database snapshots using `scripts/backup-db.sh` from a trusted machine or scheduled CI runner. Keep encrypted copies in a separate account/provider.
- Mirror the `school-media` Storage bucket using `scripts/backup-storage.sh` with rclone configured. Enable versioning/retention on the destination.
- Never put database dump files or storage credentials in the public web app or Vercel client bundle.
- Test a restore into a separate staging project at least quarterly. A backup is not verified until restore succeeds.

## 6. School content and image rights
This build references existing public image URLs from `azizemillat.edu.pk` as initial visual content. Confirm the school owns/has permission to use every image and obtain approval for identifiable students before moving images into the new gallery. Verify current office hours, leadership, staff, admission rules, and campus details with school management before publishing.

## 7. Production checklist
- [ ] School authorises the project, brand use, photos and content.
- [ ] Verify all facts, staff names, contact details and admission requirements.
- [ ] Create named administrator accounts and test role/campus restrictions with separate test users.
- [ ] Configure email delivery and password recovery.
- [ ] Add rate limiting / CAPTCHA to public forms.
- [ ] Configure private bucket for admissions/child records; never put private documents in `school-media`.
- [ ] Add upload malware scanning and strict file-type validation before enabling document uploads.
- [ ] Configure independent encrypted database + file backups and perform restore test.
- [ ] Accessibility, browser, mobile, load and security testing.
- [ ] Review Supabase RLS and storage policies with a security professional before real student data is entered.

## School contact details shown in this starter
Aziz-e-Millat English Medium School, ST-1, Sector 15/B, Orangi Town, Karachi; info@azizemillat.edu.pk; Campus I +92 21 36651819; Campus II +92 21 36654978. These details and the historic claims need school confirmation before go-live.
