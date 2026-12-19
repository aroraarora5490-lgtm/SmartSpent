# SmartSpent

A responsive personal expense tracker built with React, Vite, Recharts and Supabase.

## Features
- Dashboard: balance, income, expenses and monthly net savings
- Add, edit and delete income/expense transactions
- Search, filter and CSV export
- Monthly category budgets with 80% and over-budget warnings
- Cash-flow and category charts
- Responsive mobile and desktop layout
- Light/dark appearance toggle
- INR currency formatting
- Supabase email/password authentication and per-user transaction security
- Local preview mode if Supabase credentials are not configured

## Run locally
1. Install Node.js 20 or newer.
2. Extract this folder and open a terminal inside it.
3. Run `npm install`.
4. Run `npm run dev`.
5. Open the local URL printed by Vite.

## Enable real accounts and cloud data
1. Create a project at https://supabase.com.
2. In Supabase, open SQL Editor and run `supabase/schema.sql`.
3. Copy the Project URL and anon/public key from Project Settings → API.
4. Copy `.env.example` to `.env` and fill in:
   - `VITE_SUPABASE_URL`
   - `VITE_SUPABASE_ANON_KEY`
5. Restart the Vite server.
6. In Supabase Authentication settings, configure your allowed redirect URLs for local development and production.

When Supabase is configured, users can register/sign in and transaction records are stored in the database with row-level security. Without it, the app uses browser local storage for a local preview; that data does not sync across devices and is not a secure multi-user account system.

## Build for deployment
Run `npm run build`. Deploy the generated `dist` folder to Vercel or another static host. Add the same `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY` environment variables in the hosting project, and configure the production redirect URL in Supabase.

## Important production notes
- The included SQL enables row-level security for transactions and budgets.
- The current UI persists budgets in local browser storage. A follow-up implementation should connect the Budgets page to the `budgets` table for cloud-synced budgets.
- Configure Supabase email confirmation, password reset email templates, backups, and domain/redirect settings before public launch.
- Never put a Supabase service-role key in frontend environment variables. Only use the anon/public key in this client app.
