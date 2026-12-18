-- Notícias Olha que Duas, 18 dez 2026. Homenagem a Judite Sousa (1960–2026).
-- Texto do cliente, sem reescrita (só «Olha Que Duas» → «Olha que Duas», a grafia da marca).
-- Morte confirmada por dois meios independentes (Observador e ECO), 17/12/2026.
-- Cartaz do cliente (Downloads/homenagem.jpg, 1418×1600) inteiro no fim do corpo; capa 1600×1000
-- e og 1200×630 são o mesmo cartaz em letterbox sobre a cor da borda (#111518), sem logo do gerador.
-- Sem assinatura: o site mostra o autor do programa, «Olha que Duas».

INSERT INTO vinagre_posts (
  slug, title, excerpt, content, cover_url, og_image_url, is_published, published_at,
  program_id, author, seo_title, seo_description
)
VALUES (
  'homenagem-judite-sousa',
  $q$O jornalismo português está de luto. Partiu Judite Sousa$q$,
  $q$É com profunda tristeza que partilhamos a notícia do falecimento de Judite Sousa, aos 66 anos. Uma das maiores referências do jornalismo em Portugal.$q$,
  $mc$<p>É com profunda tristeza que partilhamos a notícia do falecimento de Judite Sousa, aos 66 anos. Uma das maiores referências do jornalismo em Portugal, a jornalista e escritora deixa um legado imenso e uma marca inesquecível na televisão portuguesa.</p>
<p>Nascida em 1960, dedicou toda a sua vida profissional à informação, construindo uma carreira brilhante que incluiu cargos de direção tanto na RTP como na TVI — estação para onde se mudou em 2011 e onde se afirmou como um dos rostos mais emblemáticos do país. Ficou também para sempre ligada à história da CNN Portugal, tendo sido a responsável pela abertura oficial das emissões do canal, no dia 22 de novembro.</p>
<p>Pelo seu rigor, pela sua postura inconfundível e pela forma como entrou diariamente na casa de milhões de portugueses, Judite Sousa será sempre recordada como um símbolo de excelência e dedicação à profissão.</p>
<p>No Olha que Duas, endereçamos as mais sentidas condolências à sua família, aos amigos e a todos os colegas que hoje sentem a sua partida.</p>
<p>Até sempre, Judite. 🖤</p>
<p><img src="https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-homenagem-judite-sousa-cartaz.jpg" alt="Cartaz de homenagem do Olha que Duas a Judite Sousa, 1960–2026, jornalista e escritora"></p>$mc$,
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-homenagem-judite-sousa-capa.jpg',
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-homenagem-judite-sousa-og.jpg',
  true,
  '2026-12-18 08:30:00+00',
  (SELECT id FROM exclusive_programs WHERE slug = 'noticias-olha-que-duas'),
  '',
  $q$Judite Sousa (1960–2026): homenagem do Olha que Duas$q$,
  $q$Partiu Judite Sousa, aos 66 anos. Jornalista e escritora, uma das maiores referências do jornalismo em Portugal, na RTP, na TVI e na CNN Portugal.$q$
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
