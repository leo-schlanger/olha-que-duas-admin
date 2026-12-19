# Capas do Exclusivo

Gerador das capas das peças do Exclusivo Olha que Duas. Cada programa tem a sua
identidade, e todas levam o logo redondo do Olha que Duas no canto superior esquerdo.

```bash
node scripts/capas/gerar.mjs scripts/capas/pecas/<slug>.json --out ~/Downloads/capas
```

Sai sempre um par:

| Ficheiro | Tamanho | Onde aparece | Título escrito |
|---|---|---|---|
| `<slug>-capa.jpg` | 1600×1000 (16:10) | `cover_url`: topo da peça, destaque e miniaturas do programa | Não (o H1 está logo acima) |
| `<slug>-og.jpg` | 1200×630 | `og_image_url`: partilha no Facebook, WhatsApp, X, Google | Sim |

## Um estilo por programa (`programas.mjs`)

| Programa | Estilo |
|---|---|
| Olha que Duas e Eu (Eduardo Vinagre) | Bordô e dourado, título Anton em maiúsculas, selo vermelho «Exclusivo», retrato do Eduardo |
| Curtas Biografias (Alexandra Serra) | Capa de livro: azul-noite, serifa Cormorant, filete dourado à volta |
| Pimenta na Língua (Alexandra Serra) | Papel creme, aspas grandes e vermelho malagueta, Playfair, selo «Opinião» |
| Mente Aberta (Marluce Revorêdo) | Verde-salva suave, Fraunces, foto num arco, folha |
| Notícias Olha que Duas | Rodapé de telejornal: etiqueta vermelha «Notícias» + data, título Inter |
| Lendas de Portugal | Teatro de sombras à luz da vela: noite de granito, IM Fell (romana, itálica e versaletes), âmbar de vela. Foto = ilustração 16:10 do kit dos reels (`Projetos/video/projetos/lendas-portugal-2026/arte/site/_arte/`) |
| Receitas Olha que Duas (Alexandra Serra) | A cozinha dos reels (19/12/2026): painel de madeira escura, faixa de azulejo azul e branco (o dos pratos) com filete mostarda e vermelho, título Lilita One (o da arte do programa), selo «Receitas Olha que Duas» dos reels (`assets/programas/receitas-selo.png`, Real-ESRGAN anime x4 recortado). Capa sem título: foto a toda a largura, selo-carimbo em baixo à direita e faixa de azulejo no rodapé. Foto = frame limpo do reel (abaixo do selo do canto e acima da legenda), Real-ESRGAN x4plus e reduzido a 1440 px |
| Céu de Cada Mês (Teresa) | v2 (16/11/2026): arte do Grok (céu índigo/violeta, roda zodiacal, cartas Lenormand do tema, moldura dourada) com o medalhão da Teresa a preencher a moldura, Cinzel, dourado champanhe. `python3 scripts/capas/ceu-compor.py` compõe `assets/ceu/<aaaa-mm>-capa.jpg`/`-og.jpg` (medalhão ESRGAN x4 limpo `assets/ceu/medalhao-esrgan.png`; scripts de limpeza em `assets/ceu/fonte/`); a ficha usa `foto`, `fotoOg`, `"arte": true`, `mes`, `signos` (lista ou `"todos"`) e `tema`. Sem `arte`, cai na v1 em SVG (`ceu-roda.js`). `ceu-compor.py 2026-12` compõe só esse mês; em `EPS`, `zoom`/`fx` (capa) e `ogx` (og) estendem o céu quando o Grok põe a moldura longe dos 70 % e as cartas saem cortadas (dezembro, 12/12/2026: moldura a 60 %; roda refeita em `assets/ceu/fonte/dezembro-roda.py`, prompt em `fonte/prompt-grok-2026-12.txt`) |

## Ficha da peça (`pecas/<slug>.json`)

```json
{
  "slug": "rute-cardoso",
  "programa": "curtas-biografias",
  "foto": "https://…/media-library/capa-fonte-rute-cardoso.jpg",
  "foco": "50% 22%",
  "data": "24 out 2026",
  "titulo": "Rute Cardoso, *a corrida contra o luto*",
  "linha": "«Espero que estejas orgulhoso de mim»"
}
```

- `foto`: foto limpa, sem texto. Guardar no media-library como `capa-fonte-<slug>.jpg`.
- `foco`: o ponto da foto que fica sempre à vista (`object-position`). Afinar até a cara não ser cortada.
- `titulo`: curto (até ~60 caracteres). `*assim*` fica com a cor de destaque do programa.
- `data`: só o Notícias a mostra.
- `kicker` (opcional) troca o selo: «Notícia» em vez de «Exclusivo», por exemplo.
- `tituloNaCapa: true` (opcional) escreve também o título na capa do site.
- `semRetrato: true` (opcional) tira o retrato pequeno da assinatura, quando não condiz com a foto da peça.

O script avisa se o título não couber e falha se uma imagem não carregar.

## Publicar

1. Enviar os dois JPEG para o media-library como `exclusivo-<slug>-capa.jpg` e `exclusivo-<slug>-og.jpg`.
2. Pôr esses URLs em `cover_url` e `og_image_url` (no painel ou no SQL da peça).
3. Preencher «No Google» (título curto até 55, descrição até 155) no painel.

O sitemap é automático desde 2026-10-24 (`/api/sitemap` no site): a peça entra sozinha,
mesmo agendada, quando passa a hora.

## Dependências

Usa o `playwright-core` e o Chromium já instalados (`~/.cache/ms-playwright`). Procura o
`playwright-core` em `node_modules` deste repo e, se não houver, no repo do site
(`../olha-que-duas`); `PLAYWRIGHT_CORE` e `CHROMIUM_PATH` forçam outro caminho.
As fontes (OFL, Google Fonts) estão em `fonts/`.
