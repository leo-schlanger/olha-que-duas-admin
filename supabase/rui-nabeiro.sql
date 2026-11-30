-- Curtas Biografias (Alexandra Serra), 30/11/2026: Rui Nabeiro.
-- Corpo: o texto colado, por esta ordem. Só mudou a pontuação das aspas
-- («Comendador») e saíram a linha de comentários, os emojis e as hashtags,
-- que eram da publicação no Instagram. O título completa «De 50 contos a».
-- Fotos: frames CC BY 3.0 da Agência Lusa (YouTube, março de 2023) e o
-- monumento em Campo Maior (Kani, CC0, Commons).
-- Não usar File:Rui Miguel Nabeiro 2025.jpg: é o neto, não o Comendador.
-- Capa e og: scripts/capas/pecas/rui-nabeiro.json
-- O ON CONFLICT não mexe em is_published nem published_at.

BEGIN;

INSERT INTO vinagre_posts (
  slug, title, excerpt, content, cover_url, og_image_url,
  is_published, published_at, program_id, author, seo_title, seo_description
)
VALUES (
  'rui-nabeiro',
  'Rui Nabeiro: de 50 contos a um legado',
  'Há homens que constroem impérios e há homens que constroem legados. Rui Nabeiro fez os dois, sem nunca perder o sotaque do Alentejo nem o hábito de manter a porta do gabinete aberta.',
  $bio$<p>Há homens que constroem impérios e há homens que constroem legados.</p>
<p>Rui Nabeiro fez os dois, sem nunca perder o sotaque do Alentejo nem o hábito de manter a porta do seu gabinete aberta a quem precisasse.</p>
<p><img src="https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-rui-nabeiro-sacas.jpg" alt="Rui Nabeiro sorri, de fato escuro, com a mão pousada numa saca de café"></p>
<p><em>Rui Nabeiro entre sacas de café. Foto: Agência Lusa, <a href="https://creativecommons.org/licenses/by/3.0/">CC BY 3.0</a>, a partir de <a href="https://www.youtube.com/watch?v=Mh0cqaAnD0M">«Morreu empresário Rui Nabeiro»</a>.</em></p>
<p>Nascido em Campo Maior, em 1931, cresceu longe dos luxos e das grandes academias, mas formou-se na exigente escola da vida. Aos 12 anos já ajudava na mercearia da família e foi na dureza da raia, entre as histórias do contrabando de café que nunca escondeu, que aprendeu a negociar, a resistir e a ler pessoas. Em 1961, armado apenas com 50 contos, um pequeno armazém de 50 metros quadrados e duas bolas de torra, fundou a Delta Cafés.</p>
<p><img src="https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-rui-nabeiro-graos.jpg" alt="Rui Nabeiro debruçado sobre um torrador, com grãos de café na palma da mão"></p>
<p><em>Rui Nabeiro observa o café na torra. Foto: Agência Lusa, <a href="https://creativecommons.org/licenses/by/3.0/">CC BY 3.0</a>, a partir de <a href="https://www.youtube.com/watch?v=Mh0cqaAnD0M">«Morreu empresário Rui Nabeiro»</a>.</em></p>
<p>O segredo do seu sucesso nunca esteve apenas na qualidade do grão, mas na palavra dada e na proximidade humana. Num tempo em que o país atravessava a agitação do pós-25 de Abril, viveu um dos momentos mais marcantes da sua história: foram os próprios trabalhadores quem o defendeu e recusou vê-lo afastado da empresa. Era o reflexo de uma gestão humanista praticada décadas antes de o conceito entrar nos manuais de economia.</p>
<p>Mesmo quando transformou a Delta numa multinacional presente em mais de 40 países, revolucionou o mercado com a Delta Q e elevou o enoturismo alentejano com a Adega Mayor, Rui Nabeiro recusou sempre sair de Campo Maior. Contrariou a desertificação do interior, gerou milhares de empregos, foi Presidente da Câmara Municipal e impulsionou as Festas do Povo até ao reconhecimento da UNESCO. Condecorado por Presidentes da República e distinguido como Doutor Honoris Causa, ficou para sempre conhecido, com carinho e respeito transversal, como o «Comendador». Partiu em 2023, quase a completar 92 anos, deixando-nos a maior lição de liderança que Portugal já conheceu: a verdadeira grandeza não se mede apenas pelos números que se alcançam, mas pelas vidas que se transformam pelo caminho.</p>
<p><img src="https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-rui-nabeiro-monumento.jpg" alt="Estátua de Rui Nabeiro em Campo Maior, entre flores de papel, com as datas 1931 e 2023"></p>
<p><em>Monumento ao Comendador Rui Nabeiro, em Campo Maior. Foto: Kani, <a href="https://creativecommons.org/publicdomain/zero/1.0/">CC0</a>, via <a href="https://commons.wikimedia.org/wiki/File:Rui_Nabeiro.jpg">Wikimedia Commons</a>.</em></p>
<p>Qual é a memória ou o ensinamento de Rui Nabeiro que mais o marcou?</p>$bio$,
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-rui-nabeiro-capa.jpg',
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-rui-nabeiro-og.jpg',
  true,
  now() - interval '1 minute',
  (SELECT id FROM exclusive_programs WHERE slug = 'curtas-biografias'),
  'Alexandra Serra',
  'Rui Nabeiro: de 50 contos a um legado',
  'De Campo Maior ao mundo, com 50 contos e a porta do gabinete aberta. A biografia de Rui Nabeiro, o Comendador da Delta, nas Curtas Biografias.'
)
ON CONFLICT (slug) DO UPDATE SET
  title = EXCLUDED.title,
  excerpt = EXCLUDED.excerpt,
  content = EXCLUDED.content,
  cover_url = EXCLUDED.cover_url,
  og_image_url = EXCLUDED.og_image_url,
  program_id = EXCLUDED.program_id,
  author = EXCLUDED.author,
  seo_title = EXCLUDED.seo_title,
  seo_description = EXCLUDED.seo_description;

COMMIT;
