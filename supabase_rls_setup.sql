-- Run this in Supabase SQL Editor only after reviewing the access model.
-- This starter uses Supabase Auth. It assumes all authenticated users
-- are trusted members of the same internal team.
-- Enable RLS and allow authenticated users to read/write these four tables.

alter table public.customer_orders enable row level security;
alter table public.order_items enable row level security;
alter table public.po_status_history enable row level security;
alter table public.order_item_history enable row level security;

create policy "Authenticated users can read customer orders"
on public.customer_orders for select to authenticated using (true);
create policy "Authenticated users can insert customer orders"
on public.customer_orders for insert to authenticated with check (true);
create policy "Authenticated users can update customer orders"
on public.customer_orders for update to authenticated using (true) with check (true);

create policy "Authenticated users can read order items"
on public.order_items for select to authenticated using (true);
create policy "Authenticated users can insert order items"
on public.order_items for insert to authenticated with check (true);
create policy "Authenticated users can update order items"
on public.order_items for update to authenticated using (true) with check (true);

create policy "Authenticated users can read PO history"
on public.po_status_history for select to authenticated using (true);
create policy "Authenticated users can insert PO history"
on public.po_status_history for insert to authenticated with check (true);

create policy "Authenticated users can read item history"
on public.order_item_history for select to authenticated using (true);
create policy "Authenticated users can insert item history"
on public.order_item_history for insert to authenticated with check (true);
