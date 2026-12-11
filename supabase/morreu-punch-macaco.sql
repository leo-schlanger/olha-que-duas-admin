-- Notícias Olha que Duas, 11 dez 2026. Texto final em rascunhos/morreu-punch-macaco/final.md; capa enviada pelo Leo.

INSERT INTO vinagre_posts (
  slug, title, excerpt, content, cover_url, og_image_url, is_published, published_at,
  program_id, author, seo_title, seo_description
)
VALUES (
  'morreu-punch-macaco',
  $q$Morreu Punch, o macaquinho que conquistou o coração do mundo$q$,
  $q$O mundo despede-se de um pequeno ser que emocionou milhões de pessoas.$q$,
  $mc$<p>Punch, o macaquinho japonês que, após ser rejeitado pela mãe, encontrou conforto e carinho num orangotango de peluche, morreu com apenas um ano e quatro meses.</p>
<p>Estava a receber tratamento para uma infeção intestinal, mas a causa exata da sua morte continua a ser investigada.</p>
<p>A sua história tornou-se um símbolo de ternura, superação e necessidade de afeto.</p>
<p>Tão pequeno e com tanto para nos ensinar!</p>
<p>Que nunca nos esqueçamos de que os animais também sentem medo, solidão e necessidade de amor.</p>
<p>Descansa em paz, pequeno Punch.</p>$mc$,
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-morreu-punch-macaco-capa.jpg',
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-morreu-punch-macaco-og.jpg',
  true,
  '2026-12-11 14:51:00+00',
  (SELECT id FROM exclusive_programs WHERE slug = 'noticias-olha-que-duas'),
  '',
  $q$Morreu Punch, o macaquinho do orangotango de peluche$q$,
  $q$Punch, o macaquinho japonês rejeitado pela mãe que encontrou conforto num orangotango de peluche, morreu com apenas um ano e quatro meses.$q$
)
ON CONFLICT (slug) DO UPDATE SET
  title = EXCLUDED.title,
  excerpt = EXCLUDED.excerpt,
  content = EXCLUDED.content,
  cover_url = EXCLUDED.cover_url,
  og_image_url = EXCLUDED.og_image_url,
  is_published = EXCLUDED.is_published,
  published_at = EXCLUDED.published_at,
  program_id = EXCLUDED.program_id,
  author = EXCLUDED.author,
  seo_title = EXCLUDED.seo_title,
  seo_description = EXCLUDED.seo_description;
