
WITH tb_stats AS (
    SELECT id, win FROM stats1
    UNION ALL 
    SELECT id, win FROM stats2
),

tb_total_partidas AS (
    SELECT count(*) AS totalPartidas
    FROM matches
),


tb_dados_players AS (
    SELECT t1.name,
        count(*) AS QtdePartidas,
        round(AVG(t3.win) * 100, 2) AS TaxaVitoria
    FROM champs AS t1
    INNER JOIN participants AS t2
    ON t1.id = t2.championid

    INNER JOIN tb_stats AS t3
    ON t2.id = t3.id

    GROUP BY t1.name

    ORDER BY AVG(win) * 100 DESC
),

tb_dados_partida AS (
    SELECT t1.name,
           count(DISTINCT t2.matchid) AS QtdeBanimento
    FROM champs AS t1
    INNER JOIN teambans AS t2
    ON t1.id = t2.championid

    GROUP BY t1.name

    ORDER BY count(t2.championid) DESC

)

SELECT t1.name,
       t1.QtdePartidas,
       t1.TaxaVitoria,
       round(100.0 * COALESCE(t2.QtdeBanimento, 0) /
       t3.TotalPartidas, 2) AS taxaBanimento

FROM tb_dados_players AS t1
LEFT JOIN tb_dados_partida AS t2
ON t1.name = t2.name
CROSS JOIN tb_total_partidas AS t3

WHERE t1.TaxaVitoria >= 53 
AND t1.QtdePartidas >= 1000

ORDER BY t1.TaxaVitoria DESC


