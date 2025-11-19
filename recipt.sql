CREATE TABLE Ingredient (
    ID_ingredient INTEGER NOT NULL,
    name VARCHAR(255),
    PRIMARY KEY (ID_ingredient)
);

CREATE TABLE Recipt (
    ID_recipt INTEGER NOT NULL,
    name VARCHAR(255) NOT NULL,
    steps TEXT NOT NULL,
    recipt_time INTEGER NOT NULL,
    ID_type INTEGER NOT NULL,
    PRIMARY KEY (ID_recipt),
    FOREIGN KEY (ID_type) REFERENCES Plate_type
);

CREATE TABLE Plate_type (
    ID_type INTEGER NOT NULL,
    name VARCHAR(255),
    PRIMARY KEY (ID_type)
);

CREATE TABLE Compose (
    ID_ingredient INTEGER NOT NULL,
    ID_recipt INTEGER NOT NULL,
    quantity INTEGER,
    FOREIGN KEY (ID_ingredient) REFERENCES Ingredient,
    FOREIGN KEY (ID_recipt) REFERENCES Recipt
);