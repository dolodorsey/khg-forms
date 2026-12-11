-- Service-only settings for the team-onboarding function (preview key for testing before the NDA is approved).
create table if not exists public.team_onboarding_settings (
  key text primary key,
  value text not null,
  updated_at timestamptz not null default now()
);
alter table public.team_onboarding_settings enable row level security;
drop policy if exists "team_onboarding_settings service all" on public.team_onboarding_settings;
create policy "team_onboarding_settings service all" on public.team_onboarding_settings for all to service_role using (true) with check (true);
revoke all on public.team_onboarding_settings from anon, authenticated;
insert into public.team_onboarding_settings(key, value)
values ('preview_key', encode(extensions.gen_random_bytes(24), 'hex'))
on conflict (key) do nothing;
