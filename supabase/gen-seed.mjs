// Gera o arquivo 02-seed.sql a partir do pety-data.js.
// Uso:  node supabase/gen-seed.mjs
import * as data from '../pety-data.js';
import { writeFileSync } from 'node:fs';

const q = (v) => {
  if (v === null || v === undefined) return 'null';
  if (typeof v === 'number') return String(v);
  if (typeof v === 'boolean') return v ? 'true' : 'false';
  if (Array.isArray(v)) {
    if (v.length === 0) return "'{}'";
    return "'{" + v.map((x) => '"' + String(x).replace(/"/g, '\\"') + '"').join(',') + "}'";
  }
  return "'" + String(v).replace(/'/g, "''") + "'";
};

const row = (vals) => '(' + vals.map(q).join(', ') + ')';
let out = `-- ============================================================
--  Pety · Dados iniciais (seed) — GERADO AUTOMATICAMENTE
--  Rode este arquivo DEPOIS do 01-schema.sql.
--  Ele preenche o catálogo (categorias, lojas, produtos, etc.).
--  Nao inclui dados de usuario: esses nascem quando as pessoas usam o app.
-- ============================================================

`;

// categories
out += 'insert into categories (id, name, hue) values\n';
out += data.CATEGORIES.map((c) => row([c.id, c.name, c.hue])).join(',\n');
out += '\non conflict (id) do nothing;\n\n';

// pet_types
out += 'insert into pet_types (id, name) values\n';
out += data.PET_TYPES.map((p) => row([p.id, p.name])).join(',\n');
out += '\non conflict (id) do nothing;\n\n';

// care_categories
out += 'insert into care_categories (id, name) values\n';
out += data.CARE_CATEGORIES.map((c) => row([c.id, c.name])).join(',\n');
out += '\non conflict (id) do nothing;\n\n';

// stores
out += 'insert into stores (id, name, rating, reviews, distance_km, eta_min, delivery_fee, min_order, open, delivered_by, badge) values\n';
out += data.STORES.map((s) => row([s.id, s.name, s.rating, s.reviews, s.distanceKm, s.etaMin, s.deliveryFee, s.minOrder, s.open, s.deliveredBy, s.badge])).join(',\n');
out += '\non conflict (id) do nothing;\n\n';

// products
out += 'insert into products (id, store_id, name, brand, category, pet, weight, price, promo_price, pix, rating, reviews, badges, img) values\n';
out += data.PRODUCTS.map((p) => row([p.id, p.storeId, p.name, p.brand, p.category, p.pet, p.weight, p.price, p.promoPrice, p.pix, p.rating, p.reviews, p.badges, p.img])).join(',\n');
out += '\non conflict (id) do nothing;\n\n';

// providers
out += 'insert into providers (id, name, type, category, verified, rating, reviews, distance_km, price_from, location_type, species, next_slot, bio) values\n';
out += data.PROVIDERS.map((p) => row([p.id, p.name, p.type, p.category, p.verified, p.rating, p.reviews, p.distanceKm, p.priceFrom, p.locationType, p.species, p.nextSlot, p.bio])).join(',\n');
out += '\non conflict (id) do nothing;\n\n';

// services
out += 'insert into services (id, provider_id, name, duration, price) values\n';
out += data.SERVICES.map((s) => row([s.id, s.providerId, s.name, s.duration, s.price])).join(',\n');
out += '\non conflict (id) do nothing;\n\n';

// reviews
out += 'insert into reviews (id, author, target, rating, text) values\n';
out += data.REVIEWS.map((r) => row([r.id, r.author, r.target, r.rating, r.text])).join(',\n');
out += '\non conflict (id) do nothing;\n';

writeFileSync(new URL('./02-seed.sql', import.meta.url), out);
console.log('OK -> supabase/02-seed.sql');
