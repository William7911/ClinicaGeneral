-- ====================================
-- CREACIÓN DE LA BASE DE DATOS
-- ====================================
IF DB_ID('ClinicaGeneral') IS NULL
BEGIN
    CREATE DATABASE ClinicaGeneral;
END
GO

USE ClinicaGeneral;
GO

-- ====================================
-- TABLA: Paciente
-- ====================================
IF OBJECT_ID('Paciente', 'U') IS NOT NULL DROP TABLE Paciente;
CREATE TABLE Paciente (
    id_paciente INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    dpi VARCHAR(20) NOT NULL UNIQUE,
    direccion VARCHAR(100) NULL,
    telefono VARCHAR(20) NULL,
    profesion VARCHAR(50) NULL
);

INSERT INTO Paciente (nombre, apellido, dpi, direccion, telefono, profesion) VALUES
('Carlos', 'Ramírez', '1234567890101', 'Zona 1', '5551234', 'Ingeniero'),
('Ana', 'Gómez', '2234567890102', 'Zona 2', '5555678', 'Abogada'),
('Luis', 'Martínez', '3234567890103', 'Zona 3', '5559012', 'Docente'),
('María', 'López', '4234567890104', 'Zona 4', '5553456', 'Contadora'),
('Jorge', 'Pérez', '5234567890105', 'Zona 5', '5557890', 'Médico');

-- ====================================
-- TABLA: Medico
-- ====================================
IF OBJECT_ID('Medico', 'U') IS NOT NULL DROP TABLE Medico;
CREATE TABLE Medico (
    id_medico INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    dpi VARCHAR(20) NOT NULL UNIQUE,
    direccion VARCHAR(100) NULL
);

INSERT INTO Medico (nombre, apellido, dpi, direccion) VALUES
('Juan', 'Méndez', '1111111111111', 'Zona Médica 1'),
('Laura', 'Santos', '2222222222222', 'Zona Médica 2'),
('Pedro', 'García', '3333333333333', 'Zona Médica 3'),
('Elena', 'Ruiz', '4444444444444', 'Zona Médica 4'),
('Mario', 'Torres', '5555555555555', 'Zona Médica 5');

-- ====================================
-- TABLA: EspecialidadMedica
-- ====================================
IF OBJECT_ID('EspecialidadMedica', 'U') IS NOT NULL DROP TABLE EspecialidadMedica;
CREATE TABLE EspecialidadMedica (
    id_especialidad INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    descripcion VARCHAR(200) NULL
);

INSERT INTO EspecialidadMedica (nombre, descripcion) VALUES
('Cardiología', 'Especialidad del corazón'),
('Pediatría', 'Especialidad infantil'),
('Neurología', 'Sistema nervioso'),
('Dermatología', 'Piel y anexos'),
('Oncología', 'Tratamiento del cáncer');

-- ====================================
-- TABLA: MedicoEspecialidad
-- ====================================
IF OBJECT_ID('MedicoEspecialidad', 'U') IS NOT NULL DROP TABLE MedicoEspecialidad;
CREATE TABLE MedicoEspecialidad (
    id_medico INT NOT NULL,
    id_especialidad INT NOT NULL,
    PRIMARY KEY (id_medico, id_especialidad),
    CONSTRAINT FK_MedicoEsp_Medico FOREIGN KEY (id_medico) REFERENCES Medico(id_medico),
    CONSTRAINT FK_MedicoEsp_Especialidad FOREIGN KEY (id_especialidad) REFERENCES EspecialidadMedica(id_especialidad)
);

INSERT INTO MedicoEspecialidad (id_medico, id_especialidad) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5);

-- ====================================
-- TABLA: Enfermedad
-- ====================================
IF OBJECT_ID('Enfermedad', 'U') IS NOT NULL DROP TABLE Enfermedad;
CREATE TABLE Enfermedad (
    id_enfermedad INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    descripcion TEXT NULL
);

INSERT INTO Enfermedad (nombre, descripcion) VALUES
('Hipertensión', 'Presión arterial elevada'),
('Diabetes', 'Nivel alto de glucosa en sangre'),
('Asma', 'Problemas respiratorios'),
('Dermatitis', 'Inflamación de la piel'),
('Migraña', 'Dolor de cabeza intenso');

-- ====================================
-- TABLA: Consulta
-- ====================================
IF OBJECT_ID('Consulta', 'U') IS NOT NULL DROP TABLE Consulta;
CREATE TABLE Consulta (
    id_consulta INT IDENTITY(1,1) PRIMARY KEY,
    fecha DATETIME NOT NULL,
    motivo TEXT NULL,
    id_paciente INT NOT NULL,
    id_medico INT NOT NULL,
    id_enfermedad INT NULL,
    CONSTRAINT FK_Consulta_Paciente FOREIGN KEY (id_paciente) REFERENCES Paciente(id_paciente),
    CONSTRAINT FK_Consulta_Medico FOREIGN KEY (id_medico) REFERENCES Medico(id_medico),
    CONSTRAINT FK_Consulta_Enfermedad FOREIGN KEY (id_enfermedad) REFERENCES Enfermedad(id_enfermedad)
);

INSERT INTO Consulta (fecha, motivo, id_paciente, id_medico, id_enfermedad) VALUES
('2025-01-05', 'Dolor de cabeza', 1, 5, 5),
('2025-01-10', 'Presión alta', 2, 1, 1),
('2025-01-15', 'Dificultad respiratoria', 3, 3, 3),
('2025-01-20', 'Erupción en piel', 4, 4, 4),
('2025-01-25', 'Control de glucosa', 5, 2, 2);

-- ====================================
-- TABLA: Tratamiento
-- ====================================
IF OBJECT_ID('Tratamiento', 'U') IS NOT NULL DROP TABLE Tratamiento;
CREATE TABLE Tratamiento (
    id_tratamiento INT IDENTITY(1,1) PRIMARY KEY,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NULL,
    descripcion TEXT NULL,
    costo DECIMAL(10,2) NULL,
    duracion VARCHAR(20) NULL,
    id_consulta INT NOT NULL,
    id_medico INT NOT NULL,
    CONSTRAINT FK_Tratamiento_Consulta FOREIGN KEY (id_consulta) REFERENCES Consulta(id_consulta),
    CONSTRAINT FK_Tratamiento_Medico FOREIGN KEY (id_medico) REFERENCES Medico(id_medico)
);

INSERT INTO Tratamiento (fecha_inicio, fecha_fin, descripcion, costo, duracion, id_consulta, id_medico) VALUES
('2025-01-06','2025-01-12','Tratamiento para migraña',150, '7 días', 1, 5),
('2025-01-11','2025-01-18','Control presión arterial',200, '8 días', 2, 1),
('2025-01-16','2025-01-22','Terapia respiratoria',180, '7 días', 3, 3),
('2025-01-21','2025-01-28','Tratamiento dermatológico',220, '8 días', 4, 4),
('2025-01-26','2025-02-02','Control de glucosa',210, '8 días', 5, 2);

-- ====================================
-- TABLA: Medicamento
-- ====================================
IF OBJECT_ID('Medicamento', 'U') IS NOT NULL DROP TABLE Medicamento;
CREATE TABLE Medicamento (
    id_medicamento INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    descripcion TEXT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL
);

INSERT INTO Medicamento (nombre, descripcion, precio_unitario) VALUES
('Losartán','Antihipertensivo',50),
('Metformina','Antidiabético',60),
('Salbutamol','Broncodilatador',40),
('Clobetasol','Corticoide tópico',70),
('Sumatriptán','Antimigrañoso',80);

-- ====================================
-- TABLA: TratamientoMedicamento
-- ====================================
IF OBJECT_ID('TratamientoMedicamento', 'U') IS NOT NULL DROP TABLE TratamientoMedicamento;
CREATE TABLE TratamientoMedicamento (
    id_tratamiento INT NOT NULL,
    id_medicamento INT NOT NULL,
    dosis VARCHAR(50) NULL,
    frecuencia VARCHAR(50) NULL,
    PRIMARY KEY (id_tratamiento, id_medicamento),
    CONSTRAINT FK_TM_Tratamiento FOREIGN KEY (id_tratamiento) REFERENCES Tratamiento(id_tratamiento),
    CONSTRAINT FK_TM_Medicamento FOREIGN KEY (id_medicamento) REFERENCES Medicamento(id_medicamento)
);

INSERT INTO TratamientoMedicamento (id_tratamiento, id_medicamento, dosis, frecuencia) VALUES
(1,5,'50mg','Diaria'),
(2,1,'50mg','Diaria'),
(3,3,'2 inhalaciones','Cada 8h'),
(4,4,'Aplicar 2 veces al día','Cada 12h'),
(5,2,'500mg','Diaria');

-- ====================================
-- TABLA: Factura
-- ====================================
IF OBJECT_ID('Factura', 'U') IS NOT NULL DROP TABLE Factura;
CREATE TABLE Factura (
    id_factura INT IDENTITY(1,1) PRIMARY KEY,
    fecha DATETIME NOT NULL,
    monto_total DECIMAL(10,2) NOT NULL,
    forma_pago VARCHAR(20) NULL,
    id_paciente INT NOT NULL,
    CONSTRAINT FK_Factura_Paciente FOREIGN KEY (id_paciente) REFERENCES Paciente(id_paciente)
);

INSERT INTO Factura (fecha, monto_total, forma_pago, id_paciente) VALUES
('2025-01-06',300,'Efectivo',1),
('2025-01-12',400,'Tarjeta',2),
('2025-01-16',350,'Efectivo',3),
('2025-01-22',420,'Tarjeta',4),
('2025-02-02',380,'Efectivo',5);

-- ====================================
-- TABLA: DetalleFactura
-- ====================================
IF OBJECT_ID('DetalleFactura', 'U') IS NOT NULL DROP TABLE DetalleFactura;
CREATE TABLE DetalleFactura (
    id_detalle INT IDENTITY(1,1) PRIMARY KEY,
    id_factura INT NOT NULL,
    concepto VARCHAR(100) NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    CONSTRAINT FK_DetalleFactura_Factura FOREIGN KEY (id_factura) REFERENCES Factura(id_factura)
);

INSERT INTO DetalleFactura (id_factura, concepto, cantidad, precio_unitario) VALUES
(1,'Consulta',1,100),
(1,'Tratamiento',1,200),
(2,'Consulta',1,150),
(2,'Tratamiento',1,250),
(3,'Consulta',1,120),
(3,'Tratamiento',1,230),
(4,'Consulta',1,180),
(4,'Tratamiento',1,240),
(5,'Consulta',1,110),
(5,'Tratamiento',1,270);

-- ====================================
-- CREACIÓN DE LA BASE DE DATOS
-- ====================================
IF DB_ID('ClinicaGeneral') IS NULL
BEGIN
    CREATE DATABASE ClinicaGeneral;
END
GO

USE ClinicaGeneral;
GO

-- ====================================
-- CONSULTAS (REPORTES)
-- ====================================

-- 10) Listar todas las facturas con el paciente
SELECT 
    f.id_factura, f.fecha, f.monto_total, f.forma_pago,
    p.nombre, p.apellido
FROM Factura f
JOIN Paciente p ON f.id_paciente = p.id_paciente;

-- 9) Ver detalle de facturas con sus conceptos
SELECT 
    df.id_detalle, df.concepto, df.cantidad, df.precio_unitario,
    f.id_factura, f.fecha, f.monto_total
FROM DetalleFactura df
JOIN Factura f ON df.id_factura = f.id_factura;

-- 8) Tratamientos realizados por cada médico
SELECT 
    m.nombre AS nombre_medico, m.apellido,
    t.descripcion, t.fecha_inicio, t.fecha_fin, t.costo
FROM Tratamiento t
JOIN Medico m ON t.id_medico = m.id_medico;

-- 7) Medicamentos usados en cada tratamiento
SELECT 
    tm.id_tratamiento, 
    med.nombre AS medicamento, 
    tm.dosis, tm.frecuencia
FROM TratamientoMedicamento tm
JOIN Medicamento med ON tm.id_medicamento = med.id_medicamento;

-- 6) Consultas realizadas por cada paciente
SELECT 
    p.nombre AS paciente, p.apellido,
    c.fecha, c.motivo, e.nombre AS enfermedad
FROM Consulta c
JOIN Paciente p ON c.id_paciente = p.id_paciente
LEFT JOIN Enfermedad e ON c.id_enfermedad = e.id_enfermedad;

-- 5) Consultas atendidas por un médico específico (ej. id=1)
SELECT 
    c.fecha, c.motivo,
    p.nombre AS paciente, p.apellido
FROM Consulta c
JOIN Paciente p ON c.id_paciente = p.id_paciente
WHERE c.id_medico = 1;

-- 4) Ver medicamentos con precios
SELECT 
    m.nombre, m.descripcion, m.precio_unitario
FROM Medicamento m;

-- 3) Ver tratamientos con sus costos
SELECT 
    t.descripcion, t.costo, t.fecha_inicio, t.fecha_fin,
    p.nombre AS paciente, p.apellido
FROM Tratamiento t
JOIN Consulta c ON t.id_consulta = c.id_consulta
JOIN Paciente p ON c.id_paciente = p.id_paciente;

-- 2) Consultas con médico y especialidad
SELECT 
    c.id_consulta, c.fecha, c.motivo,
    m.nombre AS medico, m.apellido,
    em.nombre AS especialidad
FROM Consulta c
JOIN Medico m ON c.id_medico = m.id_medico
JOIN MedicoEspecialidad me ON m.id_medico = me.id_medico
JOIN EspecialidadMedica em ON me.id_especialidad = em.id_especialidad;

-- 1) Historial médico simple (consultas con enfermedad y tratamiento)
SELECT 
    p.nombre AS paciente, p.apellido,
    c.fecha, e.nombre AS enfermedad,
    t.descripcion AS tratamiento
FROM Consulta c
JOIN Paciente p ON c.id_paciente = p.id_paciente
LEFT JOIN Enfermedad e ON c.id_enfermedad = e.id_enfermedad
LEFT JOIN Tratamiento t ON c.id_consulta = t.id_consulta;

-- ====================================
-- TABLAS Y DATOS
-- ====================================
-- (aquí siguen las definiciones de tus tablas e INSERTS tal como ya los tienes)
