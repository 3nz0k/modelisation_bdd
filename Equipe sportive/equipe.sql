CREATE TABLE equipe(
   code_equipe VARCHAR(50),
   nom VARCHAR(50),
   date_de_creation DATE,
   PRIMARY KEY(code_equipe)
);

CREATE TABLE arbitre(
   numero INT,
   nom VARCHAR(50),
   prenom VARCHAR(50),
   PRIMARY KEY(numero)
);

CREATE TABLE joueur(
   numero_immatriculation VARCHAR(50),
   nom VARCHAR(50),
   prenom VARCHAR(50),
   date_de_naissance DATE,
   code_equipe VARCHAR(50) NOT NULL,
   PRIMARY KEY(numero_immatriculation),
   FOREIGN KEY(code_equipe) REFERENCES equipe(code_equipe)
);

CREATE TABLE "match"(
   numero INT,
   "date" DATE,
   heure_de_debut TIME,
   resultat VARCHAR(50),
   numero_1 INT NOT NULL,
   PRIMARY KEY(numero),
   FOREIGN KEY(numero_1) REFERENCES arbitre(numero)
);

CREATE TABLE oppose(
   code_equipe VARCHAR(50),
   numero INT,
   PRIMARY KEY(code_equipe, numero),
   FOREIGN KEY(code_equipe) REFERENCES equipe(code_equipe),
   FOREIGN KEY(numero) REFERENCES "match"(numero)
);
