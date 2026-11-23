-- Make the published demo account read-only.
--
-- The demo credentials are in the README and docs, so anybody can sign in.
-- Until now the owner policies let that visitor edit and delete the seeded
-- rows, which would quietly destroy the portfolio demo. A periodic reset would
-- still leave a broken window and needs a service_role job; denying writes at
-- the database is smaller and has no window at all.
--
-- These are restrictive policies: they are ANDed with the existing `for all`
-- owner policies, which keep allowing SELECT. Writes by the demo account fail
-- with an RLS error. service_role bypasses RLS, so an admin reseed still works.
--
-- The match is on the email claim rather than a hard-coded uid so recreating
-- the demo user does not silently re-open writes.

create or replace function public.is_demo_account()
returns boolean
language sql
stable
as $$
  select coalesce(auth.jwt() ->> 'email', '') = 'demo@expensetracker.app';
$$;

-- ------------------------------------------------------------------ categories

drop policy if exists categories_demo_no_insert on public.categories;
create policy categories_demo_no_insert on public.categories
  as restrictive
  for insert
  with check (not public.is_demo_account());

drop policy if exists categories_demo_no_update on public.categories;
create policy categories_demo_no_update on public.categories
  as restrictive
  for update
  using (not public.is_demo_account())
  with check (not public.is_demo_account());

drop policy if exists categories_demo_no_delete on public.categories;
create policy categories_demo_no_delete on public.categories
  as restrictive
  for delete
  using (not public.is_demo_account());

-- --------------------------------------------------------------- subcategories

drop policy if exists subcategories_demo_no_insert on public.subcategories;
create policy subcategories_demo_no_insert on public.subcategories
  as restrictive
  for insert
  with check (not public.is_demo_account());

drop policy if exists subcategories_demo_no_update on public.subcategories;
create policy subcategories_demo_no_update on public.subcategories
  as restrictive
  for update
  using (not public.is_demo_account())
  with check (not public.is_demo_account());

drop policy if exists subcategories_demo_no_delete on public.subcategories;
create policy subcategories_demo_no_delete on public.subcategories
  as restrictive
  for delete
  using (not public.is_demo_account());

-- ---------------------------------------------------------------- transactions

drop policy if exists transactions_demo_no_insert on public.transactions;
create policy transactions_demo_no_insert on public.transactions
  as restrictive
  for insert
  with check (not public.is_demo_account());

drop policy if exists transactions_demo_no_update on public.transactions;
create policy transactions_demo_no_update on public.transactions
  as restrictive
  for update
  using (not public.is_demo_account())
  with check (not public.is_demo_account());

drop policy if exists transactions_demo_no_delete on public.transactions;
create policy transactions_demo_no_delete on public.transactions
  as restrictive
  for delete
  using (not public.is_demo_account());