# Cloud workspace setup (Stage 5)

## What this enables
The studio now has a Supabase-backed cloud workspace for projects, characters, episodes, storyboard shots, continuity notes and assets. Signed-in users can sync the browser workspace across devices.

## Current deployment
- Production website: https://mambo-s-anime-studio.vercel.app
- Supabase project ref: mxmbfwqnufrlizyksesm
- Supabase project URL: https://mxmbfwqnufrlizyksesm.supabase.co
- Region: eu-central-1 (Frankfurt)
- Database: PostgreSQL 17
- The browser app uses only the Supabase publishable key. Never put a secret/service-role key in browser code or GitHub.

## Database and security
The initial migration creates:
- `studio_projects`
- `studio_characters`
- `studio_episodes`
- `studio_storyboard_shots`
- `studio_continuity_notes`
- `studio_assets`

The app also uses `studio_workspaces` as an owner-scoped JSON snapshot for reliable cross-device sync while the normalized tables remain available for future structured workflows. Row Level Security is enabled on all seven tables. Each has an authenticated-owner policy using `auth.uid()` and a matching `WITH CHECK`; authenticated table grants are explicit. The Supabase security check reported no security issues at setup time.

## One-time Auth URL configuration
In the Supabase Dashboard, open Authentication → URL Configuration:
1. Set **Site URL** to `https://mambo-s-anime-studio.vercel.app`.
2. Add `https://mambo-s-anime-studio.vercel.app/**` to the allowed Redirect URLs.
3. Save the settings.

The studio's sign-up flow requests an email confirmation redirect to the production site. Email confirmation behavior depends on the Auth provider and the project's email settings. Do not disable email confirmation merely to bypass setup.

## Using cloud sync
1. Open the production website and select **Backup & settings**.
2. Create an account with an email address you can access, or sign in to an existing studio account.
3. If email confirmation is required, confirm the message sent by Supabase, then return to the studio and sign in.
4. Use the same account on other devices. Changes are saved locally and synchronized to the signed-in account.
5. Keep periodic JSON backups from **Backup & settings** as an additional recovery copy.

When a cloud workspace already exists, the app merges records by their project/name identifiers and gives the cloud version precedence for matching entries. Export a local backup before first sign-in if the device contains important work.

## File storage
Asset records currently store links and descriptions. If Supabase Storage is added later, use a private bucket and owner-scoped storage policies before uploading private files. Do not use public buckets for private story drafts or unreleased artwork.

## Operational notes
- The publishable key is intended for browser use; Row Level Security is the security boundary.
- Never expose a Supabase secret/service-role key in frontend code, GitHub, or browser storage.
- The current cloud sync uses a workspace JSON snapshot. The normalized tables are prepared for a later migration to record-by-record synchronization.
- Test with separate accounts before inviting collaborators. Each account should only see its own workspace.
