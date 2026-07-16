export const CATEGORIES = [
  { id: 'racoes', name: 'Rações', hue: 195 },
  { id: 'petiscos', name: 'Petiscos', hue: 40 },
  { id: 'coleiras', name: 'Coleiras e guias', hue: 95 },
  { id: 'brinquedos', name: 'Brinquedos', hue: 195 },
  { id: 'farmacia', name: 'Farmácia pet', hue: 40 },
  { id: 'higiene', name: 'Higiene', hue: 95 },
  { id: 'camas', name: 'Camas e casinhas', hue: 195 },
  { id: 'roupas', name: 'Roupas e acessórios', hue: 40 },
  { id: 'comedouros', name: 'Comedouros e bebedouros', hue: 95 },
  { id: 'areias', name: 'Areias e banheiros', hue: 195 },
  { id: 'antipulgas', name: 'Antipulgas e carrapatos', hue: 40 },
  { id: 'aquarismo', name: 'Aquarismo', hue: 95 },
  { id: 'aves', name: 'Aves', hue: 195 },
  { id: 'roedores', name: 'Roedores', hue: 40 },
  { id: 'repteis', name: 'Répteis', hue: 95 },
];

export const PET_TYPES = [
  { id: 'cachorro', name: 'Cachorros' },
  { id: 'gato', name: 'Gatos' },
  { id: 'ave', name: 'Aves' },
  { id: 'peixe', name: 'Peixes' },
  { id: 'roedor', name: 'Roedores' },
  { id: 'coelho', name: 'Coelhos' },
  { id: 'reptil', name: 'Répteis' },
  { id: 'outro', name: 'Outros pets' },
];

export const STORES = [
  { id: 's1', name: 'PetCenter Vila Mariana', rating: 4.8, reviews: 612, distanceKm: 1.2, etaMin: 35, deliveryFee: 6.9, minOrder: 30, open: true, deliveredBy: 'pety', badge: 'Frete grátis acima de R$ 80' },
  { id: 's2', name: 'Bicho Solto Pet Shop', rating: 4.6, reviews: 348, distanceKm: 2.4, etaMin: 45, deliveryFee: 9.9, minOrder: 40, open: true, deliveredBy: 'loja', badge: null },
  { id: 's3', name: 'Mundo Aquático', rating: 4.9, reviews: 201, distanceKm: 3.1, etaMin: 55, deliveryFee: 12.0, minOrder: 50, open: false, deliveredBy: 'loja', badge: null },
  { id: 's4', name: 'Cantinho das Aves & Roedores', rating: 4.7, reviews: 156, distanceKm: 4.0, etaMin: 50, deliveryFee: 8.5, minOrder: 35, open: true, deliveredBy: 'pety', badge: 'Novidades da semana' },
];

export const PRODUCTS = [
  { id: 'p1', storeId: 's1', name: 'Ração Premium Cães Adultos Frango', brand: 'Amigus', category: 'racoes', pet: 'cachorro', weight: '15kg', price: 219.9, promoPrice: 189.9, pix: 180.4, rating: 4.8, reviews: 214, badges: ['Oferta', 'Mais vendido'], img: 'ração cães 15kg' },
  { id: 'p2', storeId: 's1', name: 'Ração Filhotes Cães Pequeno Porte', brand: 'Amigus', category: 'racoes', pet: 'cachorro', weight: '3kg', price: 68.9, promoPrice: null, pix: 65.4, rating: 4.7, reviews: 98, badges: ['Entrega rápida'], img: 'ração filhotes 3kg' },
  { id: 'p3', storeId: 's2', name: 'Ração Gatos Adultos Salmão', brand: 'Katsu', category: 'racoes', pet: 'gato', weight: '10kg', price: 179.0, promoPrice: 159.0, pix: 151.05, rating: 4.9, reviews: 176, badges: ['Oferta'], img: 'ração gatos 10kg' },
  { id: 'p4', storeId: 's1', name: 'Petisco Dental Stick Cães', brand: 'DentClean', category: 'petiscos', pet: 'cachorro', weight: '180g', price: 24.9, promoPrice: null, pix: 23.6, rating: 4.5, reviews: 87, badges: [], img: 'petisco dental' },
  { id: 'p5', storeId: 's2', name: 'Petisco Cremoso Gatos Atum', brand: 'Katsu', category: 'petiscos', pet: 'gato', weight: '4x14g', price: 19.9, promoPrice: 15.9, pix: 15.11, rating: 4.6, reviews: 132, badges: ['Oferta'], img: 'petisco cremoso gatos' },
  { id: 'p6', storeId: 's1', name: 'Coleira Ajustável com Guia Combo', brand: 'Trilha', category: 'coleiras', pet: 'cachorro', weight: 'M', price: 79.9, promoPrice: null, pix: 75.9, rating: 4.4, reviews: 41, badges: [], img: 'coleira e guia' },
  { id: 'p7', storeId: 's2', name: 'Arranhador Torre para Gatos', brand: 'Gattini', category: 'brinquedos', pet: 'gato', weight: 'G', price: 249.0, promoPrice: 219.0, pix: 208.05, rating: 4.8, reviews: 65, badges: ['Recomendado'], img: 'arranhador torre' },
  { id: 'p8', storeId: 's1', name: 'Brinquedo Interativo Dispensador de Petisco', brand: 'PlayPet', category: 'brinquedos', pet: 'cachorro', weight: 'Único', price: 59.9, promoPrice: null, pix: 56.9, rating: 4.6, reviews: 58, badges: ['Últimas unidades'], img: 'brinquedo interativo' },
  { id: 'p9', storeId: 's1', name: 'Antipulgas e Carrapatos Cães até 10kg', brand: 'ProtegePet', category: 'antipulgas', pet: 'cachorro', weight: '1 pipeta', price: 89.9, promoPrice: 79.9, pix: 75.9, rating: 4.7, reviews: 143, badges: ['Oferta'], img: 'antipulgas pipeta' },
  { id: 'p10', storeId: 's2', name: 'Areia Higiênica Sílica Aroma Neutro', brand: 'CleanCat', category: 'areias', pet: 'gato', weight: '4kg', price: 44.9, promoPrice: null, pix: 42.6, rating: 4.5, reviews: 121, badges: ['Frete grátis'], img: 'areia higiênica' },
  { id: 'p11', storeId: 's3', name: 'Ração para Peixes Ornamentais Flocos', brand: 'AquaVida', category: 'aquarismo', pet: 'peixe', weight: '100g', price: 22.9, promoPrice: null, pix: 21.7, rating: 4.6, reviews: 34, badges: [], img: 'ração peixes' },
  { id: 'p12', storeId: 's4', name: 'Mix de Sementes para Calopsitas', brand: 'AsaLivre', category: 'aves', pet: 'ave', weight: '1kg', price: 34.9, promoPrice: 29.9, pix: 28.4, rating: 4.7, reviews: 52, badges: ['Oferta', 'Novidade'], img: 'mix sementes aves' },
  { id: 'p13', storeId: 's4', name: 'Feno Premium para Roedores e Coelhos', brand: 'CampoVerde', category: 'roedores', pet: 'roedor', weight: '1kg', price: 27.9, promoPrice: null, pix: 26.5, rating: 4.8, reviews: 45, badges: ['Recomendado'], img: 'feno roedores' },
  { id: 'p14', storeId: 's1', name: 'Shampoo Neutro Hipoalergênico', brand: 'CleanPet', category: 'higiene', pet: 'cachorro', weight: '500ml', price: 38.9, promoPrice: null, pix: 36.9, rating: 4.6, reviews: 77, badges: [], img: 'shampoo neutro' },
  { id: 'p15', storeId: 's2', name: 'Cama Redonda Acolchoada Pet', brand: 'SonoBom', category: 'camas', pet: 'gato', weight: 'M', price: 129.9, promoPrice: 109.9, pix: 104.4, rating: 4.9, reviews: 88, badges: ['Oferta', 'Mais vendido'], img: 'cama pet redonda' },
  { id: 'p16', storeId: 's3', name: 'Filtro Externo para Aquário 500L/h', brand: 'AquaVida', category: 'aquarismo', pet: 'peixe', weight: 'Único', price: 189.9, promoPrice: null, pix: 180.4, rating: 4.7, reviews: 29, badges: [], img: 'filtro aquário' },
];

export const PROVIDERS = [
  { id: 'v1', name: 'Dra. Camila Rocha', type: 'Veterinária clínica geral', category: 'veterinarios', verified: true, rating: 4.9, reviews: 184, distanceKm: 1.8, priceFrom: 120, locationType: 'Clínica e domicílio', species: ['cachorro', 'gato'], nextSlot: 'Hoje, 16:30', bio: 'Atendimento clínico geral e preventivo, com 12 anos de experiência em cães e gatos.' },
  { id: 'v2', name: 'Espaço Au Miau Banho & Tosa', type: 'Banho e tosa', category: 'banho-tosa', verified: true, rating: 4.8, reviews: 302, distanceKm: 2.2, priceFrom: 60, locationType: 'Loja física', species: ['cachorro', 'gato'], nextSlot: 'Hoje, 14:00', bio: 'Estrutura completa para banho, tosa higiênica e tosa na tesoura, com produtos hipoalergênicos.' },
  { id: 'v3', name: 'Rafael Souza — Pet Sitter', type: 'Pet sitter e passeador', category: 'pet-sitter', verified: true, rating: 4.7, reviews: 96, distanceKm: 0.9, priceFrom: 45, locationType: 'Domicílio do tutor', species: ['cachorro', 'gato', 'roedor'], nextSlot: 'Amanhã, 09:00', bio: 'Passeios e cuidados diários para pets de todos os portes, com atualizações por foto.' },
  { id: 'v4', name: 'Hotel Recanto Feliz', type: 'Hotel para pets', category: 'hotel', verified: true, rating: 4.9, reviews: 128, distanceKm: 5.4, priceFrom: 90, locationType: 'Instalações próprias', species: ['cachorro', 'gato'], nextSlot: 'Vagas para o fim de semana', bio: 'Hospedagem com áreas de recreação, monitoramento 24h e alimentação personalizada.' },
];

export const SERVICES = [
  { id: 'sv1', providerId: 'v1', name: 'Consulta clínica geral', duration: 40, price: 150 },
  { id: 'sv2', providerId: 'v1', name: 'Teleorientação veterinária', duration: 20, price: 90 },
  { id: 'sv3', providerId: 'v2', name: 'Banho completo', duration: 50, price: 60 },
  { id: 'sv4', providerId: 'v2', name: 'Tosa higiênica + banho', duration: 70, price: 95 },
  { id: 'sv5', providerId: 'v3', name: 'Passeio de 30 minutos', duration: 30, price: 45 },
  { id: 'sv6', providerId: 'v3', name: 'Visita e cuidados diários', duration: 60, price: 70 },
  { id: 'sv7', providerId: 'v4', name: 'Diária hospedagem', duration: 1440, price: 90 },
];

export const CARE_CATEGORIES = [
  { id: 'veterinarios', name: 'Veterinários' },
  { id: 'clinicas', name: 'Clínicas e hospitais' },
  { id: 'banho-tosa', name: 'Banho e tosa' },
  { id: 'hotel', name: 'Hotéis para pets' },
  { id: 'creche', name: 'Creches' },
  { id: 'pet-sitter', name: 'Pet sitters' },
  { id: 'passeador', name: 'Passeadores' },
  { id: 'adestrador', name: 'Adestradores' },
  { id: 'transporte', name: 'Transporte pet' },
  { id: 'vacinacao', name: 'Vacinação' },
];

export const PETS = [
  { id: 'pet1', name: 'Mel', species: 'Gato', breed: 'Siamês', sex: 'Fêmea', age: '4 anos', weight: '4.2kg', photo: 'gata mel', alerts: ['Vacina antirrábica vence em 12 dias'], allergies: 'Nenhuma registrada', vet: 'Dra. Camila Rocha', nextEvent: 'Check-up em 28/07/2026' },
  { id: 'pet2', name: 'Thor', species: 'Cão', breed: 'Golden Retriever', sex: 'Macho', age: '2 anos', weight: '28kg', photo: 'cão thor', alerts: [], allergies: 'Sensível a frango', vet: 'Dra. Camila Rocha', nextEvent: 'Banho agendado em 18/07/2026' },
  { id: 'pet3', name: 'Chico', species: 'Ave', breed: 'Calopsita', sex: 'Macho', age: '1 ano', weight: '95g', photo: 'calopsita chico', alerts: ['Troca de penas — reforçar cálcio'], allergies: 'Nenhuma registrada', vet: 'Não informado', nextEvent: 'Nenhum evento agendado' },
];

export const REVIEWS = [
  { id: 'r1', author: 'Fernanda A.', target: 'p1', rating: 5, text: 'Meu cachorro adorou, chegou rápido e bem embalado.' },
  { id: 'r2', author: 'Lucas M.', target: 's1', rating: 5, text: 'Loja muito organizada, entrega sempre no prazo.' },
  { id: 'r3', author: 'Beatriz S.', target: 'v1', rating: 5, text: 'Doutora atenciosa, explicou tudo sobre o tratamento.' },
];
