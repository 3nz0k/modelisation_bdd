CREATE TABLE professeur(
   id COUNTER,
   PRIMARY KEY(id)
);

CREATE TABLE salle(
   id COUNTER,
   PRIMARY KEY(id)
);

CREATE TABLE matiere(
   id COUNTER,
   id_professeur INT NOT NULL,
   PRIMARY KEY(id),
   FOREIGN KEY(id_professeur) REFERENCES professeur(id)
);

CREATE TABLE classe(
   id COUNTER,
   id_salle INT NOT NULL,
   PRIMARY KEY(id),
   UNIQUE(id_salle),
   FOREIGN KEY(id_salle) REFERENCES salle(id)
);

CREATE TABLE eleve(
   id COUNTER,
   id_classe INT NOT NULL,
   PRIMARY KEY(id),
   FOREIGN KEY(id_classe) REFERENCES classe(id)
);

CREATE TABLE notation(
   id_eleve INT,
   id_matiere INT,
   note INT,
   PRIMARY KEY(id_eleve, id_matiere),
   FOREIGN KEY(id_eleve) REFERENCES eleve(id),
   FOREIGN KEY(id_matiere) REFERENCES matiere(id)
);

CREATE TABLE cours(
   id_classe INT,
   id_matiere INT,
   nbre_heures INT,
   PRIMARY KEY(id_classe, id_matiere),
   FOREIGN KEY(id_classe) REFERENCES classe(id),
   FOREIGN KEY(id_matiere) REFERENCES matiere(id)
);
