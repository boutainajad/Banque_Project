SELECT Nom, Prenom FROM Client ORDER BY Nom;

SELECT * FROM Compte WHERE Solde > 5000;

SELECT IBAN FROM Compte WHERE Type='Épargne';

SELECT * FROM Transaction WHERE Date BETWEEN '2024-01-01' AND '2024-12-31';

SELECT Telephone FROM Client WHERE ID=10;

-- jointures
SELECT c.IBAN, cl.Nom 
FROM Compte c
JOIN Client cl ON c.Client_ID = cl.ID;

SELECT t.Montant, t.Date
FROM Transaction t
JOIN Compte c ON t.Compte_IBAN = c.IBAN
JOIN Client cl ON c.Client_ID = cl.ID
WHERE cl.Nom='Dupont' AND cl.Prenom='Jean';

SELECT Nom, Prenom FROM Client WHERE Conseiller_Matricule='C001';

SELECT DISTINCT c.IBAN
FROM Compte c
JOIN Transaction t ON c.IBAN = t.Compte_IBAN
WHERE t.Montant > 1000;

SELECT DISTINCT cl.Nom
FROM Client cl
JOIN Compte c ON cl.ID = c.Client_ID
WHERE c.Type='Courant';

SELECT SUM(Solde) AS Total_Banque FROM Compte;

SELECT AVG(Montant) AS Moyenne_Trans
FROM Transaction
WHERE Compte_IBAN='FR7612345678901234567890123';

SELECT Client_ID, COUNT(*) AS Nb_Comptes
FROM Compte
GROUP BY Client_ID;

SELECT cl.Nom, cl.Prenom, SUM(c.Solde) AS Total_Solde
FROM Client cl
JOIN Compte c ON cl.ID = c.Client_ID
GROUP BY cl.ID
ORDER BY Total_Solde DESC
LIMIT 1;

SELECT MONTH(Date) AS Mois, SUM(Montant) AS Total_Mensuel
FROM Transaction
WHERE YEAR(Date) = YEAR(CURDATE())
GROUP BY MONTH(Date);
