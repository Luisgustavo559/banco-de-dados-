 USE automobilismo;
        
        SELECT pilotos.nome AS nome_piloto,
			   pilotos.pais AS pais_piloto,
               equipes.nome AS nome_equipe,
               equipes.pais AS pais_equipe2
        FROM pilotos
  INNER JOIN equipes
           ON pilotos.equipe_id = equipes.id
        WHERE pilotos.pais = "Brasil"
     ORDER BY pilotos.nome;
     
     SELECT *
       FROM resultados
       INNER JOIN pilotos
       ON resultados.piloto_id = pilotos.id;
       

INSERT INTO pilotos (nome, pais) VALUES ("Biston", "Brasil");


-- 1
SELECT pilotos.nome AS nome_piloto,
       pilotos.pais AS pais_piloto,
       equipes.nome AS nome_equipe
  FROM pilotos
INNER JOIN equipes
ON pilotos.equipe_id = equipes.id
ORDER BY pilotos.nome;


SELECT -- 1
              pilotos.nome AS nome_piloto,
              pilotos.pais AS pais_piloto,
              equipes.nome AS nome_equipe
         FROM pilotos
   INNER JOIN equipes
           ON pilotos.equipe_id = equipes.id
     ORDER BY pilotos.nome;
     
  
       SELECT -- 2
              pilotos.nome, 
              pilotos.pais, 
              equipes.nome, 
              equipes.pais
         FROM pilotos
   INNER JOIN equipes ON pilotos.equipe_id = equipes.id
        WHERE pilotos.pais <> equipes.pais;


       SELECT -- 3
              pilotos.nome, 
              equipes.nome, 
              equipes.pais
         FROM pilotos
   INNER JOIN equipes ON pilotos.equipe_id = equipes.id
     ORDER BY equipes.pais ASC;


       SELECT -- 4
              pilotos.nome,
              pilotos.pais,
              resultados.posicao
         FROM pilotos
   INNER JOIN resultados
           ON pilotos.id = resultados.piloto_id;
           
           
-- 5
SELECT resultados.posicao,
       pilotos.nome
FROM resultados
INNER JOIN pilotos
ON resultados.piloto_id = pilotos.id
WHERE resultados.posicao <= 3
ORDER BY resultados.posicao ASC;


-- 6
SELECT pilotos.nome, 
    SUM(1) AS total_corridas
FROM pilotos
INNER JOIN 
    resultados ON pilotos.id = resultados.piloto_id
GROUP BY pilotos.id, pilotos.nome
ORDER BY total_corridas DESC;


-- 7
SELECT p.nome AS piloto,
	MIN(r.posicao) AS melhor_posicao
FROM pilotos p
INNER JOIN resultados r ON p.id = r.piloto_id
GROUP BY p.id, p.nome
ORDER BY melhor_posicao ASC;


-- 8

SELECT AVG(resultados.posicao) AS media,
          pilotos.nome
   FROM resultados
   INNER JOIN pilotos ON resultados.piloto_id = pilotos.id
   GROUP BY pilotos.id
   ORDER BY media;
    
    
-- 9
			SELECT 
              pilotos.nome,
              ROUND(AVG(resultados.posicao), 1) AS media_posicao
         FROM pilotos
   INNER JOIN resultados ON pilotos.id = resultados.piloto_id
     GROUP BY pilotos.nome;