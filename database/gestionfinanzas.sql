DROP SCHEMA IF EXISTS finanzas;

CREATE SCHEMA finanzas;

USE finanzas;

CREATE TABLE
    usuarios (
        id INT AUTO_INCREMENT PRIMARY KEY,
        username VARCHAR(30) NOT NULL,
        email VARCHAR(255) NOT NULL UNIQUE,
        password VARCHAR(255) NOT NULL,
        nombre VARCHAR(100) NOT NULL
    );

CREATE TABLE
    carteras (
        id INT AUTO_INCREMENT PRIMARY KEY,
        codigo CHAR(10) NOT NULL UNIQUE,
        nombre VARCHAR(80) NOT NULL,
        descripcion VARCHAR(255) NULL
    );

CREATE TABLE
    usuarios_carteras (
        usuario_id INT NOT NULL,
        cartera_id INT NOT NULL,
        rol ENUM ('Administrador', 'Colaborador', 'Solo lectura') NOT NULL,
        PRIMARY KEY (usuario_id, cartera_id),
        FOREIGN KEY (usuario_id) REFERENCES usuarios (id) ON DELETE CASCADE,
        FOREIGN KEY (cartera_id) REFERENCES carteras (id) ON DELETE CASCADE
    );

CREATE TABLE
    categorias (
        id INT AUTO_INCREMENT PRIMARY KEY,
        nombre VARCHAR(80) NOT NULL UNIQUE
    );

CREATE TABLE
    cartera_categorias (
        cartera_id INT NOT NULL,
        categoria_id INT NOT NULL,
        esencial TINYINT (1) NOT NULL DEFAULT 0,
        PRIMARY KEY (cartera_id, categoria_id),
        FOREIGN KEY (cartera_id) REFERENCES carteras (id) ON DELETE CASCADE,
        FOREIGN KEY (categoria_id) REFERENCES categorias (id) ON DELETE CASCADE
    );

CREATE TABLE
    movimientos (
        id INT AUTO_INCREMENT PRIMARY KEY,
        cartera_id INT NOT NULL,
        usuario_id INT NOT NULL,
        categoria_id INT NULL,
        movimiento_relacionado_id INT NULL UNIQUE,
        tipo CHAR(1) NOT NULL,
        concepto VARCHAR(100) NOT NULL,
        importe DECIMAL(10, 2) NOT NULL,
        fecha DATE NOT NULL,
        fecha_creacion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (cartera_id) REFERENCES carteras (id) ON DELETE CASCADE,
        FOREIGN KEY (usuario_id) REFERENCES usuarios (id) ON DELETE CASCADE,
        FOREIGN KEY (cartera_id, categoria_id) REFERENCES cartera_categorias (cartera_id, categoria_id),
        FOREIGN KEY (movimiento_relacionado_id) REFERENCES movimientos (id) ON DELETE SET NULL
    );

INSERT INTO
    usuarios (username, email, password, nombre)
VALUES
    (
        'mgarcia',
        'lucia.garcia@example.com',
        'clave01',
        'Lucía García'
    ),
    (
        'pruiz',
        'pablo.ruiz@example.com',
        'clave02',
        'Pablo Ruiz'
    ),
    (
        'mlopez',
        'maria.lopez@example.com',
        'clave03',
        'María López'
    ),
    (
        'dsanchez',
        'david.sanchez@example.com',
        'clave04',
        'David Sánchez'
    ),
    (
        'anavarro',
        'ana.navarro@example.com',
        'clave05',
        'Ana Navarro'
    ),
    (
        'cgil',
        'carlos.gil@example.com',
        'clave06',
        'Carlos Gil'
    ),
    (
        'sromero',
        'sara.romero@example.com',
        'clave07',
        'Sara Romero'
    ),
    (
        'ftorres',
        'fernando.torres@example.com',
        'clave08',
        'Fernando Torres'
    ),
    (
        'mgarcia',
        'elena.vidal@example.com',
        'clave09',
        'Elena Vidal'
    );

INSERT INTO
    carteras (codigo, nombre, descripcion)
VALUES
    (
        '5?75%yx%8x',
        'Gastos familiares',
        'Gastos de la casa'
    ),
    (
        'm5Msl+fY5u',
        'Piso compartido',
        'Alquiler y suministros'
    ),
    (
        'b*iheyEd7P',
        'Viaje de verano',
        'Gastos del viaje'
    ),
    (
        '4z&DL#ak6J',
        'Gastos de Lucía',
        'Gastos personales'
    ),
    (
        '0=kGOD%Kdi',
        'Gastos de Pablo',
        'Gastos personales'
    ),
    (
        '@nZnLXicaB',
        'Gastos de María',
        'Gastos personales'
    ),
    (
        'Ag8WY1j@zI',
        'Gastos de David',
        'Gastos personales'
    ),
    (
        'RlNQb0prFm',
        'Gastos de Ana',
        'Gastos personales'
    ),
    (
        'bh7!w?y5%y',
        'Gastos de Carlos',
        'Gastos personales'
    ),
    (
        'q1XoY1BaIM',
        'Gastos de Sara',
        'Gastos personales'
    ),
    (
        'cAxYmfsB4H',
        'Gastos de Fernando',
        'Gastos personales'
    ),
    (
        'bQLXjjlAFb',
        'Gastos de Elena',
        'Gastos personales'
    );

INSERT INTO
    usuarios_carteras (usuario_id, cartera_id, rol)
VALUES
    (1, 1, 'Administrador'),
    (2, 1, 'Colaborador'),
    (3, 1, 'Colaborador'),
    (4, 1, 'Solo lectura'),
    (5, 2, 'Administrador'),
    (6, 2, 'Colaborador'),
    (7, 2, 'Colaborador'),
    (1, 3, 'Administrador'),
    (2, 3, 'Colaborador'),
    (1, 4, 'Administrador'),
    (2, 5, 'Administrador'),
    (3, 6, 'Administrador'),
    (4, 7, 'Administrador'),
    (5, 8, 'Administrador'),
    (6, 9, 'Administrador'),
    (7, 10, 'Administrador'),
    (8, 11, 'Administrador'),
    (9, 12, 'Administrador');

INSERT INTO
    categorias (nombre)
VALUES
    ('Alquiler'),
    ('Hipoteca'),
    ('Supermercado'),
    ('Electricidad'),
    ('Agua'),
    ('Internet'),
    ('Transporte'),
    ('Farmacia'),
    ('Gasolina'),
    ('Ocio'),
    ('Restaurante'),
    ('Ropa'),
    ('Alojamiento');

INSERT INTO
    cartera_categorias (cartera_id, categoria_id, esencial)
VALUES
    (1, 1, 1),
    (1, 2, 1),
    (1, 3, 1),
    (1, 4, 1),
    (1, 5, 1),
    (1, 6, 1),
    (1, 7, 1),
    (1, 8, 1),
    (1, 9, 1),
    (1, 10, 1),
    (1, 11, 0),
    (1, 12, 0),
    (1, 13, 0),
    (2, 1, 1),
    (2, 4, 1),
    (2, 5, 1),
    (2, 6, 1),
    (2, 3, 1),
    (3, 13, 0),
    (3, 11, 0),
    (3, 7, 1),
    (3, 10, 0),
    (4, 3, 1),
    (4, 7, 1),
    (4, 8, 1),
    (4, 10, 0),
    (4, 11, 1),
    (4, 12, 0),
    (5, 3, 1),
    (5, 7, 1),
    (5, 8, 1),
    (5, 10, 0),
    (5, 11, 0),
    (5, 12, 0),
    (6, 3, 1),
    (6, 7, 1),
    (6, 8, 1),
    (6, 10, 0),
    (6, 11, 1),
    (6, 12, 0),
    (7, 3, 1),
    (7, 7, 1),
    (7, 8, 1),
    (7, 10, 0),
    (7, 11, 0),
    (7, 12, 0),
    (8, 3, 1),
    (8, 7, 1),
    (8, 8, 1),
    (8, 10, 0),
    (8, 11, 1),
    (8, 12, 0),
    (9, 3, 1),
    (9, 7, 1),
    (9, 8, 1),
    (9, 10, 0),
    (9, 11, 0),
    (9, 12, 0),
    (10, 3, 1),
    (10, 7, 1),
    (10, 8, 1),
    (10, 10, 0),
    (10, 11, 1),
    (10, 12, 0),
    (11, 3, 1),
    (11, 7, 1),
    (11, 8, 1),
    (11, 10, 0),
    (11, 11, 0),
    (11, 12, 0),
    (12, 3, 1),
    (12, 7, 1),
    (12, 8, 1),
    (12, 10, 0),
    (12, 11, 1),
    (12, 12, 0);

INSERT INTO
    movimientos (
        cartera_id,
        usuario_id,
        categoria_id,
        tipo,
        concepto,
        importe,
        fecha
    )
VALUES
    (
        1,
        1,
        2,
        'R',
        'Hipoteca familiar',
        780.00,
        '2026-06-01'
    ),
    (
        2,
        5,
        1,
        'R',
        'Alquiler del piso',
        650.00,
        '2026-06-01'
    ),
    (2, 6, 5, 'R', 'Agua', 28.64, '2026-06-01'),
    (11, 8, 12, 'R', 'Ropa', 51.66, '2026-06-01'),
    (
        2,
        5,
        NULL,
        'I',
        'Aportación al piso',
        267.83,
        '2026-06-02'
    ),
    (
        2,
        6,
        NULL,
        'I',
        'Aportación al piso',
        228.11,
        '2026-06-02'
    ),
    (
        2,
        7,
        NULL,
        'I',
        'Aportación al piso',
        235.42,
        '2026-06-02'
    ),
    (6, 3, 12, 'R', 'Ropa', 25.00, '2026-06-02'),
    (7, 4, 12, 'R', 'Ropa', 109.78, '2026-06-02'),
    (8, 5, 12, 'R', 'Ropa', 114.17, '2026-06-03'),
    (1, 1, 10, 'R', 'Ocio', 29.92, '2026-06-04'),
    (5, 2, 11, 'R', 'Restaurante', 46.03, '2026-06-05'),
    (1, 2, 12, 'R', 'Ropa', 91.17, '2026-06-06'),
    (4, 1, 12, 'R', 'Ropa', 73.96, '2026-06-06'),
    (
        9,
        6,
        3,
        'R',
        'Supermercado',
        129.98,
        '2026-06-06'
    ),
    (5, 2, 11, 'R', 'Restaurante', 21.26, '2026-06-07'),
    (5, 2, 12, 'R', 'Ropa', 71.07, '2026-06-07'),
    (1, 2, 5, 'R', 'Agua', 24.32, '2026-06-08'),
    (10, 7, 8, 'R', 'Farmacia', 21.04, '2026-06-08'),
    (
        12,
        9,
        3,
        'R',
        'Supermercado',
        100.62,
        '2026-06-08'
    ),
    (12, 9, 8, 'R', 'Farmacia', 20.75, '2026-06-08'),
    (1, 1, 4, 'R', 'Electricidad', 75.86, '2026-06-09'),
    (8, 5, 10, 'R', 'Ocio', 10.75, '2026-06-11'),
    (7, 4, 3, 'R', 'Supermercado', 26.22, '2026-06-12'),
    (9, 6, 11, 'R', 'Restaurante', 25.62, '2026-06-12'),
    (
        1,
        2,
        13,
        'R',
        'Alojamiento',
        156.18,
        '2026-06-13'
    ),
    (5, 2, 11, 'R', 'Restaurante', 24.54, '2026-06-18'),
    (8, 5, 12, 'R', 'Ropa', 56.77, '2026-06-19'),
    (11, 8, 10, 'R', 'Ocio', 57.80, '2026-06-21'),
    (7, 4, 7, 'R', 'Transporte', 23.65, '2026-06-22'),
    (8, 5, 7, 'R', 'Transporte', 30.44, '2026-06-22'),
    (
        10,
        7,
        11,
        'R',
        'Restaurante',
        65.28,
        '2026-06-22'
    ),
    (10, 7, 10, 'R', 'Ocio', 58.32, '2026-06-24'),
    (8, 5, NULL, 'I', 'Nómina', 1494.03, '2026-06-25'),
    (11, 8, NULL, 'I', 'Nómina', 1286.96, '2026-06-25'),
    (1, 2, NULL, 'I', 'Nómina', 1584.36, '2026-06-26'),
    (1, 4, NULL, 'I', 'Nómina', 1815.60, '2026-06-26'),
    (2, 5, 6, 'R', 'Internet', 41.69, '2026-06-26'),
    (4, 1, NULL, 'I', 'Nómina', 2026.88, '2026-06-26'),
    (6, 3, NULL, 'I', 'Nómina', 1421.44, '2026-06-26'),
    (10, 7, 8, 'R', 'Farmacia', 20.33, '2026-06-26'),
    (
        12,
        9,
        11,
        'R',
        'Restaurante',
        56.90,
        '2026-06-26'
    ),
    (1, 1, NULL, 'I', 'Nómina', 1561.41, '2026-06-27'),
    (4, 1, 11, 'R', 'Restaurante', 44.41, '2026-06-27'),
    (7, 4, NULL, 'I', 'Nómina', 2156.80, '2026-06-27'),
    (9, 6, NULL, 'I', 'Nómina', 1467.07, '2026-06-27'),
    (1, 3, NULL, 'I', 'Nómina', 1955.05, '2026-06-28'),
    (5, 2, NULL, 'I', 'Nómina', 1227.90, '2026-06-28'),
    (10, 7, NULL, 'I', 'Nómina', 1586.93, '2026-06-28'),
    (12, 9, NULL, 'I', 'Nómina', 2161.70, '2026-06-28'),
    (11, 8, 10, 'R', 'Ocio', 51.36, '2026-06-29'),
    (
        12,
        9,
        3,
        'R',
        'Supermercado',
        125.52,
        '2026-06-29'
    ),
    (4, 1, 11, 'R', 'Restaurante', 41.82, '2026-06-30'),
    (6, 3, 7, 'R', 'Transporte', 59.52, '2026-06-30'),
    (
        1,
        1,
        2,
        'R',
        'Hipoteca familiar',
        780.00,
        '2026-07-01'
    ),
    (
        2,
        5,
        1,
        'R',
        'Alquiler del piso',
        650.00,
        '2026-07-01'
    ),
    (2, 6, 3, 'R', 'Supermercado', 45.55, '2026-07-01'),
    (7, 4, 10, 'R', 'Ocio', 58.96, '2026-07-01'),
    (10, 7, 8, 'R', 'Farmacia', 34.00, '2026-07-01'),
    (
        2,
        5,
        NULL,
        'I',
        'Aportación al piso',
        204.69,
        '2026-07-02'
    ),
    (
        2,
        6,
        NULL,
        'I',
        'Aportación al piso',
        262.92,
        '2026-07-02'
    ),
    (
        2,
        7,
        NULL,
        'I',
        'Aportación al piso',
        244.65,
        '2026-07-02'
    ),
    (9, 6, 7, 'R', 'Transporte', 51.93, '2026-07-03'),
    (7, 4, 12, 'R', 'Ropa', 37.39, '2026-07-04'),
    (8, 5, 7, 'R', 'Transporte', 12.27, '2026-07-04'),
    (8, 5, 12, 'R', 'Ropa', 110.49, '2026-07-05'),
    (12, 9, 7, 'R', 'Transporte', 48.60, '2026-07-05'),
    (1, 2, 10, 'R', 'Ocio', 11.14, '2026-07-06'),
    (
        2,
        7,
        3,
        'R',
        'Supermercado',
        107.13,
        '2026-07-06'
    ),
    (4, 1, 8, 'R', 'Farmacia', 25.05, '2026-07-07'),
    (5, 2, 7, 'R', 'Transporte', 20.91, '2026-07-07'),
    (11, 8, 10, 'R', 'Ocio', 55.61, '2026-07-08'),
    (11, 8, 10, 'R', 'Ocio', 43.57, '2026-07-11'),
    (1, 1, 6, 'R', 'Internet', 31.04, '2026-07-14'),
    (6, 3, 10, 'R', 'Ocio', 34.79, '2026-07-14'),
    (
        11,
        8,
        3,
        'R',
        'Supermercado',
        117.26,
        '2026-07-14'
    ),
    (6, 3, 3, 'R', 'Supermercado', 62.59, '2026-07-15'),
    (7, 4, 3, 'R', 'Supermercado', 69.80, '2026-07-16'),
    (4, 1, 7, 'R', 'Transporte', 58.42, '2026-07-17'),
    (7, 4, 10, 'R', 'Ocio', 37.62, '2026-07-18'),
    (10, 7, 8, 'R', 'Farmacia', 28.70, '2026-07-19'),
    (11, 8, 12, 'R', 'Ropa', 32.04, '2026-07-21'),
    (9, 6, 8, 'R', 'Farmacia', 17.03, '2026-07-24'),
    (
        12,
        9,
        11,
        'R',
        'Restaurante',
        19.60,
        '2026-07-24'
    ),
    (1, 4, NULL, 'I', 'Nómina', 1922.16, '2026-07-25'),
    (8, 5, 12, 'R', 'Ropa', 65.15, '2026-07-25'),
    (1, 3, NULL, 'I', 'Nómina', 1222.78, '2026-07-26'),
    (7, 4, NULL, 'I', 'Nómina', 1558.64, '2026-07-26'),
    (8, 5, NULL, 'I', 'Nómina', 2157.11, '2026-07-26'),
    (10, 7, NULL, 'I', 'Nómina', 2273.67, '2026-07-26'),
    (12, 9, NULL, 'I', 'Nómina', 2055.94, '2026-07-26'),
    (12, 9, 8, 'R', 'Farmacia', 36.78, '2026-07-26'),
    (2, 7, 4, 'R', 'Electricidad', 53.86, '2026-07-27'),
    (4, 1, NULL, 'I', 'Nómina', 1871.97, '2026-07-27'),
    (5, 2, NULL, 'I', 'Nómina', 1479.19, '2026-07-27'),
    (9, 6, NULL, 'I', 'Nómina', 1780.81, '2026-07-27'),
    (11, 8, NULL, 'I', 'Nómina', 1229.22, '2026-07-27'),
    (1, 1, NULL, 'I', 'Nómina', 1162.25, '2026-07-28'),
    (1, 2, NULL, 'I', 'Nómina', 1182.68, '2026-07-28'),
    (1, 4, 6, 'R', 'Internet', 38.39, '2026-07-28'),
    (4, 1, 10, 'R', 'Ocio', 57.65, '2026-07-28'),
    (4, 1, 11, 'R', 'Restaurante', 24.08, '2026-07-28'),
    (6, 3, NULL, 'I', 'Nómina', 1361.34, '2026-07-28'),
    (5, 2, 8, 'R', 'Farmacia', 26.11, '2026-07-29'),
    (1, 1, 12, 'R', 'Ropa', 44.42, '2026-07-30'),
    (
        1,
        1,
        2,
        'R',
        'Hipoteca familiar',
        780.00,
        '2026-08-01'
    ),
    (
        2,
        5,
        1,
        'R',
        'Alquiler del piso',
        650.00,
        '2026-08-01'
    ),
    (4, 1, 3, 'R', 'Supermercado', 94.60, '2026-08-01'),
    (
        2,
        5,
        NULL,
        'I',
        'Aportación al piso',
        222.65,
        '2026-08-02'
    ),
    (
        2,
        6,
        NULL,
        'I',
        'Aportación al piso',
        277.86,
        '2026-08-02'
    ),
    (
        2,
        7,
        NULL,
        'I',
        'Aportación al piso',
        253.97,
        '2026-08-02'
    ),
    (1, 2, 8, 'R', 'Farmacia', 39.98, '2026-08-03'),
    (
        2,
        7,
        3,
        'R',
        'Supermercado',
        129.22,
        '2026-08-03'
    ),
    (
        10,
        7,
        11,
        'R',
        'Restaurante',
        22.28,
        '2026-08-03'
    ),
    (12, 9, 7, 'R', 'Transporte', 51.10, '2026-08-03'),
    (7, 4, 12, 'R', 'Ropa', 54.45, '2026-08-04'),
    (8, 5, 3, 'R', 'Supermercado', 66.02, '2026-08-05'),
    (8, 5, 3, 'R', 'Supermercado', 66.78, '2026-08-05'),
    (9, 6, 8, 'R', 'Farmacia', 18.65, '2026-08-05'),
    (
        11,
        8,
        3,
        'R',
        'Supermercado',
        59.90,
        '2026-08-05'
    ),
    (7, 4, 11, 'R', 'Restaurante', 14.93, '2026-08-07'),
    (8, 5, 10, 'R', 'Ocio', 31.70, '2026-08-07'),
    (5, 2, 7, 'R', 'Transporte', 46.33, '2026-08-09'),
    (1, 4, 4, 'R', 'Electricidad', 44.71, '2026-08-10'),
    (10, 7, 10, 'R', 'Ocio', 53.81, '2026-08-10'),
    (1, 1, 3, 'R', 'Supermercado', 79.60, '2026-08-12'),
    (7, 4, 7, 'R', 'Transporte', 22.83, '2026-08-13'),
    (
        10,
        7,
        11,
        'R',
        'Restaurante',
        33.36,
        '2026-08-13'
    ),
    (2, 7, 3, 'R', 'Supermercado', 69.62, '2026-08-15'),
    (6, 3, 7, 'R', 'Transporte', 19.06, '2026-08-15'),
    (4, 1, 11, 'R', 'Restaurante', 68.23, '2026-08-17'),
    (9, 6, 11, 'R', 'Restaurante', 30.87, '2026-08-18'),
    (4, 1, 10, 'R', 'Ocio', 36.29, '2026-08-19'),
    (
        10,
        7,
        11,
        'R',
        'Restaurante',
        20.98,
        '2026-08-19'
    ),
    (
        12,
        9,
        11,
        'R',
        'Restaurante',
        15.07,
        '2026-08-19'
    ),
    (8, 5, 12, 'R', 'Ropa', 27.08, '2026-08-20'),
    (1, 1, 7, 'R', 'Transporte', 11.06, '2026-08-21'),
    (1, 3, 5, 'R', 'Agua', 25.56, '2026-08-22'),
    (4, 1, 3, 'R', 'Supermercado', 81.47, '2026-08-23'),
    (12, 9, 8, 'R', 'Farmacia', 14.45, '2026-08-23'),
    (9, 6, 7, 'R', 'Transporte', 32.22, '2026-08-24'),
    (
        11,
        8,
        3,
        'R',
        'Supermercado',
        79.22,
        '2026-08-24'
    ),
    (4, 1, NULL, 'I', 'Nómina', 1693.30, '2026-08-25'),
    (7, 4, NULL, 'I', 'Nómina', 1337.72, '2026-08-25'),
    (11, 8, 7, 'R', 'Transporte', 55.61, '2026-08-25'),
    (1, 1, NULL, 'I', 'Nómina', 1210.16, '2026-08-26'),
    (1, 2, NULL, 'I', 'Nómina', 1001.41, '2026-08-26'),
    (1, 4, NULL, 'I', 'Nómina', 1622.63, '2026-08-26'),
    (5, 2, NULL, 'I', 'Nómina', 2265.05, '2026-08-26'),
    (8, 5, NULL, 'I', 'Nómina', 2374.58, '2026-08-26'),
    (10, 7, NULL, 'I', 'Nómina', 1665.10, '2026-08-26'),
    (1, 3, NULL, 'I', 'Nómina', 1880.03, '2026-08-27'),
    (5, 2, 10, 'R', 'Ocio', 13.04, '2026-08-27'),
    (6, 3, NULL, 'I', 'Nómina', 1452.10, '2026-08-27'),
    (9, 6, 8, 'R', 'Farmacia', 10.37, '2026-08-27'),
    (12, 9, NULL, 'I', 'Nómina', 2391.74, '2026-08-27'),
    (12, 9, 7, 'R', 'Transporte', 10.07, '2026-08-27'),
    (6, 3, 12, 'R', 'Ropa', 88.61, '2026-08-28'),
    (9, 6, NULL, 'I', 'Nómina', 2162.70, '2026-08-28'),
    (11, 8, NULL, 'I', 'Nómina', 1445.24, '2026-08-28'),
    (1, 3, 10, 'R', 'Ocio', 46.32, '2026-08-29'),
    (7, 4, 8, 'R', 'Farmacia', 13.78, '2026-08-29'),
    (11, 8, 8, 'R', 'Farmacia', 14.59, '2026-08-29'),
    (
        1,
        1,
        2,
        'R',
        'Hipoteca familiar',
        780.00,
        '2026-09-01'
    ),
    (
        1,
        4,
        13,
        'R',
        'Alojamiento',
        113.08,
        '2026-09-01'
    ),
    (
        2,
        5,
        1,
        'R',
        'Alquiler del piso',
        650.00,
        '2026-09-01'
    ),
    (
        2,
        5,
        NULL,
        'I',
        'Aportación al piso',
        245.35,
        '2026-09-02'
    ),
    (
        2,
        6,
        NULL,
        'I',
        'Aportación al piso',
        262.55,
        '2026-09-02'
    ),
    (
        2,
        7,
        NULL,
        'I',
        'Aportación al piso',
        291.00,
        '2026-09-02'
    ),
    (9, 6, 10, 'R', 'Ocio', 53.51, '2026-09-03'),
    (10, 7, 8, 'R', 'Farmacia', 32.58, '2026-09-03'),
    (4, 1, 10, 'R', 'Ocio', 35.30, '2026-09-04'),
    (6, 3, 7, 'R', 'Transporte', 40.24, '2026-09-04'),
    (7, 4, 11, 'R', 'Restaurante', 61.09, '2026-09-04'),
    (9, 6, 12, 'R', 'Ropa', 53.77, '2026-09-04'),
    (8, 5, 11, 'R', 'Restaurante', 59.28, '2026-09-05'),
    (7, 4, 3, 'R', 'Supermercado', 69.44, '2026-09-06'),
    (11, 8, 8, 'R', 'Farmacia', 8.80, '2026-09-06'),
    (2, 6, 6, 'R', 'Internet', 34.90, '2026-09-07'),
    (12, 9, 8, 'R', 'Farmacia', 5.67, '2026-09-07'),
    (8, 5, 8, 'R', 'Farmacia', 30.70, '2026-09-08'),
    (11, 8, 8, 'R', 'Farmacia', 12.61, '2026-09-08'),
    (6, 3, 11, 'R', 'Restaurante', 57.96, '2026-09-11'),
    (2, 5, 4, 'R', 'Electricidad', 56.96, '2026-09-13'),
    (4, 1, 10, 'R', 'Ocio', 14.60, '2026-09-14'),
    (4, 1, 10, 'R', 'Ocio', 22.00, '2026-09-16'),
    (1, 1, 11, 'R', 'Restaurante', 42.08, '2026-09-17'),
    (
        12,
        9,
        11,
        'R',
        'Restaurante',
        43.52,
        '2026-09-17'
    ),
    (10, 7, 10, 'R', 'Ocio', 11.33, '2026-09-18'),
    (5, 2, 3, 'R', 'Supermercado', 36.05, '2026-09-19'),
    (9, 6, 11, 'R', 'Restaurante', 16.82, '2026-09-19'),
    (
        10,
        7,
        3,
        'R',
        'Supermercado',
        87.58,
        '2026-09-19'
    ),
    (1, 1, 12, 'R', 'Ropa', 23.42, '2026-09-21'),
    (7, 4, 12, 'R', 'Ropa', 61.66, '2026-09-21'),
    (10, 7, 8, 'R', 'Farmacia', 38.82, '2026-09-21'),
    (7, 4, 3, 'R', 'Supermercado', 88.18, '2026-09-22'),
    (8, 5, 8, 'R', 'Farmacia', 27.39, '2026-09-22'),
    (12, 9, 10, 'R', 'Ocio', 18.04, '2026-09-22'),
    (1, 4, 8, 'R', 'Farmacia', 37.70, '2026-09-23'),
    (
        6,
        3,
        3,
        'R',
        'Supermercado',
        117.20,
        '2026-09-23'
    );

INSERT INTO
    movimientos (
        cartera_id,
        usuario_id,
        categoria_id,
        tipo,
        concepto,
        importe,
        fecha
    )
VALUES
    (
        1,
        3,
        4,
        'R',
        'Electricidad',
        101.59,
        '2026-09-24'
    ),
    (8, 5, 10, 'R', 'Ocio', 26.93, '2026-09-24'),
    (12, 9, 10, 'R', 'Ocio', 12.31, '2026-09-24'),
    (1, 1, NULL, 'I', 'Nómina', 1420.61, '2026-09-25'),
    (1, 3, NULL, 'I', 'Nómina', 1938.66, '2026-09-25'),
    (1, 4, NULL, 'I', 'Nómina', 1849.82, '2026-09-25'),
    (
        2,
        7,
        4,
        'R',
        'Electricidad',
        100.63,
        '2026-09-26'
    ),
    (5, 2, NULL, 'I', 'Nómina', 2329.43, '2026-09-26'),
    (5, 2, 10, 'R', 'Ocio', 40.66, '2026-09-26'),
    (9, 6, NULL, 'I', 'Nómina', 2110.78, '2026-09-26'),
    (10, 7, NULL, 'I', 'Nómina', 2174.22, '2026-09-26'),
    (1, 4, 12, 'R', 'Ropa', 61.25, '2026-09-27'),
    (6, 3, NULL, 'I', 'Nómina', 1631.48, '2026-09-27'),
    (1, 2, NULL, 'I', 'Nómina', 1858.21, '2026-09-28'),
    (4, 1, NULL, 'I', 'Nómina', 1400.13, '2026-09-28'),
    (7, 4, NULL, 'I', 'Nómina', 1609.02, '2026-09-28'),
    (8, 5, NULL, 'I', 'Nómina', 2001.47, '2026-09-28'),
    (11, 8, NULL, 'I', 'Nómina', 1750.51, '2026-09-28'),
    (12, 9, NULL, 'I', 'Nómina', 1833.54, '2026-09-28'),
    (
        1,
        1,
        2,
        'R',
        'Hipoteca familiar',
        780.00,
        '2026-10-01'
    ),
    (
        2,
        5,
        1,
        'R',
        'Alquiler del piso',
        650.00,
        '2026-10-01'
    ),
    (2, 6, 3, 'R', 'Supermercado', 81.06, '2026-10-01'),
    (4, 1, 7, 'R', 'Transporte', 45.11, '2026-10-01'),
    (
        2,
        5,
        NULL,
        'I',
        'Aportación al piso',
        298.05,
        '2026-10-02'
    ),
    (
        2,
        6,
        NULL,
        'I',
        'Aportación al piso',
        297.74,
        '2026-10-02'
    ),
    (
        2,
        7,
        NULL,
        'I',
        'Aportación al piso',
        253.70,
        '2026-10-02'
    ),
    (7, 4, 11, 'R', 'Restaurante', 47.45, '2026-10-02'),
    (
        10,
        7,
        3,
        'R',
        'Supermercado',
        128.39,
        '2026-10-03'
    ),
    (
        10,
        7,
        3,
        'R',
        'Supermercado',
        97.92,
        '2026-10-05'
    ),
    (
        11,
        8,
        11,
        'R',
        'Restaurante',
        24.99,
        '2026-10-06'
    ),
    (1, 4, 8, 'R', 'Farmacia', 28.31, '2026-10-07'),
    (8, 5, 11, 'R', 'Restaurante', 52.54, '2026-10-07'),
    (9, 6, 3, 'R', 'Supermercado', 33.75, '2026-10-07'),
    (1, 4, 8, 'R', 'Farmacia', 22.44, '2026-10-08'),
    (4, 1, 3, 'R', 'Supermercado', 47.32, '2026-10-08'),
    (8, 5, 12, 'R', 'Ropa', 44.26, '2026-10-08'),
    (10, 7, 10, 'R', 'Ocio', 20.76, '2026-10-08'),
    (6, 3, 8, 'R', 'Farmacia', 33.17, '2026-10-09'),
    (8, 5, 11, 'R', 'Restaurante', 61.10, '2026-10-09'),
    (
        11,
        8,
        11,
        'R',
        'Restaurante',
        39.81,
        '2026-10-09'
    ),
    (
        4,
        1,
        3,
        'R',
        'Supermercado',
        104.01,
        '2026-10-11'
    ),
    (2, 7, 6, 'R', 'Internet', 42.84, '2026-10-12'),
    (7, 4, 10, 'R', 'Ocio', 57.15, '2026-10-14'),
    (
        12,
        9,
        3,
        'R',
        'Supermercado',
        87.49,
        '2026-10-17'
    ),
    (2, 5, 4, 'R', 'Electricidad', 70.86, '2026-10-18'),
    (6, 3, 11, 'R', 'Restaurante', 23.07, '2026-10-19'),
    (7, 4, 8, 'R', 'Farmacia', 23.44, '2026-10-20'),
    (
        10,
        7,
        3,
        'R',
        'Supermercado',
        110.77,
        '2026-10-21'
    ),
    (1, 3, 3, 'R', 'Supermercado', 59.62, '2026-10-22'),
    (5, 2, 8, 'R', 'Farmacia', 22.60, '2026-10-22'),
    (9, 6, 12, 'R', 'Ropa', 78.39, '2026-10-23'),
    (6, 3, 8, 'R', 'Farmacia', 36.90, '2026-10-24'),
    (8, 5, 8, 'R', 'Farmacia', 26.34, '2026-10-24'),
    (1, 1, NULL, 'I', 'Nómina', 932.77, '2026-10-25'),
    (1, 3, NULL, 'I', 'Nómina', 1953.14, '2026-10-25'),
    (1, 2, 12, 'R', 'Ropa', 69.43, '2026-10-25'),
    (
        1,
        4,
        13,
        'R',
        'Alojamiento',
        172.52,
        '2026-10-25'
    ),
    (4, 1, NULL, 'I', 'Nómina', 1429.74, '2026-10-25'),
    (5, 2, 12, 'R', 'Ropa', 68.10, '2026-10-25'),
    (9, 6, 8, 'R', 'Farmacia', 22.32, '2026-10-25'),
    (1, 2, NULL, 'I', 'Nómina', 1429.05, '2026-10-26'),
    (7, 4, NULL, 'I', 'Nómina', 1663.08, '2026-10-26'),
    (5, 2, NULL, 'I', 'Nómina', 2018.86, '2026-10-27'),
    (6, 3, 12, 'R', 'Ropa', 96.69, '2026-10-27'),
    (8, 5, NULL, 'I', 'Nómina', 1777.32, '2026-10-27'),
    (10, 7, NULL, 'I', 'Nómina', 1601.43, '2026-10-27'),
    (12, 9, 10, 'R', 'Ocio', 16.19, '2026-10-27'),
    (1, 4, NULL, 'I', 'Nómina', 1446.98, '2026-10-28'),
    (6, 3, NULL, 'I', 'Nómina', 2250.75, '2026-10-28'),
    (9, 6, NULL, 'I', 'Nómina', 1881.56, '2026-10-28'),
    (11, 8, NULL, 'I', 'Nómina', 1920.03, '2026-10-28'),
    (12, 9, NULL, 'I', 'Nómina', 1309.13, '2026-10-28'),
    (11, 8, 8, 'R', 'Farmacia', 19.09, '2026-10-30'),
    (11, 8, 8, 'R', 'Farmacia', 26.94, '2026-10-31'),
    (
        1,
        1,
        2,
        'R',
        'Hipoteca familiar',
        780.00,
        '2026-11-01'
    ),
    (
        2,
        5,
        1,
        'R',
        'Alquiler del piso',
        650.00,
        '2026-11-01'
    ),
    (
        1,
        3,
        3,
        'R',
        'Supermercado',
        125.38,
        '2026-11-02'
    ),
    (
        2,
        5,
        NULL,
        'I',
        'Aportación al piso',
        221.83,
        '2026-11-02'
    ),
    (
        2,
        6,
        NULL,
        'I',
        'Aportación al piso',
        286.75,
        '2026-11-02'
    ),
    (
        2,
        7,
        NULL,
        'I',
        'Aportación al piso',
        242.89,
        '2026-11-02'
    ),
    (8, 5, 12, 'R', 'Ropa', 19.15, '2026-11-02'),
    (6, 3, 7, 'R', 'Transporte', 46.13, '2026-11-03'),
    (11, 8, 12, 'R', 'Ropa', 72.47, '2026-11-03'),
    (12, 9, 10, 'R', 'Ocio', 42.69, '2026-11-03'),
    (1, 3, 4, 'R', 'Electricidad', 97.53, '2026-11-04'),
    (8, 5, 3, 'R', 'Supermercado', 96.69, '2026-11-04'),
    (9, 6, 8, 'R', 'Farmacia', 17.82, '2026-11-04'),
    (
        11,
        8,
        3,
        'R',
        'Supermercado',
        50.00,
        '2026-11-05'
    ),
    (12, 9, 8, 'R', 'Farmacia', 7.60, '2026-11-05'),
    (1, 4, 10, 'R', 'Ocio', 22.31, '2026-11-07'),
    (4, 1, 11, 'R', 'Restaurante', 26.53, '2026-11-07'),
    (5, 2, 11, 'R', 'Restaurante', 39.91, '2026-11-07'),
    (12, 9, 10, 'R', 'Ocio', 11.95, '2026-11-10'),
    (6, 3, 10, 'R', 'Ocio', 47.79, '2026-11-13'),
    (11, 8, 10, 'R', 'Ocio', 52.85, '2026-11-13'),
    (4, 1, 12, 'R', 'Ropa', 70.69, '2026-11-14'),
    (8, 5, 3, 'R', 'Supermercado', 56.16, '2026-11-14'),
    (1, 4, 9, 'R', 'Gasolina', 63.16, '2026-11-16'),
    (10, 7, 8, 'R', 'Farmacia', 28.53, '2026-11-16'),
    (2, 6, 5, 'R', 'Agua', 19.46, '2026-11-17'),
    (4, 1, 11, 'R', 'Restaurante', 19.12, '2026-11-17'),
    (4, 1, 10, 'R', 'Ocio', 13.45, '2026-11-24'),
    (7, 4, 8, 'R', 'Farmacia', 28.23, '2026-11-24'),
    (9, 6, 7, 'R', 'Transporte', 27.89, '2026-11-24'),
    (10, 7, 10, 'R', 'Ocio', 35.94, '2026-11-24'),
    (1, 4, NULL, 'I', 'Nómina', 1446.11, '2026-11-25'),
    (5, 2, NULL, 'I', 'Nómina', 2199.54, '2026-11-25'),
    (5, 2, 3, 'R', 'Supermercado', 27.80, '2026-11-25'),
    (6, 3, 11, 'R', 'Restaurante', 52.30, '2026-11-25'),
    (7, 4, 8, 'R', 'Farmacia', 5.94, '2026-11-25'),
    (1, 1, NULL, 'I', 'Nómina', 1905.64, '2026-11-26'),
    (1, 3, NULL, 'I', 'Nómina', 1130.88, '2026-11-26'),
    (2, 7, 5, 'R', 'Agua', 25.05, '2026-11-26'),
    (4, 1, NULL, 'I', 'Nómina', 2068.32, '2026-11-26'),
    (6, 3, NULL, 'I', 'Nómina', 2320.55, '2026-11-26'),
    (8, 5, NULL, 'I', 'Nómina', 1427.78, '2026-11-26'),
    (10, 7, 10, 'R', 'Ocio', 26.22, '2026-11-26'),
    (1, 2, NULL, 'I', 'Nómina', 1322.86, '2026-11-27'),
    (
        1,
        3,
        13,
        'R',
        'Alojamiento',
        160.28,
        '2026-11-27'
    ),
    (1, 4, 12, 'R', 'Ropa', 48.64, '2026-11-27'),
    (7, 4, NULL, 'I', 'Nómina', 1574.87, '2026-11-27'),
    (9, 6, NULL, 'I', 'Nómina', 2032.78, '2026-11-27'),
    (10, 7, NULL, 'I', 'Nómina', 1786.81, '2026-11-27'),
    (12, 9, NULL, 'I', 'Nómina', 2356.72, '2026-11-27'),
    (11, 8, NULL, 'I', 'Nómina', 1781.71, '2026-11-28'),
    (5, 2, 11, 'R', 'Restaurante', 47.58, '2026-11-29'),
    (8, 5, 12, 'R', 'Ropa', 111.15, '2026-11-29'),
    (7, 4, 12, 'R', 'Ropa', 43.32, '2026-11-30');