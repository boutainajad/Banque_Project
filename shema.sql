CREATE TABLE Conseiller (
    Matricule VARCHAR(10) PRIMARY KEY,
    Nom VARCHAR(50) NOT NULL
);

CREATE TABLE Client (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    Nom VARCHAR(50) NOT NULL,
    Prenom VARCHAR(50) NOT NULL,
    Telephone VARCHAR(15),
    Conseiller_Matricule VARCHAR(10),
    FOREIGN KEY (Conseiller_Matricule) REFERENCES Conseiller(Matricule)
);

CREATE TABLE Compte (
    IBAN VARCHAR(34) PRIMARY KEY,
    Solde DECIMAL(12,2) NOT NULL,
    Type VARCHAR(10) CHECK (Type IN ('Courant','Épargne')),
    Client_ID INT,
    FOREIGN KEY (Client_ID) REFERENCES Client(ID)
);

CREATE TABLE Transaction (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    Montant DECIMAL(12,2) NOT NULL,
    Date DATE NOT NULL,
    Compte_IBAN VARCHAR(34),
    FOREIGN KEY (Compte_IBAN) REFERENCES Compte(IBAN)
);
