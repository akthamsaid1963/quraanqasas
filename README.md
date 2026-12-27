# موسوعة القصص القرآني | Quranic Stories Encyclopedia

Static bilingual site prepared for GitHub Pages, with a Supabase PostgreSQL schema and a local editorial dashboard.

## Files
- `index.html`, `site.css`, `site.js`: public Arabic/English site with illustrated story cards, curated discovery paths, story covers, and related-story navigation.
- `assets/stories/*.svg`: original, non-figurative landscape illustrations created for this project. They intentionally do not depict prophets or companions. The site uses approved `media_assets` records when available and falls back to these local illustrations.
- `admin.html`, `admin.css`, `admin.js`: local editorial dashboard with JSON backup/import.
- `supabase/schema.sql`: relational database schema, editorial workflow and Row Level Security policies.
- `supabase/config.example.js`: safe browser config template (anon key only).
- `CNAME`: intended custom domain `www.quraanqasas.com`.
- `.github/workflows/pages.yml`: deploys the repository root to GitHub Pages.

## Deploy
1. In GitHub, open Settings → Pages and select GitHub Actions as the build/deploy source if it is not already enabled.
2. Configure DNS for `www` as a CNAME to `akthamsaid1963.github.io`. Configure the apex domain `quraanqasas.com` as an ALIAS/ANAME or provider-supported A records to GitHub Pages, then enable HTTPS in Pages.
3. Create a Supabase project and run `supabase/schema.sql` in its SQL Editor.
4. Configure the Supabase project URL and anon/publishable key in a browser config file only after the project is created. Never expose a service-role key.
5. The included admin currently operates in local browser mode and exports/imports JSON. It is not a secure multi-user CMS until Supabase Auth and database CRUD are wired and tested. Do not treat localStorage as shared or secure storage.

## Editorial safeguards
- Draft/review/approved/published workflow.
- Quran passage, hadith grading, tafsir citation and narrative report tables.
- Explicit classification for Isra'iliyyat, weak, fabricated and unknown reports.
- Public read policies expose only published story material; editorial writes require authenticated roles.
- Admin roles must be assigned through trusted server-side administration, not by a public sign-up form.

## Scholarly status
Seed story summaries and verse references are editorial placeholders. They are not a completed critical edition. Verify exact Quranic text, hadith wording and grading, and tafsir quotations against primary editions before publication. No hadith quotations or invented scholarly quotations are seeded.
