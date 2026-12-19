-- SmartSpent database schema (run in Supabase SQL Editor)
create table if not exists public.transactions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null,
  amount numeric(12,2) not null check (amount > 0),
  type text not null check (type in ('income','expense')),
  category text not null,
  date date not null default current_date,
  method text,
  description text,
  created_at timestamptz not null default now()
);
alter table public.transactions enable row level security;
create policy "Users can read their own transactions" on public.transactions for select using (auth.uid() = user_id);
create policy "Users can insert their own transactions" on public.transactions for insert with check (auth.uid() = user_id);
create policy "Users can update their own transactions" on public.transactions for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Users can delete their own transactions" on public.transactions for delete using (auth.uid() = user_id);
create index if not exists transactions_user_date_idx on public.transactions(user_id, date desc);

create table if not exists public.budgets (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  category text not null,
  amount numeric(12,2) not null check (amount > 0),
  month date not null,
  created_at timestamptz not null default now(),
  unique(user_id, category, month)
);
alter table public.budgets enable row level security;
create policy "Users manage their own budgets" on public.budgets for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
