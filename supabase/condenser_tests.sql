-- Table the Condenser Water Check app writes to (Supabase project: Backroads-fishing).
-- RLS is on with no policies, so only the Supabase connector / dashboard can read or write it.
create table if not exists public.condenser_tests (
  id text primary key,
  unit text not null,
  tested_at timestamptz,
  refrigerant text,
  air_in_f numeric,
  air_rh numeric,
  head_psig numeric,
  liquid_psig numeric,
  sct_f numeric,
  water_in_f numeric,
  water_out_f numeric,
  rise_f numeric,
  gpm numeric,
  approach_f numeric,
  heat_btuh numeric,
  could_save_gpm numeric,
  subcool_f numeric,
  suction_psig numeric,
  superheat_f numeric,
  comp_ratio numeric,
  water_dp_psi numeric,
  full_open_gpm numeric,
  headroom_x numeric,
  avg_amps numeric,
  imbalance_pct numeric,
  pct_rla numeric,
  compressor text,
  findings text,
  notes text,
  air_notes text,
  condensate_lb_per_h numeric,
  latent_btuh numeric,
  charge_change_oz numeric,
  nameplate_oz numeric,
  evap_superheat_f numeric,
  deleted boolean not null default false,
  raw jsonb,
  updated_at timestamptz not null default now()
);
alter table public.condenser_tests enable row level security;

-- Dump everything:
-- select * from public.condenser_tests where not deleted order by unit, tested_at;

-- Change history: every edit or delete keeps a copy of the row it replaced.
-- Not readable or writable from the app (RLS on, no grants); read it from the SQL editor.
create table if not exists public.condenser_tests_history (
  hist_id    bigint generated always as identity primary key,
  test_id    text not null,
  op         text not null,
  changed_at timestamptz not null default now(),
  old_row    jsonb not null,
  new_row    jsonb
);
create index if not exists condenser_tests_history_test_id on public.condenser_tests_history (test_id, changed_at desc);
alter table public.condenser_tests_history enable row level security;
revoke all on public.condenser_tests_history from anon, authenticated;

create or replace function public.condenser_tests_keep_history()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  if tg_op = 'UPDATE' then
    if to_jsonb(old) - 'updated_at' is distinct from to_jsonb(new) - 'updated_at' then
      insert into public.condenser_tests_history (test_id, op, old_row, new_row)
      values (old.id, 'update', to_jsonb(old), to_jsonb(new));
    end if;
    return new;
  else
    insert into public.condenser_tests_history (test_id, op, old_row, new_row)
    values (old.id, 'delete', to_jsonb(old), null);
    return old;
  end if;
end;
$$;
revoke all on function public.condenser_tests_keep_history() from public, anon, authenticated;

drop trigger if exists condenser_tests_history_trg on public.condenser_tests;
create trigger condenser_tests_history_trg
  after update or delete on public.condenser_tests
  for each row execute function public.condenser_tests_keep_history();

-- Read and restore the change history from the app (passcode required).
create or replace function public.condenser_history_list(p_limit int default 300)
returns table (hist_id bigint, test_id text, op text, changed_at timestamptz, old_row jsonb, new_row jsonb)
language plpgsql stable security definer set search_path = public as $$
begin
  if not (public.condenser_app_key_ok() or session_user = 'postgres') then
    raise exception 'not allowed' using errcode = '42501';
  end if;
  return query
    select h.hist_id, h.test_id, h.op, h.changed_at, h.old_row, h.new_row
    from public.condenser_tests_history h
    order by h.changed_at desc, h.hist_id desc
    limit greatest(1, least(coalesce(p_limit, 300), 2000));
end;
$$;
-- condenser_history_restore(p_hist_id): upserts the row from old_row; see the migration
-- "condenser_history_read_restore" in Supabase for the full column list.
grant execute on function public.condenser_history_list(int) to anon;
