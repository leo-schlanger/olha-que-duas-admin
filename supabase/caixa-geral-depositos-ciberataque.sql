-- Notícias Olha que Duas, 21 dez 2026. Ciberataque à Caixa Geral de Depósitos.
-- Texto da Alexandra Serra, na ordem em que o enviou. Sem reescrita (diff de palavras: nenhum).
-- Título dela no H1. «Por Alexandra Serra» fica na coluna author, não no corpo.
-- Capa: o grafismo que o Leo enviou (Downloads/not.jpg, 1344×756), sem passar pelo gerador:
-- já traz o tratamento de notícia. OG 1200×630 com a imagem inteira (barras laterais) para
-- a partilha não cortar o logo nem o rodapé.
-- Facto conferido em dois meios (Público e RTP, 21/12/2026) antes de publicar.

INSERT INTO vinagre_posts (
  slug, title, excerpt, content, cover_url, og_image_url, is_published, published_at,
  program_id, author, seo_title, seo_description
)
VALUES (
  'caixa-geral-depositos-ciberataque',
  'Caixa Geral de Depósitos alvo de ciberataque: canais digitais suspensos por precaução',
  'A Caixa Geral de Depósitos confirmou um ciberataque detetado no domingo e suspendeu, por precaução, o acesso ao site, à aplicação Caixadirecta e ao homebanking.',
  $cgd$<p>A Caixa Geral de Depósitos confirmou na manhã desta segunda-feira, 21 de dezembro, que foi alvo de um ciberataque detetado no domingo através dos seus sistemas de segurança internos, na sequência de um fim de semana marcado por falhas e instabilidade nos seus canais digitais. Em comunicado, o maior banco a operar em Portugal assegurou que os planos de contingência e de segurança foram ativados de imediato e que as autoridades competentes foram devidamente informadas, decorrendo a investigação com o apoio de especialistas internos e externos e sob acompanhamento do Banco de Portugal.</p>
<p>Apesar da dimensão do incidente, a instituição procurou tranquilizar os cerca de 2,5 milhões de clientes, garantindo que, até ao momento, não foram identificados quaisquer indícios de comprometimento das contas ou dos dados pessoais. Ainda assim, como medida preventiva, o banco decidiu suspender temporariamente o acesso ao seu site, à aplicação móvel Caixadirecta, ao serviço de homebanking e a alguns sistemas internos, não tendo sido avançado um prazo para a reposição total, que apenas acontecerá quando estiverem reunidas todas as condições de segurança.</p>
<p>A Caixa esclarece, contudo, que as operações físicas decorrem sem perturbações, mantendo-se os cartões de débito e de crédito totalmente funcionais para pagamentos, bem como a possibilidade de realizar levantamentos e transferências nas caixas Multibanco e nas máquinas de atendimento automático do banco.</p>
<p>Por fim, a instituição deixou um alerta importante para eventuais tentativas de fraude associadas a este episódio, recordando que nunca solicita códigos de acesso, palavras-passe ou dados de cartões por SMS, correio eletrónico ou telefone, pelo que os clientes devem redobrar a atenção perante qualquer contacto suspeito que invoque este ciberataque.</p>$cgd$,
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-caixa-geral-depositos-ciberataque-capa.jpg',
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-caixa-geral-depositos-ciberataque-og.jpg',
  true,
  '2026-12-21 22:05:00+00',
  (SELECT id FROM exclusive_programs WHERE slug = 'noticias-olha-que-duas'),
  'Alexandra Serra',
  'Caixa Geral de Depósitos alvo de ciberataque',
  'A Caixa Geral de Depósitos confirmou um ciberataque detetado no domingo e suspendeu, por precaução, o site, a Caixadirecta e o homebanking.'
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
