--Menor preço por rota
SELECT r.origem, r.destino, MIN(p.preco) AS menor_preco
FROM precos p
JOIN voos v  ON v.id_voo = p.id_voo
JOIN rotas r ON r.id_rota = v.id_rota
GROUP BY r.id_rota;

--Preço médio por rota
SELECT r.origem, r.destino, ROUND(AVG(p.preco), 2) AS preco_medio
FROM precos p
JOIN voos v  ON v.id_voo = p.id_voo
JOIN rotas r ON r.id_rota = v.id_rota
GROUP BY r.id_rota;

--Tendência: preço médio de cada rota mês a mês (se a média sobe de um mês para o outro, a tendência é de alta)
SELECT r.origem, r.destino,
       strftime('%Y-%m', p.data) AS mes,
       ROUND(AVG(p.preco), 2) AS preco_medio
FROM precos p
JOIN voos v  ON v.id_voo = p.id_voo
JOIN rotas r ON r.id_rota = v.id_rota
GROUP BY r.id_rota, mes
ORDER BY r.id_rota, mes;

--Bom preço: preço de hoje (2026-12-13) pelo menos 10% abaixo da média dos 30 dias anteriores (de 2026-11-13 até 2026-12-12)
SELECT r.origem, r.destino, v.companhia, v.num_voo,
       p.preco AS preco_hoje, ROUND(m.media, 2) AS media_30_dias
FROM precos p
JOIN voos v  ON v.id_voo = p.id_voo
JOIN rotas r ON r.id_rota = v.id_rota
JOIN (SELECT v2.id_rota, AVG(p2.preco) AS media
      FROM precos p2
      JOIN voos v2 ON v2.id_voo = p2.id_voo
      WHERE p2.data >= '2026-11-13' AND p2.data < '2026-12-13'
      GROUP BY v2.id_rota) m ON m.id_rota = r.id_rota
WHERE p.data = '2026-12-13'
  AND p.preco <= m.media * 0.90;