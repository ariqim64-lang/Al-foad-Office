create table if not exists public.travel_cases (
  id bigint generated always as identity primary key,
  case_id text unique not null,
  full_name text not null,
  passport_no text unique not null,
  profession text,
  broker_office text,
  carrier_name text,
  status text not null,
  voucher_type text,
  currency text,
  amount numeric(12,2),
  delivered_to text,
  phone text,
  notes text,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

create table if not exists public.office_settings (
  id bigint generated always as identity primary key,
  office_name text,
  office_logo_url text,
  office_address text,
  office_phones text,
  allowed_currencies text,
  voucher_title text,
  voucher_footer text,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

create or replace function public.set_updated_at()
returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language plpgsql;

drop trigger if exists trg_travel_cases_updated_at on public.travel_cases;
create trigger trg_travel_cases_updated_at before update on public.travel_cases for each row execute function public.set_updated_at();

drop trigger if exists trg_office_settings_updated_at on public.office_settings;
create trigger trg_office_settings_updated_at before update on public.office_settings for each row execute function public.set_updated_at();

alter table public.travel_cases enable row level security;
alter table public.office_settings enable row level security;

create policy "public read cases"
on public.travel_cases for select using (true);

create policy "public read office settings"
on public.office_settings for select using (true);

create policy "authenticated insert cases"
on public.travel_cases for insert to authenticated with check (true);

create policy "authenticated update cases"
on public.travel_cases for update to authenticated using (true) with check (true);

create policy "authenticated insert office settings"
on public.office_settings for insert to authenticated with check (true);

create policy "authenticated update office settings"
on public.office_settings for update to authenticated using (true) with check (true);
