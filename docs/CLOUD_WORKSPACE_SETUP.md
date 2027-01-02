# Cloud workspace setup (Stage 5)

## What this enables
This blueprint prepares the studio for private, per-user cloud records across projects, characters, episodes, storyboard shots, continuity notes and assets. Supabase provides PostgreSQL, authentication and optional file storage.

## Current state
- The production website is live.
- Browser-local storage remains the active data store until the Supabase project is connected and the frontend is updated with its project URL and public anon/publishable key.
- No cloud account, database, or paid resource has been created automatically.
- Do not put a Supabase service-role key in browser code or commit any secret key to GitHub.

## Connect Supabase
1. Connect the Supabase integration in ChatGPT when prompted.
2. Create a Supabase project in your own Supabase account. Choose a region suitable for your users and check the current free-plan limits before creating it.
3. In the Supabase SQL Editor, run `supabase/migrations/0001_studio_schema.sql` from this repository.
4. Enable an authentication method (email/password or magic link) and configure its redirect URL to the production studio domain.
5. In Project Settings → API, copy the Project URL and the public anon/publishable key. These are intended for browser use when Row Level Security is enabled. Never copy the service-role/secret key into the website.
6. Add the URL and public key to the frontend configuration. The next integration step will replace local-only reads/writes with authenticated Supabase queries and add a migration/import path for existing browser data.

## Security model
The migration enables Row Level Security on every table and restricts all rows to the authenticated owner using `auth.uid() = user_id`. Child records reference their parent project and are also owner-scoped. Keep RLS enabled. Before launch, test two separate accounts to confirm neither can read or change the other's records.

## File storage
Asset records can store links initially. If you later enable Supabase Storage, create a private bucket and add owner-scoped policies before uploading private files. Do not use public buckets for private story drafts or unreleased artwork.

## Data migration
Before enabling cloud sync, export the current browser workspace using Backup & Settings. Keep that JSON backup untouched. The cloud migration will map each local project ID to a database UUID and preserve the character, episode, storyboard, continuity and asset relationships.
