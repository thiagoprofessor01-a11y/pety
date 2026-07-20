-- ============================================================
--  Pety · Dados iniciais (seed) — GERADO AUTOMATICAMENTE
--  Rode este arquivo DEPOIS do 01-schema.sql.
--  Ele preenche o catálogo (categorias, lojas, produtos, etc.).
--  Nao inclui dados de usuario: esses nascem quando as pessoas usam o app.
-- ============================================================

insert into categories (id, name, hue) values
('racoes', 'Rações', 195),
('petiscos', 'Petiscos', 40),
('coleiras', 'Coleiras e guias', 95),
('brinquedos', 'Brinquedos', 195),
('farmacia', 'Farmácia pet', 40),
('higiene', 'Higiene', 95),
('camas', 'Camas e casinhas', 195),
('roupas', 'Roupas e acessórios', 40),
('comedouros', 'Comedouros e bebedouros', 95),
('areias', 'Areias e banheiros', 195),
('antipulgas', 'Antipulgas e carrapatos', 40),
('aquarismo', 'Aquarismo', 95),
('aves', 'Aves', 195),
('roedores', 'Roedores', 40),
('repteis', 'Répteis', 95)
on conflict (id) do nothing;

insert into pet_types (id, name) values
('cachorro', 'Cachorros'),
('gato', 'Gatos'),
('ave', 'Aves'),
('peixe', 'Peixes'),
('roedor', 'Roedores'),
('coelho', 'Coelhos'),
('reptil', 'Répteis'),
('outro', 'Outros pets')
on conflict (id) do nothing;

insert into care_categories (id, name) values
('veterinarios', 'Veterinários'),
('clinicas', 'Clínicas e hospitais'),
('banho-tosa', 'Banho e tosa'),
('hotel', 'Hotéis para pets'),
('creche', 'Creches'),
('pet-sitter', 'Pet sitters'),
('passeador', 'Passeadores'),
('adestrador', 'Adestradores'),
('transporte', 'Transporte pet'),
('vacinacao', 'Vacinação')
on conflict (id) do nothing;

insert into stores (id, name, rating, reviews, distance_km, eta_min, delivery_fee, min_order, open, delivered_by, badge) values
('s1', 'PetCenter Vila Mariana', 4.8, 612, 1.2, 35, 6.9, 30, true, 'pety', 'Frete grátis acima de R$ 80'),
('s2', 'Bicho Solto Pet Shop', 4.6, 348, 2.4, 45, 9.9, 40, true, 'loja', null),
('s3', 'Mundo Aquático', 4.9, 201, 3.1, 55, 12, 50, false, 'loja', null),
('s4', 'Cantinho das Aves & Roedores', 4.7, 156, 4, 50, 8.5, 35, true, 'pety', 'Novidades da semana')
on conflict (id) do nothing;

insert into products (id, store_id, name, brand, category, pet, weight, price, promo_price, pix, rating, reviews, badges, img) values
('p1', 's1', 'Ração Premium Cães Adultos Frango', 'Amigus', 'racoes', 'cachorro', '15kg', 219.9, 189.9, 180.4, 4.8, 214, '{"Oferta","Mais vendido"}', 'ração cães 15kg'),
('p2', 's1', 'Ração Filhotes Cães Pequeno Porte', 'Amigus', 'racoes', 'cachorro', '3kg', 68.9, null, 65.4, 4.7, 98, '{"Entrega rápida"}', 'ração filhotes 3kg'),
('p3', 's2', 'Ração Gatos Adultos Salmão', 'Katsu', 'racoes', 'gato', '10kg', 179, 159, 151.05, 4.9, 176, '{"Oferta"}', 'ração gatos 10kg'),
('p4', 's1', 'Petisco Dental Stick Cães', 'DentClean', 'petiscos', 'cachorro', '180g', 24.9, null, 23.6, 4.5, 87, '{}', 'petisco dental'),
('p5', 's2', 'Petisco Cremoso Gatos Atum', 'Katsu', 'petiscos', 'gato', '4x14g', 19.9, 15.9, 15.11, 4.6, 132, '{"Oferta"}', 'petisco cremoso gatos'),
('p6', 's1', 'Coleira Ajustável com Guia Combo', 'Trilha', 'coleiras', 'cachorro', 'M', 79.9, null, 75.9, 4.4, 41, '{}', 'coleira e guia'),
('p7', 's2', 'Arranhador Torre para Gatos', 'Gattini', 'brinquedos', 'gato', 'G', 249, 219, 208.05, 4.8, 65, '{"Recomendado"}', 'arranhador torre'),
('p8', 's1', 'Brinquedo Interativo Dispensador de Petisco', 'PlayPet', 'brinquedos', 'cachorro', 'Único', 59.9, null, 56.9, 4.6, 58, '{"Últimas unidades"}', 'brinquedo interativo'),
('p9', 's1', 'Antipulgas e Carrapatos Cães até 10kg', 'ProtegePet', 'antipulgas', 'cachorro', '1 pipeta', 89.9, 79.9, 75.9, 4.7, 143, '{"Oferta"}', 'antipulgas pipeta'),
('p10', 's2', 'Areia Higiênica Sílica Aroma Neutro', 'CleanCat', 'areias', 'gato', '4kg', 44.9, null, 42.6, 4.5, 121, '{"Frete grátis"}', 'areia higiênica'),
('p11', 's3', 'Ração para Peixes Ornamentais Flocos', 'AquaVida', 'aquarismo', 'peixe', '100g', 22.9, null, 21.7, 4.6, 34, '{}', 'ração peixes'),
('p12', 's4', 'Mix de Sementes para Calopsitas', 'AsaLivre', 'aves', 'ave', '1kg', 34.9, 29.9, 28.4, 4.7, 52, '{"Oferta","Novidade"}', 'mix sementes aves'),
('p13', 's4', 'Feno Premium para Roedores e Coelhos', 'CampoVerde', 'roedores', 'roedor', '1kg', 27.9, null, 26.5, 4.8, 45, '{"Recomendado"}', 'feno roedores'),
('p14', 's1', 'Shampoo Neutro Hipoalergênico', 'CleanPet', 'higiene', 'cachorro', '500ml', 38.9, null, 36.9, 4.6, 77, '{}', 'shampoo neutro'),
('p15', 's2', 'Cama Redonda Acolchoada Pet', 'SonoBom', 'camas', 'gato', 'M', 129.9, 109.9, 104.4, 4.9, 88, '{"Oferta","Mais vendido"}', 'cama pet redonda'),
('p16', 's3', 'Filtro Externo para Aquário 500L/h', 'AquaVida', 'aquarismo', 'peixe', 'Único', 189.9, null, 180.4, 4.7, 29, '{}', 'filtro aquário')
on conflict (id) do nothing;

insert into providers (id, name, type, category, verified, rating, reviews, distance_km, price_from, location_type, species, next_slot, bio) values
('v1', 'Dra. Camila Rocha', 'Veterinária clínica geral', 'veterinarios', true, 4.9, 184, 1.8, 120, 'Clínica e domicílio', '{"cachorro","gato"}', 'Hoje, 16:30', 'Atendimento clínico geral e preventivo, com 12 anos de experiência em cães e gatos.'),
('v2', 'Espaço Au Miau Banho & Tosa', 'Banho e tosa', 'banho-tosa', true, 4.8, 302, 2.2, 60, 'Loja física', '{"cachorro","gato"}', 'Hoje, 14:00', 'Estrutura completa para banho, tosa higiênica e tosa na tesoura, com produtos hipoalergênicos.'),
('v3', 'Rafael Souza — Pet Sitter', 'Pet sitter e passeador', 'pet-sitter', true, 4.7, 96, 0.9, 45, 'Domicílio do tutor', '{"cachorro","gato","roedor"}', 'Amanhã, 09:00', 'Passeios e cuidados diários para pets de todos os portes, com atualizações por foto.'),
('v4', 'Hotel Recanto Feliz', 'Hotel para pets', 'hotel', true, 4.9, 128, 5.4, 90, 'Instalações próprias', '{"cachorro","gato"}', 'Vagas para o fim de semana', 'Hospedagem com áreas de recreação, monitoramento 24h e alimentação personalizada.')
on conflict (id) do nothing;

insert into services (id, provider_id, name, duration, price) values
('sv1', 'v1', 'Consulta clínica geral', 40, 150),
('sv2', 'v1', 'Teleorientação veterinária', 20, 90),
('sv3', 'v2', 'Banho completo', 50, 60),
('sv4', 'v2', 'Tosa higiênica + banho', 70, 95),
('sv5', 'v3', 'Passeio de 30 minutos', 30, 45),
('sv6', 'v3', 'Visita e cuidados diários', 60, 70),
('sv7', 'v4', 'Diária hospedagem', 1440, 90)
on conflict (id) do nothing;

insert into reviews (id, author, target, rating, text) values
('r1', 'Fernanda A.', 'p1', 5, 'Meu cachorro adorou, chegou rápido e bem embalado.'),
('r2', 'Lucas M.', 's1', 5, 'Loja muito organizada, entrega sempre no prazo.'),
('r3', 'Beatriz S.', 'v1', 5, 'Doutora atenciosa, explicou tudo sobre o tratamento.')
on conflict (id) do nothing;
