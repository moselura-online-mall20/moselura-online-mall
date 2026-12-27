-- Moselura Online Mall: seller product ownership upgrade
-- Review and run this in Supabase SQL Editor for project xeksavendzqohswvgfcp.
-- Existing products remain unchanged (seller_id stays NULL).

alter table public.mall_products add column if not exists seller_id uuid references public.mall_sellers(id) on delete set null;
create index if not exists mall_products_seller_id_idx on public.mall_products(seller_id);

alter table public.mall_products enable row level security;

-- Approved sellers may read only their own products (public active-product policies remain intact).
drop policy if exists seller_read_own_products on public.mall_products;
create policy seller_read_own_products on public.mall_products
for select to authenticated using (seller_id in (select id from public.mall_sellers where user_id = auth.uid() and status = 'approved'));

drop policy if exists seller_insert_own_products on public.mall_products;
create policy seller_insert_own_products on public.mall_products
for insert to authenticated with check (seller_id in (select id from public.mall_sellers where user_id = auth.uid() and status = 'approved'));

drop policy if exists seller_update_own_products on public.mall_products;
create policy seller_update_own_products on public.mall_products
for update to authenticated using (seller_id in (select id from public.mall_sellers where user_id = auth.uid() and status = 'approved'))
with check (seller_id in (select id from public.mall_sellers where user_id = auth.uid() and status = 'approved'));

drop policy if exists seller_delete_own_products on public.mall_products;
create policy seller_delete_own_products on public.mall_products
for delete to authenticated using (seller_id in (select id from public.mall_sellers where user_id = auth.uid() and status = 'approved'));
