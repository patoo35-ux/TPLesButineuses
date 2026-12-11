CREATE TABLE apiculteur (
    num_adherent INTEGER PRIMARY KEY,
    nom_apiculteur TEXT NOT NULL,
    prenom_apiculteur TEXT NOT NULL,
    telephone_apiculteur TEXT NOT NULL,
    date_adhesion DATE NOT NULL
);

CREATE TABLE rucher (
    code_rucher INTEGER PRIMARY KEY,
    nom_rucher TEXT NOT NULL,
    commune_rucher TEXT NOT NULL,
    type_emplacement TEXT NOT NULL
        CHECK (type_emplacement IN ('foret', 'lande', 'littoral', 'verger')),
    num_adherent_responsable INTEGER NOT NULL,
    CONSTRAINT fk_rucher_responsable
        FOREIGN KEY (num_adherent_responsable)
        REFERENCES apiculteur (num_adherent)
);

/* La colonne code_rucher supprimée car l'emplacement d'une ruche dans le temps est désormais géré par la table transhumance*/
CREATE TABLE ruche (
    num_ruche INTEGER PRIMARY KEY,
    modele_ruche TEXT NOT NULL
        CHECK (modele_ruche IN ('Dadant', 'Langstroth', 'Warre')),
    date_installation DATE NOT NULL,
    annee_naissance_reine INTEGER
);

CREATE TABLE transhumance (
    id_transhumance INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    date_debut DATE NOT NULL,
    date_fin DATE,
    num_ruche INTEGER NOT NULL,
    code_rucher INTEGER NOT NULL,
    CONSTRAINT fk_transhumance_ruche
        FOREIGN KEY (num_ruche)
        REFERENCES ruche (num_ruche),
    CONSTRAINT fk_transhumance_rucher
        FOREIGN KEY (code_rucher)
        REFERENCES rucher (code_rucher),
    CONSTRAINT chk_transhumance_dates
        CHECK (date_fin IS NULL OR date_fin >= date_debut)
);

CREATE TABLE visite (
    id_visite INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    date_visite DATE NOT NULL,
    observations_visite TEXT NOT NULL,
    num_adherent INTEGER NOT NULL,
    num_ruche INTEGER NOT NULL,
    CONSTRAINT fk_visite_apiculteur
        FOREIGN KEY (num_adherent)
        REFERENCES apiculteur (num_adherent),
    CONSTRAINT fk_visite_ruche
        FOREIGN KEY (num_ruche)
        REFERENCES ruche (num_ruche)
);

CREATE TABLE variete_miel (
    code_variete INTEGER PRIMARY KEY,
    libelle_variete TEXT NOT NULL,
    couleur_variete TEXT NOT NULL
        CHECK (couleur_variete IN ('clair', 'ambre', 'fonce'))
);

CREATE TABLE recolte (
    num_recolte INTEGER PRIMARY KEY,
    date_recolte DATE NOT NULL,
    poids_kg NUMERIC(6, 2) NOT NULL CHECK (poids_kg > 0),
    num_ruche INTEGER NOT NULL,
    code_variete INTEGER NOT NULL,
    CONSTRAINT fk_recolte_ruche
        FOREIGN KEY (num_ruche)
        REFERENCES ruche (num_ruche),
    CONSTRAINT fk_recolte_variete
        FOREIGN KEY (code_variete)
        REFERENCES variete_miel (code_variete)
);

CREATE TABLE marche (
    id_marche INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    date_marche DATE NOT NULL,
    lieu_marche TEXT NOT NULL          

CREATE TABLE ligne_vente (
    id_ligne_vente INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    quantite_pots INTEGER NOT NULL CHECK (quantite_pots > 0),
    prix_unitaire NUMERIC(8, 2) NOT NULL CHECK (prix_unitaire > 0),
    id_marche INTEGER NOT NULL,
    code_variete INTEGER NOT NULL,
    CONSTRAINT fk_ligne_vente_marche
        FOREIGN KEY (id_marche)
        REFERENCES marche (id_marche),
    CONSTRAINT fk_ligne_vente_variete
        FOREIGN KEY (code_variete)
        REFERENCES variete_miel (code_variete)
);