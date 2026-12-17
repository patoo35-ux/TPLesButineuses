###   ENONCE
« Les Butineuses » est une petite coopérative qui regroupe une quinzaine d'apiculteurs amateurs et professionnels. Ensemble, ils entretiennent plus de 200 ruches réparties sur une dizaine de ruchers : en lisière de forêt, dans la lande, près de la côte ou dans des vergers. Aujourd'hui, tout est noté dans des carnets papier et sur des feuilles volantes.

Résultat : personne ne sait vraiment combien de miel a produit telle ruche, qui l'a visitée en dernier, ni si la reine était en bonne santé. La présidente de la coopérative vous confie une mission : concevoir la base de données qui remplacera les carnets.

Présidente: « Chaque apiculteur de la coopérative a un numéro d'adhérent. On garde son nom, son prénom, son téléphone et sa date d'adhésion. Nos ruches sont regroupées en ruchers. Un rucher a un code, un nom, une commune et un type d'emplacement : forêt, lande, littoral ou verger. Chaque rucher est sous la responsabilité d'un seul apiculteur, mais un apiculteur peut être responsable de plusieurs ruchers. Certains n'en ont aucun, ils viennent juste donner un coup de main. Une ruche porte un numéro unique, peint dessus. On note son modèle (Dadant, Langstroth ou Warré), sa date d'installation et l'année de naissance de sa reine. Une ruche se trouve toujours dans un seul rucher. Les apiculteurs font des visites. Lors d'une visite, un apiculteur inspecte une ruche à une date donnée et note des observations, par exemple : « reine vue, couvain compact ».

Une même ruche est visitée par plusieurs apiculteurs au fil de la saison. Enfin, il y a les récoltes. Chaque récolte a un numéro, une date et un poids en kilos. Une récolte provient d'une seule ruche et correspond à une seule variété de miel : châtaignier, sarrasin, toutes fleurs, bruyère... Pour chaque variété, on garde un code, un libellé et sa couleur (clair, ambré, foncé). »


### Travail demandé
1. Dictionnaire des données : listez toutes les données citées par la présidente, avec leur type (texte, nombre, date...).
2. Règles de gestion : reformulez chaque règle en une phrase courte (ex. : « Une ruche appartient à un et un seul rucher »).
3. MCD : dessinez le modèle conceptuel avec les entités, les associations, les identifiants et les cardinalités.
4. MLD : traduisez le MCD en relations. Soulignez les clés primaires et marquez les clés étrangères avec un #.
5. MPD : écrivez le script SQL de création des tables (CREATE TABLE), avec les types, les clés primaires et les clés étrangères.





---

1. Dictionnaire des données : 

| Donnée                | Description                             | Type                   |
| --------------------- | --------------------------------------- | ---------------------- |
| num_adherent \|       | Numéro unique de l'apiculteur           | Number / Identifiant   |
| nom_apiculteur<br>    | Nom de famille de l'apiculteur          | String                 |
| prenom_apiculteur     | Prénom de l'apiculteur                  | String                 |
| telephone_apiculteur  | Numéro de téléphone                     | Number                 |
| date_adhesion         | Date d'entrée dans la coopérative       | Date                   |
| code_rucher           | Code unique du rucher                   | String / Identifiant   |
| nom_rucher            | Nom du rucher \|                        | String                 |
| commune_rucher        | Commune où se situe le rucher           | String                 |
| type_emplacement      | Milieu : forêt, lande, littoral, verger | String (liste fermée)  |
| num_ruche             | Numéro unique peint sur la ruche        | Number                 |
| modele_ruche          | Modèle : Dadant, Langstroth, Warré      | String (liste fermée)  |
| date_installation     | Date de mise en place de la ruche       | Date                   |
| annee_naissance_reine | Année de naissance de la reine          | Nombre entier (année)  |
| date_visite           | Date à laquelle la visite a lieu        | Date                   |
| observations_visite   | Notes de visite                         | String long            |
| num_recolte           | Numéro identifiant la récolte           | Number / Identifiant   |
| date_recolte          | Date de la récolte                      | Date                   |
| poids_kg              | Poids récolté en kilogrammes            | Nombre décimal         |
| code_variete          | Code unique de la variété de miel       | String / Identifiant   |
| libelle_variete       | Nom de la variété                       | String                 |
| couleur_variete       | Couleur : clair, ambré ou foncé"        | String (liste fermée)  |


2. Règles de gestion (RG) :
- RG01 | Apiculteur                     | Un apiculteur est identifié par un numéro d'adhérent unique et possède un nom, un prénom, un téléphone et une date d'adhésion.

- RG02 | Responsabilité d'un rucher     | Un rucher est géré par un et un seul apiculteur responsable.

- RG03 | Apiculteur & ruchers           | Un apiculteur peut être responsable de zéro, un ou plusieurs ruchers.

- RG04 | Rucher                         | Un rucher est identifié par un code unique et possède un nom, une commune et un type d'emplacement (forêt, lande, littoral ou verger).

- RG05 | Ruche et rucher                | Une ruche appartient à un et un seul rucher ; un rucher peut contenir zéro, une ou plusieurs ruches.

- RG06 | Ruche                          | Une ruche est identifiée par un numéro unique et possède un modèle (Dadant, Langstroth ou Warré), une date d'installation et une année de naissance de reine.

- RG07 | Visites                        | Lors d'une visite, un apiculteur inspecte une ruche à une date donnée et enregistre des observations ; une même ruche peut être visitée par plusieurs apiculteurs au fil de la saison, et un apiculteur peut effectuer plusieurs visites.

- RG08 | Récolte et ruche               | Une récolte provient d'une et d'une seule ruche ; une ruche peut produire zéro, une ou plusieurs récoltes.

- RG09 | Récolte et variété             | Une récolte correspond à une et à une seule variété de miel ; une variété de miel peut concerner zéro, une ou plusieurs récoltes.

- RG10 | Variété de miel                | Une variété de miel est identifiée par un code unique et possède un libellé et une couleur (clair, ambré ou foncé).


3. [Modèle Conceptuel des Données](MCD_Butineuses.drawio.pdf)

4. [Modèle Logique des Données](MLD_Butineuses.drawio.pdf)


5. 
```sql
CREATE TABLE apiculteur (
    num_adherent NUMBER PRIMARY KEY,
    nom_apiculteur TEXT NOT NULL,
    prenom_apiculteur TEXT NOT NULL,
    telephone_apiculteur TEXT NOT NULL,
    date_adhesion DATE NOT NULL
);

CREATE TABLE rucher (
    code_rucher NUMBER PRIMARY KEY,
    nom_rucher TEXT NOT NULL,
    commune_rucher TEXT NOT NULL,
    type_emplacement TEXT NOT NULL
        CHECK (type_emplacement IN ('foret', 'lande', 'littoral', 'verger')),
    num_adherent_responsable NUMBER NOT NULL,
    CONSTRAINT fk_rucher_responsable
        FOREIGN KEY (num_adherent_responsable)
        REFERENCES apiculteur (num_adherent)
);

CREATE TABLE ruche (
    num_ruche NUMBER PRIMARY KEY,
    modele_ruche TEXT NOT NULL
        CHECK (modele_ruche IN ('Dadant', 'Langstroth', 'Warre')),
    date_installation DATE NOT NULL,
    annee_naissance_reine INTEGER,
    code_rucher NUMBER NOT NULL,
    CONSTRAINT fk_ruche_rucher
        FOREIGN KEY (code_rucher)
        REFERENCES rucher (code_rucher)
);

CREATE TABLE visite (
    id_visite INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    date_visite DATE NOT NULL,
    observations_visite TEXT NOT NULL,
    num_adherent NUMBER NOT NULL,
    num_ruche NUMBER NOT NULL,
    CONSTRAINT fk_visite_apiculteur
        FOREIGN KEY (num_adherent)
        REFERENCES apiculteur (num_adherent),
    CONSTRAINT fk_visite_ruche
        FOREIGN KEY (num_ruche)
        REFERENCES ruche (num_ruche)
);

CREATE TABLE variete_miel (
    code_variete NUMBER PRIMARY KEY,
    libelle_variete TEXT NOT NULL,
    couleur_variete TEXT NOT NULL
        CHECK (couleur_variete IN ('clair', 'ambre', 'fonce'))
);

CREATE TABLE recolte (
    num_recolte NUMBER PRIMARY KEY,
    date_recolte DATE NOT NULL,
    poids_kg NUMERIC(6, 2) NOT NULL CHECK (poids_kg > 0),
    num_ruche NUMBER NOT NULL,
    code_variete NUMBER NOT NULL,
    CONSTRAINT fk_recolte_ruche
        FOREIGN KEY (num_ruche)
        REFERENCES ruche (num_ruche),
    CONSTRAINT fk_recolte_variete
        FOREIGN KEY (code_variete)
        REFERENCES variete_miel (code_variete)
);

```


### Demande dernière minute 
La transhumance : « Au printemps, on déplace certaines ruches d'un rucher à l'autre pour suivre les floraisons. Il faudrait garder l'historique : quelle ruche était dans quel rucher, de quelle date à quelle date. »

(1.) Les ventes : « On vend notre miel sur les marchés. Pour chaque marché, on aimerait savoir quels pots ont été vendus, de quelle variété, en quelle quantité et à quel prix. »

Question de réflexion : avec la transhumance, (2.)la règle « une ruche se trouve toujours dans un seul rucher » est-elle encore vraie ? (3.) Qu'est-ce que cela change aux cardinalités ?



1. Tables modifiées
```sql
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
```

3. À une date donnée, la règle 'une ruche se trouve toujours dans un seul rucher' est encore vraie : une ruche physique ne peut pas être simultanément dans deux ruchers différents.
Mais sur l'ensemble de l'historique, ce n'est plus vrai : une même ruche peut occuper plusieurs ruchers successifs (de telle date à telle date), et un même rucher peut accueillir plusieurs ruches au fil du temps.

2.[Version Modifiées](MLD_Butineuses_V2.drawio.pdf)



 

