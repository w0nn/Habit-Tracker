# Day by Day — personal habit tracker

A responsive HTML/CSS/JavaScript website with a Supabase PostgreSQL database and real email/password authentication. No build tools required.

## Try it locally
1. Extract the ZIP and open the `habit-tracker` folder in VS Code.
2. Install the Live Server extension and right-click `index.html` > Open with Live Server. Alternatively, in the VS Code terminal run `python -m http.server 5500` and visit `http://localhost:5500`.
3. Click **Try local demo**. Six example habits are provided; add, delete or check them off. Demo data persists in this browser only. It is not uploaded when you create a real account.

## Connect real Supabase accounts
1. Create a project at https://supabase.com/dashboard. Wait until it is ready.
2. Open **SQL Editor**, create a new query, paste the complete contents of `schema.sql` and click Run. This creates two tables with Row Level Security policies so signed-in users can access only their own rows.
3. In the project's Connect dialog or Settings > API Keys, find your project URL and **publishable** key (`sb_publishable_...`). The older public `anon` key also works. Paste them into `config.js`, replacing the placeholder strings. Never use a secret or service_role key in this website.
4. Under Authentication > URL Configuration, set the Site URL to the local address you actually use (e.g. `http://127.0.0.1:5500`), and add the exact page URL to Redirect URLs if necessary (e.g. `http://127.0.0.1:5500/index.html`). For deployment, use the deployed HTTPS address instead.
5. Ensure the Email provider is enabled in Authentication. Keep email confirmation enabled; sign up, open the verification email and then sign in. Supabase's built-in email service has delivery restrictions and rate limits; for public users configure a custom SMTP provider. For local testing, you can also manually create a confirmed test user in the dashboard.
6. Refresh the website, choose Create account or Sign in, and add your first habit. Online accounts start empty. All data is stored in Supabase, separate from the demo.

## Features and behavior
- Email/password registration, login and logout, with Supabase-managed sessions.
- Custom habit names and categories, deletion (including its check-in history), and daily check/uncheck.
- Today's completion percentage, last seven calendar days of check-ins, and a weekly chart.
- Current streak per habit (consecutive dates through today, or yesterday if today is not yet complete).
- The date picker lets you correct the last seven days. Statistics use the browser's local calendar date.
- Responsive layout, no framework or build step. Internet is required for online login and database access. Local demo works without Supabase; the external JS library may still be requested by the browser.

## Files
- `index.html`: interface and forms
- `style.css`: responsive design
- `app.js`: application behavior, local demo, statistics and authentication
- `config.js`: public Supabase configuration
- `schema.sql`: PostgreSQL tables, permissions, and security policies

## Verify online behavior
Create two different test accounts. In account A add a habit and a check-in. Sign out and sign in as account B: A's habits must not appear. Sign back in as A and verify persistence. Test the same account in another browser. This archive is not connected to a live Supabase project; live authentication and RLS must be verified in your own project before public deployment.

## Optional GitHub Pages deployment
Upload the files to a repository, enable GitHub Pages for the branch and root folder, then update Supabase's Site URL and allowed redirect URLs. Public project URL/publishable key are designed for browser use, but ensure RLS is enabled. Never publish private keys. The website uses the Supabase JavaScript v2 CDN.

Official docs: https://supabase.com/docs/guides/auth ; https://supabase.com/docs/guides/database/postgres/row-level-security ; https://supabase.com/docs/guides/getting-started/api-keys
