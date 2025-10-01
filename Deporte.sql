-- 1. Tabla: Entrenador
CREATE TABLE Entrenador (
  IdEntrenador SERIAL PRIMARY KEY,  -- Clave primaria
  Nombre VARCHAR(255) NOT NULL
);

-- 2. Tabla: Equipo
CREATE TABLE Equipo (
  IdEquipo SERIAL PRIMARY KEY,  -- Clave primaria
  Ciudad VARCHAR(255) NOT NULL,
  Pais VARCHAR(255) NOT NULL,
  IdEntrenador INT NOT NULL,
  FOREIGN KEY (IdEntrenador) REFERENCES Entrenador(IdEntrenador)  -- Clave foranea a Entrenador
);

-- 3. Tabla: Posicion
CREATE TABLE Posicion (
  IdPosicion SERIAL PRIMARY KEY,  -- Clave primaria
  TipoPosicion VARCHAR(255) NOT NULL
);

-- 4. Tabla: Jugador
CREATE TABLE Jugador (
  IdJugador SERIAL PRIMARY KEY,  -- Clave primaria
  Nombre VARCHAR(255) NOT NULL,
  IdPosicion INT NOT NULL,
  IdEquipo INT NOT NULL,
  FOREIGN KEY (IdPosicion) REFERENCES Posicion(IdPosicion),  -- Clave foranea a Posicion
  FOREIGN KEY (IdEquipo) REFERENCES Equipo(IdEquipo)  -- Clave foranea a Equipo
);

-- 5. Tabla: Partido
CREATE TABLE Partido (
  NumeroPartido SERIAL PRIMARY KEY,  -- Clave primaria
  Estadio VARCHAR(255) NOT NULL
);

-- 6. Tabla: Puntaje
CREATE TABLE Puntaje (
  IdPartido INT NOT NULL,
  IdEquipo INT NOT NULL,
  Valor INT NOT NULL,
  Anotacion VARCHAR(255),
  PRIMARY KEY (IdPartido, IdEquipo),  -- Clave primaria compuesta
  FOREIGN KEY (IdPartido) REFERENCES Partido(NumeroPartido),  -- Clave foranea a Partido
  FOREIGN KEY (IdEquipo) REFERENCES Equipo(IdEquipo)  -- Clave foranea a Equipo
);

-- 7. Tabla: Recibe
CREATE TABLE Recibe (
  IdPartido INT NOT NULL,
  IdJugador INT NOT NULL,
  PRIMARY KEY (IdPartido, IdJugador),  -- Clave primaria compuesta
  FOREIGN KEY (IdPartido) REFERENCES Partido(NumeroPartido),  -- Clave foranea a Partido
  FOREIGN KEY (IdJugador) REFERENCES Jugador(IdJugador)  -- Clave foranea a Jugador
);
