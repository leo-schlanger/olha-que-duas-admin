-- Castanhas: remove the hook paragraph duplicated by the excerpt and our closing line (qa 19/12/2026).
UPDATE vinagre_posts SET content = replace(replace(content,
  E'<p>A película fica agarrada? O segredo vem depois do forno!</p>\n', ''),
  E'\n<p>Guarda esta receita!</p>', '')
WHERE slug = 'castanhas-assadas';
