-- ============================================================
--  Pety · Estrutura do banco de dados (schema)
--  Rode este arquivo PRIMEIRO no Supabase (SQL Editor).
--  Ele cria as "gavetas" (tabelas) onde tudo fica salvo.
-- ============================================================

-- ---------- Tabelas de "listas fixas" (catálogo de apoio) ----------
create table if not exists categories (
  id   text primary key,
  name text not null,
  hue  int
);

create table if not exists pet_types (
  id   text primary key,
  name text not null
);

create table if not exists care_categories (
  id   text primary key,
  name text not null
);

-- ---------- Perfis de usuário (tutor ou lojista) ----------
-- Cada pessoa que faz login vira uma linha aqui.
create table if not exists profiles (
  id         uuid primary key references auth.users(id) on delete cascade,
  full_name  text,
  role       text not null default 'tutor',   -- 'tutor' (dono de pet) ou 'lojista' (dono de loja)
  created_at timestamptz not null default now()
);

-- ---------- Lojas ----------
create table if not exists stores (
  id           text primary key,
  owner_id     uuid references profiles(id) on delete set null, -- qual lojista é dono
  name         text not null,
  rating       numeric,
  reviews      int,
  distance_km  numeric,
  eta_min      int,
  delivery_fee numeric,
  min_order    numeric,
  open         boolean default true,
  delivered_by text,
  badge        text
);

-- ---------- Produtos (uma loja tem vários) ----------
create table if not exists products (
  id          text primary key,
  store_id    text references stores(id) on delete cascade,
  name        text not null,
  brand       text,
  category    text references categories(id),
  pet         text,
  weight      text,
  price       numeric not null,
  promo_price numeric,
  pix         numeric,
  rating      numeric,
  reviews     int,
  badges      text[],
  img         text,
  stock       int not null default 100,   -- estoque: quantas unidades existem
  active      boolean not null default true,
  updated_at  timestamptz not null default now()
);

-- ---------- Prestadores de serviço (vet, banho & tosa, etc.) ----------
create table if not exists providers (
  id            text primary key,
  name          text not null,
  type          text,
  category      text references care_categories(id),
  verified      boolean default false,
  rating        numeric,
  reviews       int,
  distance_km   numeric,
  price_from    numeric,
  location_type text,
  species       text[],
  next_slot     text,
  bio           text
);

-- ---------- Serviços que cada prestador oferece ----------
create table if not exists services (
  id          text primary key,
  provider_id text references providers(id) on delete cascade,
  name        text not null,
  duration    int,
  price       numeric not null
);

-- ---------- Avaliações do catálogo ----------
create table if not exists reviews (
  id      text primary key,
  author  text,
  target  text,          -- id do produto/loja/prestador avaliado
  rating  int,
  text    text
);

-- ============================================================
--  A PARTIR DAQUI: dados que o USUÁRIO/LOJA cria usando o app.
--  É isto que hoje se perde no refresh e passará a ficar salvo.
-- ============================================================

-- ---------- Pets cadastrados pelos tutores ----------
create table if not exists pets (
  id         uuid primary key default gen_random_uuid(),
  user_id    uuid not null references profiles(id) on delete cascade,
  name       text not null,
  species    text,
  breed      text,
  sex        text,
  age        text,
  weight     text,
  allergies  text,
  vet        text,
  next_event text,
  created_at timestamptz not null default now()
);

-- ---------- Favoritos (coração) ----------
create table if not exists favorites (
  user_id   uuid not null references profiles(id) on delete cascade,
  target_id text not null,           -- id do produto/loja/prestador favoritado
  created_at timestamptz not null default now(),
  primary key (user_id, target_id)
);

-- ---------- Pedidos ----------
create table if not exists orders (
  id           uuid primary key default gen_random_uuid(),
  user_id      uuid not null references profiles(id) on delete cascade,
  status_index int not null default 0,   -- 0=recebido ... 6=entregue
  total        numeric not null,
  items        jsonb not null,           -- lista de itens comprados
  address      text,
  payment      text,
  placed_at    timestamptz not null default now()
);

-- ---------- Agendamentos de serviço ----------
create table if not exists appointments (
  id          uuid primary key default gen_random_uuid(),
  user_id     uuid not null references profiles(id) on delete cascade,
  provider_id text references providers(id) on delete set null,
  service_id  text references services(id) on delete set null,
  pet_id      uuid references pets(id) on delete set null,
  date        text,
  time        text,
  notes       text,
  payment     text,
  status      text not null default 'Confirmado',
  created_at  timestamptz not null default now()
);

-- ---------- Cria o perfil automaticamente quando alguém se cadastra ----------
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer set search_path = public
as $$
begin
  insert into public.profiles (id, full_name, role)
  values (new.id, new.raw_user_meta_data->>'full_name', 'tutor');
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();
