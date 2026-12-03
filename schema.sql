-- E-MARQENTO initial schema (Supabase/Postgres)
create extension if not exists pgcrypto;

create type public.account_role as enum ('customer','seller','admin');
create type public.seller_status as enum ('pending','approved','rejected','suspended');
create type public.order_source as enum ('customer','admin_assigned','internal_test');
create type public.order_status as enum ('pending','accepted','declined','processing','ready_for_pickup','completed','cancelled');

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null default '',
  role public.account_role not null default 'customer',
  created_at timestamptz not null default now()
);

create table public.sellers (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null unique references public.profiles(id) on delete cascade,
  store_name text not null,
  status public.seller_status not null default 'pending',
  country text,
  created_at timestamptz not null default now()
);

create table public.catalog_products (
  id uuid primary key default gen_random_uuid(),
  sku text unique not null,
  title text not null,
  description text not null default '',
  image_url text,
  active boolean not null default true,
  created_at timestamptz not null default now()
);

create table public.seller_listings (
  id uuid primary key default gen_random_uuid(),
  seller_id uuid not null references public.sellers(id) on delete cascade,
  product_id uuid not null references public.catalog_products(id),
  price_usd numeric(12,2) not null check (price_usd >= 0),
  quantity integer not null default 0 check (quantity >= 0),
  active boolean not null default true,
  created_at timestamptz not null default now(),
  unique (seller_id, product_id)
);

create table public.marketplace_orders (
  id uuid primary key default gen_random_uuid(),
  seller_id uuid not null references public.sellers(id),
  customer_user_id uuid references public.profiles(id),
  source public.order_source not null,
  status public.order_status not null default 'pending',
  total_usd numeric(12,2) not null check (total_usd >= 0),
  created_at timestamptz not null default now()
);

create table public.wallet_ledger (
  id uuid primary key default gen_random_uuid(),
  seller_id uuid not null references public.sellers(id),
  amount_usd numeric(12,2) not null,
  entry_type text not null check (entry_type in ('credit','debit')),
  balance_type text not null check (balance_type in ('real','pending','promotional_demo')),
  reason text not null,
  created_by uuid references public.profiles(id),
  created_at timestamptz not null default now()
);

create table public.audit_log (
  id uuid primary key default gen_random_uuid(),
  actor_user_id uuid references public.profiles(id),
  action text not null,
  entity_type text not null,
  entity_id uuid,
  details jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

alter table public.profiles enable row level security;
alter table public.sellers enable row level security;
alter table public.catalog_products enable row level security;
alter table public.seller_listings enable row level security;
alter table public.marketplace_orders enable row level security;
alter table public.wallet_ledger enable row level security;
alter table public.audit_log enable row level security;

-- Users can read/update only their own basic profile.
create policy "profile_select_own" on public.profiles for select using (auth.uid() = id);
create policy "profile_update_own" on public.profiles for update using (auth.uid() = id);

-- Approved catalog is visible to signed-in users; catalog writes are server/admin only.
create policy "catalog_read_active" on public.catalog_products for select using (active = true);

-- Sellers can read their own seller record and own listings/orders/ledger.
create policy "seller_read_own" on public.sellers for select
using (user_id = auth.uid());

create policy "seller_listings_read_own" on public.seller_listings for select
using (exists (select 1 from public.sellers s where s.id = seller_id and s.user_id = auth.uid()));

create policy "seller_orders_read_own" on public.marketplace_orders for select
using (exists (select 1 from public.sellers s where s.id = seller_id and s.user_id = auth.uid()));

create policy "seller_ledger_read_own" on public.wallet_ledger for select
using (exists (select 1 from public.sellers s where s.id = seller_id and s.user_id = auth.uid()));

-- IMPORTANT: privileged admin writes must go through trusted server-side code
-- using the Supabase service role key. Never expose that key in browser/mobile apps.
