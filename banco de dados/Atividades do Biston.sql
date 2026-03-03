USE automobilismo;

	
-- 1
    SELECT nome,
		   pais
     FROM pilotos
     WHERE pais  != 'Brasil';
 
-- 2
     SELECT nome,
			data_corrida
	   FROM corridas
       ORDER BY data_corrida ASC;

-- 3
       SELECT *
		 FROM resultados
		ORDER BY pontos ASC;
-- 4
        SELECT *
		FROM resultados
	ORDER BY pontos DESC;
    
    -- 5
    SELECT *
      FROM pilotos
  ORDER BY nome ASC;
  
-- 6
    SELECT *
      FROM pilotos
     WHERE pontos >= 18;
     
-- 7
    SELECT *
      FROM resultados
     WHERE posicao <= 2; 
  
-- 8
    SELECT *
      FROM pilotos
     WHERE pais = 'Brasil'
  ORDER BY nome DESC;
 
 -- 9
		SELECT *
          FROM corridas
         WHERE data_corrida < "2025-03-15"
      ORDER BY data_corrida DESC;

 -- 10
		SELECT *
          FROM resultados
         WHERE pontos > 15
      ORDER BY pontos ASC;

-- 11
		SELECT *
          FROM pilotos
         WHERE pais != "Brasil"
      ORDER BY pais ASC, nome ASC;

-- 12
		SELECT *
          FROM corridas
         WHERE data_corrida > "2024-04-30"
      ORDER BY data_corrida ASC;
     
-- 13
		SELECT posicao
		 FROM resultados
	  ORDER BY 1 ASC;