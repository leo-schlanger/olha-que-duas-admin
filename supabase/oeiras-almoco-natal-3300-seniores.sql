-- Notícias Olha que Duas, 14 dez 2026. Texto colado pelo Leo, sem reescrita.
-- Capa enviada pelo Leo (Downloads/capa_noticia.jpg, 1279×1600). OG é o cartaz inteiro em 1200×630.
-- Sem assinatura: o site mostra o autor do programa, «Olha que Duas».

INSERT INTO vinagre_posts (
  slug, title, excerpt, content, cover_url, og_image_url, is_published, published_at,
  program_id, author, seo_title, seo_description
)
VALUES (
  'oeiras-almoco-natal-3300-seniores',
  $q$Câmara Municipal de Oeiras celebra o Natal com almoço para mais de 3.300 seniores$q$,
  $q$A iniciativa decorre entre os dias 14 e 16 de dezembro, na Cidade do Futebol, e conta com animação de José Carlos Malato e baile. A autarquia vai ainda distribuir mais de 2.700 cabazes de Natal.$q$,
  $mc$<p>OEIRAS – A Câmara Municipal de Oeiras volta a reunir a população sénior do concelho à mesa para o tradicional Almoço de Natal. A iniciativa, que arranca hoje, dia 14 de dezembro, prolonga-se até quarta-feira, dia 16, na Cidade do Futebol, acolhendo mais de 3.300 participantes ao longo dos três dias.</p>
<p>O desdobramento do evento em três datas resulta da forte adesão dos munícipes, cujas inscrições esgotaram em menos de meio-dia. Em cada uma das jornadas, o convívio tem início marcado para as 12h30 e prolonga-se pela tarde dentro, contando com a presença do apresentador José Carlos Malato na animação e com um baile dedicado aos participantes.</p>
<p>Paralelamente aos almoços, o município assegura o apoio a quem não pôde marcar presença na iniciativa através da entrega do Cabaz de Natal. Mais de 2.700 idosos do concelho vão beneficiar desta oferta — atribuída à razão de um cabaz por habitação — cuja distribuição está agendada para o dia 17 de dezembro.</p>
<p>Com esta programação festiva, a autarquia oeirense reforça a sua política de proximidade e apoio social, sublinhando a importância de combater o isolamento e de promover o envelhecimento ativo, a partilha e o fortalecimento dos laços comunitários numa época marcada pelo afeto.</p>$mc$,
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-oeiras-almoco-natal-3300-seniores-capa.jpg',
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-oeiras-almoco-natal-3300-seniores-og.jpg',
  true,
  '2026-12-14 14:15:00+00',
  (SELECT id FROM exclusive_programs WHERE slug = 'noticias-olha-que-duas'),
  '',
  $q$Oeiras: almoço de Natal para mais de 3.300 seniores$q$,
  $q$A iniciativa decorre entre 14 e 16 de dezembro, na Cidade do Futebol, com animação de José Carlos Malato e baile. Mais de 2.700 cabazes de Natal.$q$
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
