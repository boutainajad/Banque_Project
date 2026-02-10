-- insert

-- 1 Conseiller
INSERT INTO Conseiller (Matricule, Nom) VALUES ('C001','Martin');

-- 1 Client
INSERT INTO Client (Nom, Prenom, Telephone, Conseiller_Matricule) 
VALUES ('Dupont','Jean','0601020304','C001');

-- 1 Compte
INSERT INTO Compte (IBAN, Solde, Type, Client_ID) 
VALUES ('FR7612345678901234567890123', 3000, 'Courant', 1);


-- select

SELECT * FROM Transaction;

SELECT * FROM Client ORDER BY Nom;

SELECT * FROM Compte WHERE Type='Épargne';

-- update
UPDATE Client SET Telephone='0605060708' WHERE ID=1;

UPDATE Compte SET Solde=4000 WHERE IBAN='FR7612345678901234567890123';

UPDATE Conseiller SET Nom='Durand' WHERE Matricule='C001';

-- DELETE
DELETE FROM Transaction WHERE ID=1;

DELETE FROM Compte WHERE IBAN='FR7612345678901234567890123';

DELETE FROM Client WHERE ID=1;

-- ALTER
ALTER TABLE Client ADD Adresse VARCHAR(100);

ALTER TABLE Compte MODIFY Solde DECIMAL(15,2);

ALTER TABLE Compte ADD Statut VARCHAR(20);


-- Supprimer
DROP TABLE Conseiller;

