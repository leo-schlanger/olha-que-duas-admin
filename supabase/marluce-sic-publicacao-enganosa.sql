-- Notícias Olha que Duas, 3 dez 2026.
-- Texto colado pelo Leo, na ordem dele. Só aspas do site («»). Sem hashtags.
-- A capa que veio em Downloads tinha o título queimado em cima da boca.
-- Capa e og: retrato da Marluce (scripts/capas/assets/marluce-revoredo.jpg), estilo Notícias.
-- O lead fica no excerpt. Sem assinatura: o site mostra o autor do programa.

INSERT INTO vinagre_posts (
  slug, title, excerpt, content, cover_url, og_image_url, is_published, published_at,
  program_id, author, seo_title, seo_description
)
VALUES (
  'marluce-sic-publicacao-enganosa',
  '«Jornalismo criminoso»: Ex-companheira de Carlos Cruz arrasa a SIC por publicação enganosa e reabre ferida com 25 anos',
  'Marluce Revorêdo Silva acusa SIC de sensacionalismo após publicação sobre Carlos Cruz',
  $mc$<p>Antiga companheira do apresentador critica título considerado ambíguo nas redes sociais e reaviva mágoas antigas sobre o tratamento mediático dado ao antigo rosto da televisão portuguesa.</p>
<p>Uma publicação partilhada pela página oficial da SIC na rede social Facebook desencadeou uma forte reação de Marluce Revorêdo Silva, antiga companheira e mãe da filha mais nova de Carlos Cruz. Em causa está o grafismo utilizado pela estação televisiva para noticiar uma homenagem prestada pelo antigo apresentador, cuja construção visual e textual foi acusada de induzir os leitores em erro.</p>
<p>Na imagem divulgada pela estação, surgia uma fotografia de Carlos Cruz acompanhada pela frase: «Em sentida partilha, Carlos Cruz lamenta morte: “Morreu um grande senhor”». Para Marluce Revorêdo Silva, a disposição das palavras «Carlos Cruz», «morte» e «Morreu» junto ao retrato do comunicador sugere, numa primeira leitura rápida, o falecimento do próprio apresentador.</p>
<p>Através de uma mensagem publicada na mesma plataforma, Revorêdo Silva questionou o rigor e a ética do canal, classificando a abordagem como «jornalismo criminoso». Na sua perspetiva, a escolha editorial privilegiou a captação de cliques em detrimento da clareza informativa, apontando ainda o que considera ser uma contradição por parte da imprensa: «Tiraram tudo e continuam a vender às custas dele?», escreveu, referindo-se ao afastamento profissional de Carlos Cruz da televisão.</p>
<p>A crítica ao episódio recente acabou por extravasar a questão do grafismo digital, dando lugar a um desabafo sobre o impacto duradouro do processo Casa Pia na vida do apresentador e da sua família. Recorrendo à ironia para criticar a justiça e a cobertura mediática das últimas duas décadas e meia, Marluce Revorêdo Silva afirmou que, «se morrer desse direito a prisão, lá ia o homem preso outra vez, com ou sem provas».</p>
<p>Na mesma intervenção, dirigiu-se também aos comentadores, jornalistas e figuras públicas que acompanharam o caso há 25 anos, acusando-os de terem participado na destruição da reputação e da carreira de Carlos Cruz sem que tenha havido, na sua ótica, posterior assunção de responsabilidades.</p>$mc$,
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-marluce-sic-publicacao-enganosa-capa.jpg',
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-marluce-sic-publicacao-enganosa-og.jpg',
  true,
  '2026-12-03 19:50:00+00',
  (SELECT id FROM exclusive_programs WHERE slug = 'noticias-olha-que-duas'),
  '',
  'Ex-companheira de Carlos Cruz arrasa a SIC',
  'Marluce Revorêdo Silva acusa SIC de sensacionalismo após publicação sobre Carlos Cruz'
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
