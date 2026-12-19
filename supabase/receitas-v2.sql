-- Receitas Olha que Duas v2 (19/12/2026, pedido do Leo: «só fotos da receita bem bonitas e a receita em si»).
-- 1) Tira das 4 receitas o parágrafo final com o link do reel do Instagram (o resto do corpo fica igual,
--    byte a byte). Continua sem video_url.
-- 2) Publica a 5.ª receita, «Mexidos de Natal com pão, mel e frutos secos» (19/12/2026, 15:00 em Lisboa).
--    Fotos no media-library desde 19/12 (sha256 conferido): exclusivo-mexidos-de-natal-capa.jpg
--    (1600×1000), -og.jpg (1200×630), -passo-1..3.jpg (1440×810) e capa-fonte-mexidos-de-natal.jpg.
--    Fotos dos passos: 1 = o pão a entrar na calda (passo 4), 2 = mexer em lume baixo (passo 5),
--    3 = polvilhar com a canela (passo 7). Secção «Conservação» no fim (texto aprovado a 19/12).
-- O site mostra estas peças com o layout de receita (src/lib/recipeContent.ts no site): faixa de
-- tempo/doses = <p><strong>Tempo:</strong> … · <strong>Rende:</strong> …</p>; grupos de ingredientes
-- = <h3> antes de cada <ul>; passo com título = <li><p><strong>Título</strong></p><p>texto</p></li>.
-- Guarda: aborta se alguma das 4 foi editada no painel depois do seed (md5 diferente do seed e do v2).
-- Idempotente.

BEGIN;

DO $g$
BEGIN
  IF (SELECT count(*) FROM vinagre_posts
      WHERE (slug, md5(content)) IN (
    ('folhados-de-pera-com-chocolate', '3f94ee813feb3f9bd586ca1eeb780578'), ('folhados-de-pera-com-chocolate', '3756e96b3e299a7efc061ce3cf964cf8'),
    ('bifanas-de-cebolada-com-mostarda', '8080a9602af6e2a8c71c6ae698a5b747'), ('bifanas-de-cebolada-com-mostarda', '5a1bb014006b3bc6b126fec5603f1fe4'),
    ('castanhas-assadas', '5df60e42b25a5953fb4356e798d32b61'), ('castanhas-assadas', '7755abfeed1311d7d93c276ee2ec159d'),
    ('queijadas-de-leite', '4d4c9ec516196a19f3dc1667a600b2fa'), ('queijadas-de-leite', 'e27d00ac92c0139e81070d311d167b6f')
      )) <> 4 THEN
    RAISE EXCEPTION 'receitas-v2: alguma receita foi editada no painel depois do seed; comparar antes de correr';
  END IF;
END
$g$;

UPDATE vinagre_posts SET content = $rc$<p>Crocantes por fora, com pera macia e chocolate derretido no interior.</p>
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
<blockquote><p>Truque: mantém a massa fria até montar e evita rechear demasiado, para os folhados crescerem bem e fecharem sem fugas.</p></blockquote>$rc$
WHERE slug = 'folhados-de-pera-com-chocolate';

UPDATE vinagre_posts SET content = $rc$<p>Bifanas tenras, cebola macia e um molho que pede pão para aproveitar até à última gota!</p>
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
<p>Guarda esta receita para o próximo almoço!</p>$rc$
WHERE slug = 'bifanas-de-cebolada-com-mostarda';

UPDATE vinagre_posts SET content = $rc$<p>A película fica agarrada? O segredo vem depois do forno!</p>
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
<p>Guarda esta receita!</p>$rc$
WHERE slug = 'castanhas-assadas';

UPDATE vinagre_posts SET content = $rc$<p>Douradinhas por fora e húmidas por dentro, com um toque de limão. Uma receita simples para acompanhar o café!</p>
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
<p>Guarda esta receita para o próximo lanche!</p>$rc$
WHERE slug = 'queijadas-de-leite';

INSERT INTO vinagre_posts (
  slug, title, excerpt, content, cover_url, og_image_url, is_published, published_at,
  program_id, author, seo_title, seo_description
)
VALUES (
  'mexidos-de-natal',
  $q$Mexidos de Natal com pão, mel e frutos secos$q$,
  $q$Um doce de colher com pão macio, mel, vinho do Porto e canela, enriquecido com nozes, pinhões e passas. Serve-se numa travessa, para partilhar em pequenas colheradas.$q$,
  $rc$<p>Um doce de colher com pão macio, mel, vinho do Porto e canela, enriquecido com nozes, pinhões e passas. Serve-se numa travessa, para partilhar em pequenas colheradas.</p>
<p><strong>Rende:</strong> 8 pequenas porções</p>
<p>Os mexidos de Natal, também conhecidos como formigos em muitas mesas, têm várias versões familiares. Nesta receita, o pão cozinha numa calda aromática até formar uma mistura húmida e espessa, com os frutos a dar contraste.</p>
<p>É uma versão sem gemas e com água como base.</p>
<h2>Ingredientes para mexidos de Natal — 8 pequenas porções</h2>
<h3>Para a base de pão e mel</h3>
<ul>
<li>200 g de pão de trigo do dia anterior, de miolo denso, pesado sem côdea muito dura.</li>
<li>700 ml de água, mais até 150 ml de água quente apenas se necessário para ajustar.</li>
<li>100 g de mel.</li>
<li>60 g de açúcar amarelo.</li>
<li>40 g de manteiga sem sal.</li>
<li>75 ml de vinho do Porto tawny.</li>
<li>1 pau de canela.</li>
<li>2 tiras de casca de limão lavado, sem a parte branca.</li>
<li>1 pitada de sal fino, cerca de 1 g.</li>
</ul>
<h3>Para os frutos e o acabamento</h3>
<ul>
<li>60 g de miolo de noz, verificado para retirar fragmentos de casca.</li>
<li>25 g de pinhões.</li>
<li>50 g de passas sem grainha.</li>
<li>1 colher de chá rasa de canela em pó, cerca de 2 g, para polvilhar.</li>
</ul>
<p>Pesa o pão depois de retirar a côdea muito dura. As quantidades de nozes, pinhões e passas incluem a decoração: não acrescentes outra dose no final. Começa com os 700 ml de água; a água adicional serve apenas para corrigir a absorção do pão.</p>
<h2>Como fazer mexidos de Natal passo a passo</h2>
<ol>
<li><p><strong>Preparar o pão e os frutos</strong></p><p>Retira apenas a côdea muito dura e pesa 200 g de pão. Esfarela ou corta em pedaços pequenos de cerca de 1 cm, sem reduzir a pó. Usa pão seco em bom estado, sem bolor. Verifica as nozes, parte-as grosseiramente e reserva 10 g para o acabamento. Reserva também 5 g dos pinhões e 10 g das passas, retirados das quantidades totais.</p></li>
<li><p><strong>Fazer a calda aromática</strong></p><p>Num tacho de fundo espesso, junta os 700 ml de água, o mel, o açúcar amarelo, a manteiga, o vinho do Porto, o pau de canela, as cascas de limão e o sal. Aquece, mexendo até dissolver o açúcar. Quando começar a ferver, reduz o lume e deixa fervilhar suavemente durante 5 minutos. Não é necessário atingir ponto de açúcar nem deixar caramelizar.</p></li>
<li><p><strong>Juntar os frutos</strong></p><p>Acrescenta à calda os 50 g de nozes, 20 g de pinhões e 40 g de passas destinados ao tacho. Cozinha suavemente cerca de 3 minutos. Os frutos reservados ficam à parte, protegidos, para decorar no final.</p></li>
<li><p><strong>Envolver o pão</strong></p><p>Retira o pau de canela e as duas tiras de casca de limão. Junta o pão em duas ou três adições, mexendo entre cada uma para o embeber por igual. Mantém lume baixo. No início, a mistura parece ter líquido a mais; dá tempo ao pão para absorver antes de decidir se precisas de ajustar.</p></li>
<li><p><strong>Cozinhar e desfazer o pão</strong></p><p>Cozinha durante cerca de 10–15 minutos em lume baixo, mexendo frequentemente e raspando o fundo com uma colher de pau ou espátula resistente ao calor. Esmaga os pedaços maiores contra a parede do tacho, sem triturar os frutos. O pão deve ficar macio e integrado num doce húmido e espesso, com textura rústica, sem pedaços secos.</p></li>
<li><p><strong>Acertar a consistência</strong></p><p>Passa a colher pelo fundo: deve abrir um caminho que se fecha devagar. Se a mistura estiver muito presa ou o pão ainda seco, junta água quente em doses de 25 ml, até ao limite de 150 ml, e cozinha mais um pouco para incorporar. Se estiver demasiado líquida, mantém em lume baixo, mexendo, até engrossar. Retira ainda ligeiramente mais solta do que pretendes servir, porque fica mais firme ao arrefecer.</p></li>
<li><p><strong>Colocar na travessa</strong></p><p>Transfere para uma travessa baixa de cerca de 24 × 18 cm ou para oito pequenas taças. Alisa sem comprimir e distribui os 10 g de nozes, 5 g de pinhões e 10 g de passas reservados. Polvilha com os 2 g de canela, usando um passador pequeno para uma camada leve.</p></li>
<li><p><strong>Deixar assentar e servir</strong></p><p>Deixa assentar cerca de 15 minutos antes de servir morno, para a textura estabilizar. Serve em pequenas porções à colher. Se preferires frio ou fores servir mais tarde, segue os cuidados de arrefecimento e refrigeração indicados abaixo; o descanso para servir não é uma indicação de conservação prolongada à temperatura ambiente.</p></li>
</ol>
<img src="https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-mexidos-de-natal-passo-1.jpg" alt="Pão esfarelado a ser deitado de uma taça para o tacho com a calda, ao lado de uma taça de nozes e de um frasco de mel">
<p><em>Passo 4: o pão a entrar na calda, em duas ou três adições.</em></p>
<img src="https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-mexidos-de-natal-passo-2.jpg" alt="Mexidos a cozinhar num tacho, mexidos com uma colher de pau, com nozes, pinhões e passas à vista">
<p><em>Passo 5: mexer em lume baixo até ficar húmido e espesso.</em></p>
<img src="https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-mexidos-de-natal-passo-3.jpg" alt="Canela em pó a ser polvilhada com um passador pequeno sobre os mexidos, numa travessa de bordo azul">
<p><em>Passo 7: polvilhar com a canela, com um passador pequeno.</em></p>
<blockquote><p>O segredo está em deixar o pão absorver a calda, mexer em lume baixo e retirar do tacho antes de secar demasiado.</p></blockquote>
<h2>Conservação</h2>
<p>Não deixes os mexidos à temperatura ambiente mais de duas horas: passa o que não fores servir para recipientes baixos e pequenos, para arrefecer depressa. Depois de frios, guarda-os bem fechados no frigorífico, entre 0 e 5 °C, e come-os no prazo de dois dias. Servem-se frios ou ligeiramente aquecidos em lume brando; se tiverem secado, junta-lhes um pouco de água quente ou de água com um fio de mel. Também podes congelá-los logo que arrefeçam: descongela-os no frigorífico, de um dia para o outro, e come-os nas 24 horas seguintes.</p>$rc$,
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-mexidos-de-natal-capa.jpg',
  'https://jjifjbdfpvgeseqbjpkg.supabase.co/storage/v1/object/public/media-library/exclusivo-mexidos-de-natal-og.jpg',
  true,
  '2026-12-19 15:00:00+00',
  (SELECT id FROM exclusive_programs WHERE slug = 'receitas-olha-que-duas'),
  'Alexandra Serra',
  $q$Mexidos de Natal com pão, mel e frutos secos$q$,
  $q$Mexidos de Natal, ou formigos, com pão, mel, vinho do Porto, nozes, pinhões e passas: 8 pequenas porções. Passo a passo de Alexandra Serra.$q$
)
ON CONFLICT (slug) DO UPDATE SET
  title = EXCLUDED.title,
  is_published = EXCLUDED.is_published,
  published_at = EXCLUDED.published_at,
  excerpt = EXCLUDED.excerpt,
  content = EXCLUDED.content,
  cover_url = EXCLUDED.cover_url,
  og_image_url = EXCLUDED.og_image_url,
  program_id = EXCLUDED.program_id,
  author = EXCLUDED.author,
  seo_title = EXCLUDED.seo_title,
  seo_description = EXCLUDED.seo_description;

-- Opcional (não pedido; decisão do Leo): a descrição do programa ainda promete o vídeo no Instagram.
-- UPDATE exclusive_programs SET
--   description = $d$Receitas simples de Alexandra Serra, passo a passo: ingredientes, tempo, doses e o segredo de cada prato.$d$,
--   long_description = $d$Receitas Olha que Duas é o programa de cozinha de Alexandra Serra. Cada receita traz a lista de ingredientes, a preparação passo a passo, o tempo e as doses e, no fim, o segredo que faz a diferença.
--
-- Há doces para acompanhar o café e o lanche e pratos de sempre da cozinha portuguesa.$d$
-- WHERE slug = 'receitas-olha-que-duas';

COMMIT;
