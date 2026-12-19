-- Receitas Olha que Duas, com Alexandra Serra (programa só escrito, sem rádio; 19/12/2026).
-- Quatro receitas já publicadas em reel no Instagram @olhaqueduas2025; published_at = hora do reel.
-- Texto da Alexandra como está (só ortografia e gralhas; emojis e hashtags fora), formatado para
-- o site: ingredientes em lista, passos numerados, o segredo/truque em destaque, tempo e doses.
-- Castanhas: o reel não tem legenda com a receita; o texto vem dos cartões do vídeo, passado a
-- frases, sem quantidades nem tempos além dos cartões.
-- Vídeo: video_url só aceita YouTube ou MP4 (src/lib/articleVideo.ts no site); um URL do
-- Instagram ali viraria um <video> partido. O reel liga-se por link no fim do corpo.
-- Imagens do designer no media-library: capa 3:4 do programa (programa-capa-receitas-olha-que-duas),
-- retrato da Alexandra (o dos outros programas dela), capa/og e 3 fotos de passos por receita
-- (exclusivo-<slug>-passo-1..3.jpg, fotogramas do reel), depois da lista com legenda.
-- Fontes das capas: capa-fonte-<slug>.jpg (scripts/capas/pecas/<slug>.json).
-- Ordem na lista: 11.º (depois do Cantinho da Pequenada). Idempotente (ON CONFLICT).
-- Correr depois de exclusive-programs.sql. Não mexe em events/schedule.

BEGIN;

INSERT INTO exclusive_programs (
  id, slug, title, author, tagline, description, long_description,
  portrait_url, portrait_focus, cover_url, sort_order, is_published
)
VALUES (
  'a7c4e2f9-3b18-4d6a-8e51-2f9b0c7d4e63',
  'receitas-olha-que-duas',
  'Receitas Olha que Duas',
  'Alexandra Serra',
  'Na cozinha do Olha que Duas, com Alexandra Serra',
  $d$Receitas simples de Alexandra Serra, passo a passo: ingredientes, tempo, doses e o segredo de cada prato. Também em vídeo no Instagram do Olha que Duas.$d$,
  $d$Receitas Olha que Duas é o programa de cozinha de Alexandra Serra. Cada receita traz a lista de ingredientes, a preparação passo a passo, o tempo e as doses e, no fim, o segredo que faz a diferença.

Há doces para acompanhar o café e o lanche e pratos de sempre da cozinha portuguesa. Cada receita tem também o vídeo no Instagram do Olha que Duas, @olhaqueduas2025.$d$,
  'https://www.olhaqueduas.com/exclusivo/alexandra-serra.jpg',
  'center',
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/programa-capa-receitas-olha-que-duas.jpg',
  11,
  true
)
ON CONFLICT (slug) DO UPDATE SET
  title = EXCLUDED.title,
  author = EXCLUDED.author,
  tagline = EXCLUDED.tagline,
  description = EXCLUDED.description,
  long_description = EXCLUDED.long_description,
  portrait_url = EXCLUDED.portrait_url,
  portrait_focus = EXCLUDED.portrait_focus,
  cover_url = EXCLUDED.cover_url,
  sort_order = EXCLUDED.sort_order,
  is_published = EXCLUDED.is_published;

INSERT INTO vinagre_posts (
  slug, title, excerpt, content, cover_url, og_image_url, is_published, published_at,
  program_id, author, seo_title, seo_description
)
VALUES
(
  'folhados-de-pera-com-chocolate',
  'Folhados de pera com chocolate',
  $q$Crocantes por fora, com pera macia e chocolate derretido no interior.$q$,
  $rc$<p>Crocantes por fora, com pera macia e chocolate derretido no interior.</p>
<p><strong>Tempo:</strong> 30 minutos · <strong>Rende:</strong> 6 unidades</p>
<h2>Ingredientes</h2>
<ul>
<li>1 placa de massa folhada retangular, refrigerada</li>
<li>2 peras maduras, mas firmes</li>
<li>60 g de chocolate negro ou de leite</li>
<li>1 colher de sopa de açúcar amarelo</li>
<li>½ colher de chá de canela</li>
<li>1 ovo batido, para pincelar</li>
<li>Açúcar em pó q.b., opcional</li>
</ul>
<h2>Preparação</h2>
<ol>
<li>Aquece o forno a 200 °C, com calor por cima e por baixo. Forra um tabuleiro com papel vegetal.</li>
<li>Descasca as peras, retira os caroços e corta-as em cubos pequenos. Seca ligeiramente com papel de cozinha e mistura com o açúcar e a canela.</li>
<li>Corta a massa folhada em 6 retângulos. Distribui a pera e o chocolate picado por uma metade de cada retângulo, deixando as margens livres.</li>
<li>Dobra a massa sobre o recheio e pressiona as bordas com um garfo. Faz dois pequenos cortes no topo.</li>
<li>Pincela com o ovo e leva ao forno durante 18–22 minutos, até os folhados estarem bem dourados.</li>
<li>Deixa repousar durante 5 minutos e, se quiseres, polvilha com açúcar em pó.</li>
</ol>
<img src="https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-folhados-de-pera-com-chocolate-passo-1.jpg" alt="Pera em cubos pequenos, envolvida no açúcar amarelo e na canela">
<p><em>Passo 2: a pera em cubos, envolvida no açúcar e na canela.</em></p>
<img src="https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-folhados-de-pera-com-chocolate-passo-2.jpg" alt="Pera e chocolate picado distribuídos sobre metade de cada retângulo de massa folhada">
<p><em>Passo 3: a pera e o chocolate numa metade de cada retângulo, com as margens livres.</em></p>
<img src="https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-folhados-de-pera-com-chocolate-passo-3.jpg" alt="Seis folhados fechados, com as bordas marcadas a garfo, dois cortes no topo e pincelados com ovo">
<p><em>Passos 4 e 5: as bordas pressionadas com um garfo, dois cortes no topo e ovo batido por cima, prontos para o forno.</em></p>
<blockquote><p>Truque: mantém a massa fria até montar e evita rechear demasiado, para os folhados crescerem bem e fecharem sem fugas.</p></blockquote>
<p>Vê a receita em vídeo no <a href="https://www.instagram.com/reel/DevfYYNM-9d/">Instagram do Olha que Duas</a>.</p>$rc$,
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-folhados-de-pera-com-chocolate-capa.jpg',
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-folhados-de-pera-com-chocolate-og.jpg',
  true,
  '2026-10-21 04:57:58+01',
  (SELECT id FROM exclusive_programs WHERE slug = 'receitas-olha-que-duas'),
  'Alexandra Serra',
  $q$Folhados de pera com chocolate: receita fácil$q$,
  $q$Folhados de pera com chocolate em 30 minutos: massa folhada crocante, pera macia e chocolate derretido. Ingredientes, passos e o truque da Alexandra.$q$
),
(
  'bifanas-de-cebolada-com-mostarda',
  'Bifanas de cebolada com mostarda',
  $q$Bifanas tenras, cebola macia e um molho que pede pão para aproveitar até à última gota!$q$,
  $rc$<p>Bifanas tenras, cebola macia e um molho que pede pão para aproveitar até à última gota!</p>
<p><strong>Tempo:</strong> 30 minutos · <strong>Doses:</strong> 4 pessoas</p>
<h2>Ingredientes</h2>
<ul>
<li>600 g de bifanas de porco fininhas</li>
<li>2 cebolas grandes cortadas em meias-luas</li>
<li>3 dentes de alho picados</li>
<li>150 ml de vinho branco</li>
<li>1 colher de sopa de mostarda Dijon</li>
<li>2 colheres de sopa de azeite</li>
<li>1 colher de sopa de manteiga</li>
<li>1 folha de louro</li>
<li>1 colher de chá de pimentão-doce</li>
<li>Sal e pimenta-preta q.b.</li>
<li>Salsa picada para terminar</li>
</ul>
<h2>Preparação</h2>
<ol>
<li>Tempera as bifanas com sal, pimenta e pimentão-doce.</li>
<li>Aquece o azeite numa frigideira larga. Doura as bifanas em lume médio-alto, por pequenas porções, durante cerca de 1 minuto de cada lado. Retira e reserva.</li>
<li>Baixa para lume médio. Junta a manteiga, as cebolas e o louro à mesma frigideira. Cozinha durante 8–10 minutos, mexendo, até a cebola ficar macia e começar a dourar.</li>
<li>Acrescenta o alho e cozinha mais 30 segundos.</li>
<li>Rega com o vinho branco e raspa o fundo da frigideira para soltar os sucos. Deixa reduzir durante 2–3 minutos.</li>
<li>Mistura a mostarda no molho. Volta a colocar as bifanas e os sucos que libertaram na frigideira. Envolve e cozinha em lume brando durante mais 2–3 minutos, até a carne estar cozinhada e tenra. Se necessário, junta um pouco de água.</li>
<li>Termina com salsa picada e serve com batatas fritas, arroz branco ou dentro de uma carcaça.</li>
</ol>
<img src="https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-bifanas-de-cebolada-com-mostarda-passo-1.jpg" alt="Bifanas de porco a dourar numa frigideira larga">
<p><em>Passo 2: as bifanas a dourar, por pequenas porções.</em></p>
<img src="https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-bifanas-de-cebolada-com-mostarda-passo-2.jpg" alt="Cebola em meias-luas com uma folha de louro a cozinhar na frigideira, mexida com uma colher de pau">
<p><em>Passo 3: a cebola e o louro a cozinhar até a cebola ficar macia.</em></p>
<img src="https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-bifanas-de-cebolada-com-mostarda-passo-3.jpg" alt="Bifanas de volta à frigideira, envolvidas na cebolada com mostarda">
<p><em>Passo 6: as bifanas de volta à frigideira, envolvidas no molho.</em></p>
<blockquote><p>O segredo: usa bifanas bem fininhas e evita cozinhá-las demasiado, para não ficarem secas.</p></blockquote>
<p>Guarda esta receita para o próximo almoço!</p>
<p>Vê a receita em vídeo no <a href="https://www.instagram.com/reel/De4zqMCur8b/">Instagram do Olha que Duas</a>.</p>$rc$,
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-bifanas-de-cebolada-com-mostarda-capa.jpg',
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-bifanas-de-cebolada-com-mostarda-og.jpg',
  true,
  '2026-10-24 19:46:30+01',
  (SELECT id FROM exclusive_programs WHERE slug = 'receitas-olha-que-duas'),
  'Alexandra Serra',
  $q$Bifanas de cebolada com mostarda em 30 minutos$q$,
  $q$Bifanas de cebolada com mostarda para 4 pessoas, em 30 minutos: carne tenra, cebola macia e molho de vinho branco. A receita de Alexandra Serra.$q$
),
(
  'castanhas-assadas',
  'Castanhas assadas',
  $q$A película fica agarrada? O segredo vem depois do forno: castanhas assadas no forno e o truque do pano para as descascar.$q$,
  $rc$<p>A película fica agarrada? O segredo vem depois do forno!</p>
<p><strong>Tempo:</strong> 10 minutos de demolha + 25–35 minutos de forno + 5–10 minutos no pano</p>
<h2>Ingredientes</h2>
<ul>
<li>1 kg de castanhas frescas</li>
<li>1 colher de sopa de sal grosso</li>
<li>Água bem quente, para a demolha</li>
<li>Um pano, para embrulhar as castanhas</li>
</ul>
<h2>Preparação</h2>
<ol>
<li><strong>Lava, escolhe e corta.</strong> Rejeita as castanhas moles, com bolor ou com buracos. Assenta a parte plana na tábua e faz um corte comprido na curva. Atravessa a casca e a película, sem ferir o miolo.</li>
<li><strong>Demolha em água quente.</strong> Cobre as castanhas com água bem quente durante 10 minutos e escorre-as, sem secar. Depois, espalha-as numa só camada no tabuleiro, com os cortes para cima, e junta 1 colher de sopa de sal grosso.</li>
<li><strong>Assa até ficarem tenras.</strong> Leva ao forno pré-aquecido a 200 °C, sem ventilação, durante 25–35 minutos. Abana o tabuleiro a meio e testa uma castanha: estão prontas com as cascas abertas e o miolo tenro.</li>
<li><strong>Embrulha num pano.</strong> Transfere as castanhas para um pano assim que saem do forno e deixa-as embrulhadas durante 5–10 minutos.</li>
<li><strong>Descasca ainda quentes.</strong> Retira poucas de cada vez, espera até serem confortáveis de manusear e mantém as restantes embrulhadas.</li>
</ol>
<img src="https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-castanhas-assadas-passo-1.jpg" alt="Mão a fazer um corte comprido na curva de uma castanha, assente na tábua">
<p><em>Passo 1: o corte comprido na curva, com a parte plana assente na tábua.</em></p>
<img src="https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-castanhas-assadas-passo-2.jpg" alt="Castanhas assadas e abertas num tabuleiro, com sal grosso">
<p><em>Passo 3: as castanhas assadas, com as cascas abertas.</em></p>
<img src="https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-castanhas-assadas-passo-3.jpg" alt="Castanhas acabadas de assar a ser embrulhadas num pano de cozinha">
<p><em>Passo 4: as castanhas embrulhadas num pano assim que saem do forno.</em></p>
<blockquote><p>O segredo é o vapor: embrulhadas no pano, o vapor ajuda a soltar a casca e a película. A facilidade varia com a castanha.</p></blockquote>
<p>Guarda esta receita!</p>
<p>Vê a receita em vídeo no <a href="https://www.instagram.com/reel/Dfq5RzDupD0/">Instagram do Olha que Duas</a>.</p>$rc$,
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-castanhas-assadas-capa.jpg',
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-castanhas-assadas-og.jpg',
  true,
  '2026-11-13 05:37:16+00',
  (SELECT id FROM exclusive_programs WHERE slug = 'receitas-olha-que-duas'),
  'Alexandra Serra',
  $q$Castanhas assadas no forno: o segredo para descascar$q$,
  $q$Castanhas assadas no forno e fáceis de descascar: corte, demolha em água quente, 200 °C e o segredo do pano. A receita de Alexandra Serra.$q$
),
(
  'queijadas-de-leite',
  'Queijadas de leite',
  $q$Douradinhas por fora e húmidas por dentro, com um toque de limão. Uma receita simples para acompanhar o café!$q$,
  $rc$<p>Douradinhas por fora e húmidas por dentro, com um toque de limão. Uma receita simples para acompanhar o café!</p>
<p><strong>Tempo:</strong> 15 min de preparação + 30–40 min de forno + arrefecimento · <strong>Rende:</strong> cerca de 16 unidades</p>
<h2>Ingredientes</h2>
<ul>
<li>500 ml de leite gordo</li>
<li>3 ovos L</li>
<li>250 g de açúcar</li>
<li>100 g de farinha de trigo sem fermento</li>
<li>50 g de manteiga derretida e amornada</li>
<li>Raspa fina de 1 limão, só a parte amarela</li>
<li>Manteiga e farinha para as formas</li>
<li>Canela em pó, opcional, para servir</li>
</ul>
<h2>Preparação</h2>
<ol>
<li><strong>Prepara as formas.</strong> Aquece o forno a 180 °C, em modo estático. Unta cerca de 16 formas metálicas pequenas, de aproximadamente 80 ml, e polvilha-as com farinha. Sacode o excesso.</li>
<li><strong>Liga os ingredientes.</strong> Mistura os ovos com o açúcar usando uma vara de arames, apenas até ficar uniforme. Evita bater em excesso e criar muita espuma.</li>
<li>Junta a manteiga amornada e a raspa de limão. Incorpora a farinha peneirada, mexendo até desaparecerem os grumos.</li>
<li>Adiciona o leite à temperatura ambiente, aos poucos, mexendo sempre. A massa fica bastante líquida: é mesmo assim.</li>
<li><strong>Enche e leva ao forno.</strong> Distribui pelas formas até cerca de três quartos da altura. Mexe a massa ocasionalmente enquanto a distribuis, para manter a farinha bem incorporada.</li>
<li>Coze na zona central do forno durante cerca de 30–40 minutos. Estão prontas quando as bordas ficam douradas e o centro está preso, embora ainda ligeiramente trémulo. Se continuar líquido, prolonga a cozedura alguns minutos.</li>
<li>Deixa repousar nas formas durante 10–15 minutos. Passa cuidadosamente uma faca fina junto às bordas, desenforma e deixa arrefecer sobre uma grelha.</li>
<li>Serve simples ou com uma pitada de canela.</li>
</ol>
<img src="https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-queijadas-de-leite-passo-1.jpg" alt="Ovos e açúcar a ligar numa taça com uma vara de arames, ao lado da raspa de limão">
<p><em>Passos 2 e 3: os ovos com o açúcar, à vara de arames, e a raspa de limão à espera.</em></p>
<img src="https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-queijadas-de-leite-passo-2.jpg" alt="Massa líquida das queijadas a ser distribuída com uma concha por formas metálicas">
<p><em>Passo 5: a massa distribuída pelas formas metálicas, até três quartos da altura.</em></p>
<img src="https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-queijadas-de-leite-passo-3.jpg" alt="Queijadas de leite douradas, desenformadas a arrefecer sobre uma grelha">
<p><em>Passo 7: desenformadas e a arrefecer sobre uma grelha.</em></p>
<blockquote><p>O segredo: usa formas metálicas bem untadas e deixa as queijadas firmarem antes de desenformar. É normal abaterem ligeiramente ao arrefecer.</p></blockquote>
<p>Guarda esta receita para o próximo lanche!</p>
<p>Vê a receita em vídeo no <a href="https://www.instagram.com/reel/DgUCoAkIZjR/">Instagram do Olha que Duas</a>.</p>$rc$,
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-queijadas-de-leite-capa.jpg',
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-queijadas-de-leite-og.jpg',
  true,
  '2026-11-29 05:11:02+00',
  (SELECT id FROM exclusive_programs WHERE slug = 'receitas-olha-que-duas'),
  'Alexandra Serra',
  $q$Queijadas de leite caseiras: receita simples$q$,
  $q$Queijadas de leite douradas por fora e húmidas por dentro, com raspa de limão: cerca de 16 unidades. Ingredientes, passos e o segredo de Alexandra Serra.$q$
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

COMMIT;
