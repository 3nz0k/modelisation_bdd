CREATE TABLE salle(
   id COUNTER,
   nom VARCHAR(50),
   adresse VARCHAR(50),
   numero_telephone VARCHAR(50),
   adresse_email VARCHAR(50),
   adresse_site_internet VARCHAR(50),
   PRIMARY KEY(id)
);

CREATE TABLE spectacle(
   id COUNTER,
   nom VARCHAR(50),
   date_de_debut DATE,
   date_de_fin DATE,
   type_de_spectacle VARCHAR(50),
   prix CURRENCY,
   id_salle INT NOT NULL,
   PRIMARY KEY(id),
   FOREIGN KEY(id_salle) REFERENCES salle(id)
);

CREATE TABLE representation(
   id INT,
   heure_debut TIME,
   heure_fin TIME,
   id_spectacle INT NOT NULL,
   PRIMARY KEY(id),
   FOREIGN KEY(id_spectacle) REFERENCES spectacle(id)
);

CREATE TABLE theatre(
   id COUNTER,
   id_theatre INT NOT NULL,
   PRIMARY KEY(id),
   UNIQUE(id_theatre),
   FOREIGN KEY(id_theatre) REFERENCES spectacle(id)
);

CREATE TABLE spectateur(
   id COUNTER,
   nom VARCHAR(50) NOT NULL,
   adresse VARCHAR(50),
   adresse_email VARCHAR(50),
   numéro_telephone VARCHAR(50),
   PRIMARY KEY(id)
);

CREATE TABLE concert(
   id COUNTER,
   id_concert INT NOT NULL,
   PRIMARY KEY(id),
   UNIQUE(id_concert),
   FOREIGN KEY(id_concert) REFERENCES spectacle(id)
);

CREATE TABLE comedien(
   id COUNTER,
   PRIMARY KEY(id)
);

CREATE TABLE equipe_technique(
   id COUNTER,
   PRIMARY KEY(id)
);

CREATE TABLE reserve(
   id_representation INT,
   id_spectateur INT,
   date_de_reservation DATE,
   nbre_place_reserve BYTE,
   montant_total_paye CURRENCY,
   PRIMARY KEY(id_representation, id_spectateur),
   FOREIGN KEY(id_representation) REFERENCES representation(id),
   FOREIGN KEY(id_spectateur) REFERENCES spectateur(id)
);

CREATE TABLE travaille(
   id INT,
   id_equipe_technique INT,
   PRIMARY KEY(id, id_equipe_technique),
   FOREIGN KEY(id) REFERENCES theatre(id),
   FOREIGN KEY(id_equipe_technique) REFERENCES equipe_technique(id)
);

CREATE TABLE participe(
   id INT,
   id_comedien INT,
   PRIMARY KEY(id, id_comedien),
   FOREIGN KEY(id) REFERENCES theatre(id),
   FOREIGN KEY(id_comedien) REFERENCES comedien(id)
);
