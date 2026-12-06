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
