---CREAR UNA BASE DE DATOS
CREATE DATABASE Mi_libreria;
GO

---Comando para seleccionar la base datos
USE Mi_libreria;
GO

---COMANDOS PARA CREAR TABLAS

-- TABLA 1: USUARIOS
CREATE TABLE users(
   id_user int PRIMARY KEY IDENTITY(1,1),
   name_user varchar(100) NOT NULL,
   surname_user varchar(100) NOT NULL,
   phone_user varchar(15) NULL, ---MASK=(___) ___-____
   address_user varchar(200) NULL,
   email_user varchar(100) NULL,
   registration_date date DEFAULT GETDATE(),
   status_user varchar(20) DEFAULT 'Activo'
);
GO

-- TABLA 2: LIBROS (tu tabla mejorada)
CREATE TABLE books(
   id_book int PRIMARY KEY IDENTITY(1,1),
   name_book varchar(200) NOT NULL,
   author_book varchar(150) NOT NULL,
   isbn_book varchar(17) NULL, ---MASK=(_____-___-___-_)
   total_pages_book int NOT NULL,
   publication_year int NULL,
   category_book varchar(50) NULL,
   editorial_book varchar(100) NULL,
   available_book bit DEFAULT 1, -- 1 = disponible, 0 = prestado
   location_book varchar(50) NULL
);
GO

-- TABLA 3: PRÉSTAMOS
CREATE TABLE loans(
   id_loan int PRIMARY KEY IDENTITY(1,1),
   id_user int NOT NULL,
   id_book int NOT NULL,
   loan_date date DEFAULT GETDATE(),
   expected_return_date date NOT NULL,
   actual_return_date date NULL,
   status_loan varchar(20) DEFAULT 'Activo', -- 'Activo', 'Devuelto', 'Vencido'
   fine_amount decimal(10,2) DEFAULT 0,
   observations text NULL,
   FOREIGN KEY (id_user) REFERENCES users(id_user),
   FOREIGN KEY (id_book) REFERENCES books(id_book)
);
GO

---INSERTAR DATOS DE EJEMPLO

-- Insertar usuarios
INSERT INTO users (name_user, surname_user, phone_user, address_user, email_user) VALUES
('Juan', 'Pérez', '(555) 123-4567', 'Calle 123 #45-67', 'juan.perez@email.com'),
('María', 'González', '(555) 234-5678', 'Carrera 8 #12-34', 'maria.gonzalez@email.com'),
('Carlos', 'Rodríguez', '(555) 345-6789', 'Avenida 15 #23-45', 'carlos.rodriguez@email.com'),
('Ana', 'Martínez', '(555) 456-7890', 'Calle 67 #89-12', 'ana.martinez@email.com'),
('Luis', 'García', '(555) 567-8901', 'Transversal 5 #34-56', 'luis.garcia@email.com');
GO

-- Insertar libros
INSERT INTO books (name_book, author_book, isbn_book, total_pages_book, publication_year, category_book, editorial_book, location_book) VALUES
('Cien años de soledad', 'Gabriel García Márquez', '978-84-376-0494-7', 471, 1967, 'Literatura', 'Editorial Sudamericana', 'Estante A-1'),
('Don Quijote de la Mancha', 'Miguel de Cervantes', '978-84-08-04395-9', 1345, 1605, 'Clásicos', 'Editorial Planeta', 'Estante A-2'),
('El Principito', 'Antoine de Saint-Exupéry', '978-84-9838-149-8', 96, 1943, 'Infantil', 'Salamandra', 'Estante B-1'),
('1984', 'George Orwell', '978-84-9759-220-8', 326, 1949, 'Ciencia Ficción', 'Debolsillo', 'Estante C-1'),
('Fundamentos de Programación', 'Luis Joyanes Aguilar', '978-84-481-6106-4', 728, 2008, 'Informática', 'McGraw-Hill', 'Estante D-1'),
('Historia Universal', 'Carl Grimberg', '978-95-613-1008-7', 542, 1985, 'Historia', 'Ercilla', 'Estante E-1'),
('Matemáticas Básicas', 'Aurelio Baldor', '978-60-7438-183-2', 598, 1941, 'Matemáticas', 'Grupo Editorial Patria', 'Estante F-1'),
('Harry Potter y la Piedra Filosofal', 'J.K. Rowling', '978-84-7888-495-7', 254, 1997, 'Fantasía', 'Editorial Salamandra', 'Estante B-2');
GO

-- Insertar préstamos
INSERT INTO loans (id_user, id_book, loan_date, expected_return_date, actual_return_date, status_loan) VALUES
(1, 1, '2025-08-15', '2025-08-29', '2025-08-28', 'Devuelto'),
(2, 3, '2025-08-20', '2025-09-03', NULL, 'Activo'),
(3, 5, '2025-08-22', '2025-09-05', NULL, 'Activo'),
(4, 2, '2025-08-10', '2025-08-24', '2025-08-26', 'Devuelto'),
(5, 7, '2025-08-25', '2025-09-08', NULL, 'Activo'),
(1, 8, '2025-08-28', '2025-09-11', NULL, 'Activo');
GO

-- Actualizar libros prestados
UPDATE books SET available_book = 0 WHERE id_book IN (3, 5, 7, 8);
GO

---CONSULTAS PARA VERIFICAR LA BASE DE DATOS

-- Ver usuarios
SELECT 'USUARIOS REGISTRADOS' as Reporte;
SELECT id_user, name_user, surname_user, phone_user, email_user 
FROM users;

-- Ver libros disponibles
SELECT 'LIBROS DISPONIBLES' as Reporte;
SELECT id_book, name_book, author_book, category_book,
       CASE WHEN available_book = 1 THEN 'Disponible' ELSE 'Prestado' END as Estado
FROM books;

-- Ver préstamos activos
SELECT 'PRÉSTAMOS ACTIVOS' as Reporte;
SELECT l.id_loan,
       u.name_user + ' ' + u.surname_user as Usuario,
       b.name_book as Libro,
       l.loan_date as Fecha_Prestamo,
       l.expected_return_date as Fecha_Limite
FROM loans l
INNER JOIN users u ON l.id_user = u.id_user  
INNER JOIN books b ON l.id_book = b.id_book
WHERE l.status_loan = 'Activo';

-- Resumen estadístico
SELECT 'RESUMEN ESTADÍSTICO' as Reporte;
SELECT 'Total Usuarios' as Tipo, COUNT(*) as Cantidad FROM users
UNION ALL
SELECT 'Total Libros' as Tipo, COUNT(*) as Cantidad FROM books
UNION ALL  
SELECT 'Préstamos Activos' as Tipo, COUNT(*) as Cantidad FROM loans WHERE status_loan = 'Activo'
UNION ALL
SELECT 'Libros Disponibles' as Tipo, COUNT(*) as Cantidad FROM books WHERE available_book = 1;

GO