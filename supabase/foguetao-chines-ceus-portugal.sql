-- Notícias Olha que Duas, 11 dez 2026. Texto final em rascunhos/foguetao-chines-ceus-portugal/final.md; capa enviada pelo Leo.

INSERT INTO vinagre_posts (
  slug, title, excerpt, content, cover_url, og_image_url, is_published, published_at,
  program_id, author, seo_title, seo_description
)
VALUES (
  'foguetao-chines-ceus-portugal',
  $q$Restos de foguetão chinês iluminam os céus de Portugal sem causar danos$q$,
  $q$Fenómeno luminoso avistado de norte a sul do país na noite de quinta-feira corresponde à reentrada na atmosfera de um estágio do foguetão Longa Marcha 2F, confirma a Força Aérea Portuguesa.$q$,
  $mc$<p>LISBOA — Um rasto luminoso composto por vários fragmentos em desintegração surpreendeu os portugueses na noite desta quinta-feira, 10 de dezembro, iluminando os céus de norte a sul de Portugal continental e chegando mesmo a ser avistado na Galiza. O espetáculo, que rapidamente inundou as redes sociais com fotografias e vídeos captados em localidades como Braga, Barcelos, Cinfães, Leiria, Sertã, Cartaxo e Loures, foi provocado pela reentrada na atmosfera de destroços de um foguetão chinês.</p>
<p>Em comunicado, a Força Aérea Portuguesa esclareceu que o fenómeno «estará associado à reentrada de um objeto espacial, nomeadamente de um estágio de foguetão». Segundo o Centro de Operações Espaciais, o objeto observado corresponde, com «elevada probabilidade», ao estágio CZ-2F R/B (NORAD 101513) do foguetão chinês Longa Marcha 2F (Chang Zheng 2F), lançado no passado dia 25 de novembro no âmbito da missão espacial Shenzhou 24.</p>
<p>As autoridades militares sublinharam que a reentrada ocorreu dentro da janela temporal inicialmente prevista. «Atendendo às características estruturais deste estágio de foguetão, é expectável que a maior parte dos seus componentes tenha sido destruída durante a reentrada atmosférica devido às elevadas cargas térmicas e mecânicas. Assim, não era antecipado qualquer risco significativo de impacto à superfície», garantiu a Força Aérea.</p>
<p>Apesar da apreensão inicial de alguns cidadãos e de outros terem confundido o fenómeno com a chuva de meteoros Geminídeas, cujo pico ocorre nos próximos dias, o episódio decorreu sem sobressaltos. A Autoridade Nacional de Emergência e Proteção Civil (ANEPC) confirmou ter recebido diversos relatos de objetos em desintegração, mas assegurou não existir qualquer registo de ocorrências, danos materiais ou feridos associados à queda dos detritos.</p>
<p>De acordo com Nuno Peixinho, investigador principal e subdiretor do Observatório Geofísico e Astronómico, a travessia mais lenta no céu e a menor velocidade dos fragmentos permitem distinguir claramente a reentrada de lixo espacial da passagem de meteoros naturais. Os estágios de foguetão são secções com motores e tanques de combustível próprios que são descartadas após o lançamento, permanecendo em órbita terrestre baixa até acabarem por se desintegrar no regresso à atmosfera.</p>$mc$,
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-foguetao-chines-ceus-portugal-capa.jpg',
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-foguetao-chines-ceus-portugal-og.jpg',
  true,
  '2026-12-11 14:46:00+00',
  (SELECT id FROM exclusive_programs WHERE slug = 'noticias-olha-que-duas'),
  '',
  $q$Restos de foguetão chinês iluminam os céus de Portugal$q$,
  $q$Rasto luminoso visto de norte a sul na noite de 10 de dezembro foi a reentrada de um estágio do foguetão chinês Longa Marcha 2F, confirma a Força Aérea.$q$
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
