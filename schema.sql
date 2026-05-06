CREATE TABLE autores (
  id SERIAL PRIMARY KEY,
  nombre_completo VARCHAR(100) NOT NULL,
  pais VARCHAR(100) NOT NULL,
  biografia TEXT
);

CREATE TABLE libros (
  id SERIAL PRIMARY KEY,
  titulo VARCHAR(255) NOT NULL,
  anio_publicacion INTEGER,
  isbn VARCHAR(20) UNIQUE NOT NULL,
  paginas INTEGER,
  autor_id INTEGER NOT NULL,
  FOREIGN KEY (autor_id) REFERENCES autores(id)
);

