-- ============================================================
--  Pety · Regras de segurança (RLS = Row Level Security)
--  Rode este arquivo POR ÚLTIMO.
--
--  Por quê isto é OBRIGATÓRIO:
--  a "chave pública" (anon key) fica visível no app. Sem estas
--  regras, qualquer pessoa poderia ler ou APAGAR os dados de todos.
--  As regras dizem: "cada um só mexe no que é seu".
-- ============================================================

-- ---------- Catálogo: TODO MUNDO PODE LER, ninguém anônimo escreve ----------
alter table categories       enable row level security;
alter table pet_types        enable row level security;
alter table care_categories  enable row level security;
alter table stores           enable row level security;
alter table products         enable row level security;
alter table providers        enable row level security;
alter table services         enable row level security;
alter table reviews          enable row level security;

create policy "cat leitura publica"       on categories      for select using (true);
create policy "pettypes leitura publica"  on pet_types       for select using (true);
create policy "carecat leitura publica"   on care_categories for select using (true);
create policy "stores leitura publica"    on stores          for select using (true);
create policy "products leitura publica"  on products        for select using (true);
create policy "providers leitura publica" on providers       for select using (true);
create policy "services leitura publica"  on services        for select using (true);
create policy "reviews leitura publica"   on reviews         for select using (true);

-- Loja só edita/cria produtos da PRÓPRIA loja
create policy "loja edita seus produtos" on products for update
  using  (auth.uid() = (select owner_id from stores where id = products.store_id))
  with check (auth.uid() = (select owner_id from stores where id = products.store_id));

create policy "loja cria produtos na sua loja" on products for insert
  with check (auth.uid() = (select owner_id from stores where id = products.store_id));

create policy "loja apaga seus produtos" on products for delete
  using (auth.uid() = (select owner_id from stores where id = products.store_id));

-- Lojista edita os dados da própria loja
create policy "lojista edita sua loja" on stores for update
  using (auth.uid() = owner_id) with check (auth.uid() = owner_id);

-- ---------- Perfis ----------
alter table profiles enable row level security;
create policy "vejo meu perfil"   on profiles for select using (auth.uid() = id);
create policy "edito meu perfil"  on profiles for update using (auth.uid() = id);

-- ---------- Dados do usuário: cada um só mexe no que é seu ----------
alter table pets         enable row level security;
alter table favorites    enable row level security;
alter table orders       enable row level security;
alter table appointments enable row level security;

create policy "meus pets"         on pets         for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "meus favoritos"    on favorites    for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "meus pedidos"      on orders       for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "meus agendamentos" on appointments for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
