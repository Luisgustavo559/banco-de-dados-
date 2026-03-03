USE automobilismo;

SHOW TABLES;

	 SELECT nome,
			pais,
			equipe_id
	   FROM pilotos
     WHERE	pais >= "Brasil";
     
    SELECT  corrida_id,
			piloto_id,
			posicao,
            pontos,
			tempo
	   FROM resultados
	  WHERE	pontos >= 20;
      
     SELECT id,
			corrida_id,
            piloto_id,
            posicao,
            pontos,
            tempo
	   FROM resultados
	  WHERE piloto_id >= 1;
      
      SELECT nome
      FROM patrocinadores;
      
      SELECT * FROM corrida
      WHERE temporada_id = 1;
      
        
         
         
         