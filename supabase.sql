-- Banco de Exámenes FIIS-UNI · esquema para Supabase
-- Pega TODO este archivo en: tu proyecto Supabase → SQL Editor → Run

create table if not exists public.examenes (
  id         bigint generated always as identity primary key,
  curso      text not null,          -- id del curso en la app (ej. 'qui1')
  tipo       text not null,          -- 'PC1'..'PC5', 'EP' (parcial), 'EF' (final)
  docente    text,                   -- solo para PCs; null en parcial/final
  periodo    text not null,          -- ej. '2025-1'
  url        text,                   -- enlace al PDF del examen
  sol_url    text,                   -- enlace al solucionario
  sol        boolean default false,  -- true si hay solucionario
  created_at timestamptz default now()
);

-- Seguridad: cualquiera puede LEER y APORTAR, pero nadie puede
-- editar ni borrar desde la app (eso solo tú, desde este panel).
grant usage on schema public to anon;
grant select, insert on public.examenes to anon;
grant usage, select on all sequences in schema public to anon;

alter table public.examenes enable row level security;

create policy "lectura publica"
  on public.examenes for select
  to anon using (true);

create policy "aportes publicos"
  on public.examenes for insert
  to anon with check (
    curso is not null and tipo is not null and periodo ~ '^20\d\d-[0-3]$'
  );

-- Exámenes iniciales (los mismos de ejemplo de la app; edítalos o bórralos
-- desde Table Editor cuando cargues los reales)
insert into public.examenes (curso, tipo, docente, periodo, sol) values
  ('qui1','EF',null,'2025-1',false);  -- Examen Final Química I del 03/07/25
