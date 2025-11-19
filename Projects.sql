CREATE TABLE Employe (
    ID_employe INTEGER NOT NULL,
    firstname VARCHAR(255),
    latsname VARCHAR(255),
    PRIMARY KEY (ID_ingredient)
);

CREATE TABLE Project (
    ID_project INTEGER NOT NULL,
    name VARCHAR(255) NOT NULL,
    ID_chef INTEGER NOT NULL,
    PRIMARY KEY (ID_recipt),
    FOREIGN KEY (ID_chef) REFERENCES Projects_chefs
);

CREATE TABLE Projects_chefs (
    ID_chef INTEGER NOT NULL,
    tel VARCHAR(10),
    ID_employe INTEGER NOT NULL,
    PRIMARY KEY (ID_type),
    FOREIGN KEY (ID_employe) REFERENCES Employe
);

CREATE TABLE Competences (
    ID_competences INTEGER NOT NULL,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE Master (
    ID_employe INTEGER NOT NULL,
    ID_competences INTEGER NOT NULL,
    FOREIGN KEY (ID_employe) REFERENCES Employe,
    FOREIGN KEY (ID_competences) REFERENCES Competences
);

CREATE TABLE Work (
    ID_employe INTEGER NOT NULL,
    ID_project INTEGER NOT NULL,
    FOREIGN KEY (ID_employe) REFERENCES Employe,
    FOREIGN KEY (ID_project) REFERENCES Project
);