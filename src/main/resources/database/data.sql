INSERT INTO exemple (id, nom, descripcio)
VALUES
    (1, 'Prova 1', 'Dada inicial per provar l''aplicació'),
    (2, 'Prova 2', 'Pots substituir aquesta dada per informació pròpia')
ON DUPLICATE KEY UPDATE
    nom = VALUES(nom),
    descripcio = VALUES(descripcio);