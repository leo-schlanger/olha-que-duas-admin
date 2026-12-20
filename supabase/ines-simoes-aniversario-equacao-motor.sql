-- Notícias Olha que Duas, 20 dez 2026. Inês Simões no aniversário da Equação Motor.
-- Texto do cliente (autoria Alexandra Serra), sem reescrita; só gralhas corrigidas face ao original:
-- «celebração dobrar» → «celebração a dobrar» (como na arte), «Porto  uma» → «Porto — uma», aspas "" → «».
-- Cartaz do cliente inteiro no fim do corpo; capa 1600×1000 e og 1200×630 feitas a partir dele.
-- Imagens em media-library: exclusivo-ines-simoes-aniversario-equacao-motor-{cartaz,capa,og}.jpg.

INSERT INTO vinagre_posts (
  slug, title, excerpt, content, cover_url, og_image_url, is_published, published_at,
  program_id, author, seo_title, seo_description
)
VALUES (
  'ines-simoes-aniversario-equacao-motor',
  $q$Inês Simões brilha em noite de celebração a dobrar no aniversário da Equação Motor$q$,
  $q$A comunicadora marcou presença na festa que assinalou o aniversário da empresa portuense e da empresária Cátia Serrano, reforçando uma ligação que vai além da relação de cliente e recomendação da marca.$q$,
  $mc$<p>A comunicadora marcou presença na festa que assinalou o aniversário da empresa portuense e da empresária Cátia Serrano, reforçando uma ligação que vai além da relação de cliente e recomendação da marca.</p>
<p>Inês Simões viveu uma noite especial de festa e cumplicidade ao marcar presença nas comemorações do aniversário da Equação Motor, um evento que serviu igualmente para celebrar o aniversário da empresária Cátia Serrano.</p>
<p>A presença da comunicadora nesta celebração reflete a forte ligação que mantém com o grupo automóvel sediado no Porto — uma referência no setor com mais de 20 anos de atividade, distinguida com Prémios 5 Estrelas e focada na venda de viaturas usadas e seminovas, oficina própria e serviços de aluguer. Para além da amizade próxima com Cátia Serrano, Inês Simões é também cliente satisfeita da Equação Motor, tendo já recomendado publicamente o stand pelo profissionalismo, simpatia, rapidez e transparência no acompanhamento, destacando a entrega irrepreensível da sua viatura.</p>
<p>Para a ocasião, marcada por um ambiente elegante e festivo de jantar de gala, Inês Simões elegeu um deslumbrante vestido comprido de lantejoulas em tom escuro, posando sorridente ao lado da anfitriã.</p>
<p>Através da sua conta oficial de Instagram, a comunicadora partilhou o registo do momento e descreveu o encontro como «uma celebração a dobrar, mas, acima de tudo, uma celebração de pessoas, conquistas e sonhos». Na mesma publicação, fez questão de sublinhar o carinho e o respeito que nutre pela amiga: «Foi um privilégio estar presente no aniversário da Equação Motor e da minha querida amiga Cátia Serrano, uma mulher por quem tenho uma profunda admiração, não só pela empresária que é, mas, sobretudo, pelo ser humano que conheço».</p>
<p>Numa mensagem de forte elogio ao empreendedorismo feminino, Inês Simões destacou ainda a determinação da aniversariante: «Admiro mulheres que sonham, arriscam, trabalham e conquistam, sem nunca perderem a sua essência. Que a vida te continue a devolver tudo aquilo que tão generosamente entregas aos outros».</p>
<p>Entre palavras de orgulho pelas conquistas da empresária, a comunicadora encerrou a dedicatória num tom cúmplice e bem-disposto, prometendo repetir a dose em grande estilo: «Para a próxima vamos de jacto».</p>
<p><img src="https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-ines-simoes-aniversario-equacao-motor-cartaz.jpg" alt="Cartaz do Olha que Duas: Inês Simões no aniversário da Equação Motor e de Cátia Serrano"></p>$mc$,
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-ines-simoes-aniversario-equacao-motor-capa.jpg',
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-ines-simoes-aniversario-equacao-motor-og.jpg',
  true,
  '2026-12-20 05:53:54+00',
  (SELECT id FROM exclusive_programs WHERE slug = 'noticias-olha-que-duas'),
  'Alexandra Serra',
  $q$Inês Simões no aniversário da Equação Motor$q$,
  $q$Inês Simões marcou presença no aniversário da Equação Motor e da empresária Cátia Serrano, numa noite de gala, festa e cumplicidade.$q$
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
