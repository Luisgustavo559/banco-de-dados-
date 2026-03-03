INSERT INTO  pilotos ( nome, pais, data_nascimento)VALUES
("Michael Scumacher", "Alemanha","1969-01-03"),
(" Max Verstappen","Bélgica","1997-09-30"),
("Ayrton Senna", "Brasil", "1960-03-21"),
("Juan Manuel Fangio","Argentino","1911-06-24"),
("Lewis Hamilton","Reino Unido","1985-01-07");
desc pilotos;
SELECT * FROM pilotos;
use campeoes_f1;
INSERT INTO equipes (nome,pais) VALUES
("Mercedes","Alemanha"),
("Red Bull Racing","Australia"),
("McLaren","Inglaterra"),
("ferrari", "Italia"),
("Aston Martin","Reino Unido");

SELECT * FROM equipes;

INSERT INTO temporadas (ano) VALUES
(2000),
(2001),
(2002),
(2003),
(2004),
(2006);

SELECT * FROM temporadas;

INSERT INTO campeonatos (pilotos_id_pilotos, equipes_id_equipe, temporadas_id_temporadas) VALUES
(1,1,1),
(2,2,2),
(3,3,3),
(4,4,4),
(5,5,5);

SELECT * FROM campeonatos;

DELETE FROM temporadas where id_temporada = 6;

SELECT * FROM pilotos WHERE pilotos_id_pilotos = 2;
