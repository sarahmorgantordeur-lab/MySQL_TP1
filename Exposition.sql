CREATE TABLE Artist (
    ID_artist INTEGER NOT NULL,
    firstname VARCHAR(255),
    latsname VARCHAR(255),
    country CHAR(3),
    birth_date DATE,
    PRIMARY KEY (ID_ingredient)
);

CREATE TABLE Artwork (
    ID_artwork INTEGER NOT NULL,
    title VARCHAR(255) NOT NULL,
    create_date DATE,
    price INTEGER NOT NULL,
    ID_artist INTEGER NOT NULL,
    PRIMARY KEY (ID_recipt),
    FOREIGN KEY (ID_artist) REFERENCES Artist
);

CREATE TABLE Exposition (
    ID_exposition INTEGER NOT NULL,
    name VARCHAR(255),
    date_expo DATE,
    PRIMARY KEY (ID_type)
);

CREATE TABLE Present (
    ID_artwork INTEGER NOT NULL,
    ID_exposition INTEGER NOT NULL,
    FOREIGN KEY (ID_artwork) REFERENCES Artwork,
    FOREIGN KEY (ID_exposition) REFERENCES Exposition
);