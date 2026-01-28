-- Script de inicialización de base de datos
-- Sistema de Inventarios - Oficina de Extensión UDFJC

-- Crear tabla de inventario
CREATE TABLE IF NOT EXISTS inventario (
    id SERIAL PRIMARY KEY,
    
    -- Información de ubicación
    sede VARCHAR(100) NOT NULL,
    dependencia VARCHAR(100) NOT NULL,
    espacio_fisico VARCHAR(100),
    
    -- Clasificación
    grupo_inventario VARCHAR(50),
    nivel_inventario VARCHAR(50),
    
    -- Identificación del bien
    placa VARCHAR(50) UNIQUE NOT NULL,
    elemento VARCHAR(200) NOT NULL,
    tipo_bien VARCHAR(100),
    serie VARCHAR(100),
    
    -- Información temporal y cuantitativa
    fecha_registro DATE,
    cantidad_asignada INTEGER DEFAULT 1,
    valor_con_iva DECIMAL(15,2),
    
    -- Responsable
    documento_funcionario VARCHAR(50),
    nombre_funcionario VARCHAR(200),
    
    -- Información de entrada
    id_entrada VARCHAR(50),
    fecha_entrada DATE,
    consecutivo_entrada VARCHAR(50),
    
    -- Información de salida
    id_salida VARCHAR(50),
    fecha_salida DATE,
    consecutivo_salida VARCHAR(50),
    
    -- Información contable
    valor_libros DECIMAL(15,2),
    cuenta_entrada VARCHAR(50),
    cuenta_salida VARCHAR(50),
    
    -- Metadatos
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Crear tabla de préstamos
CREATE TABLE IF NOT EXISTS prestamos (
    id SERIAL PRIMARY KEY,
    inventario_id INTEGER NOT NULL REFERENCES inventario(id) ON DELETE CASCADE,
    
    -- Información del prestamista
    documento_prestamista VARCHAR(50) NOT NULL,
    nombre_prestamista VARCHAR(200) NOT NULL,
    
    -- Fechas
    fecha_prestamo TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    fecha_devolucion_estimada DATE NOT NULL,
    fecha_devolucion_real TIMESTAMP,
    
    -- Estado y observaciones
    estado VARCHAR(20) DEFAULT 'activo' CHECK (estado IN ('activo', 'devuelto', 'vencido')),
    observaciones TEXT,
    
    -- Metadatos
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Crear índices para mejorar el rendimiento
CREATE INDEX idx_inventario_placa ON inventario(placa);
CREATE INDEX idx_inventario_sede ON inventario(sede);
CREATE INDEX idx_inventario_dependencia ON inventario(dependencia);
CREATE INDEX idx_inventario_tipo_bien ON inventario(tipo_bien);
CREATE INDEX idx_prestamos_estado ON prestamos(estado);
CREATE INDEX idx_prestamos_inventario_id ON prestamos(inventario_id);

-- Crear función para actualizar updated_at automáticamente
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Crear trigger para actualizar updated_at en inventario
CREATE TRIGGER update_inventario_updated_at 
    BEFORE UPDATE ON inventario 
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

-- Insertar datos de ejemplo para testing
INSERT INTO inventario (
    sede, dependencia, espacio_fisico, grupo_inventario, nivel_inventario,
    placa, elemento, tipo_bien, serie, fecha_registro, cantidad_asignada, 
    valor_con_iva, documento_funcionario, nombre_funcionario
) VALUES
    ('Sede Principal', 'Oficina de Extensión', 'Oficina 201', 'Equipos Cómputo', 'Alto',
     'UD-2024-001', 'Portátil Dell Latitude 5420', 'Equipo de Cómputo', 'DL54201234', 
     '2024-01-15', 1, 2500000.00, '1234567890', 'Juan Pérez'),
    
    ('Sede Principal', 'Oficina de Extensión', 'Oficina 201', 'Equipos Cómputo', 'Medio',
     'UD-2024-002', 'Mouse Logitech M720', 'Periférico', 'LM720987', 
     '2024-01-20', 5, 120000.00, '1234567890', 'Juan Pérez'),
    
    ('Sede Principal', 'Oficina de Extensión', 'Sala de Reuniones', 'Equipos Cómputo', 'Alto',
     'UD-2024-003', 'Monitor Samsung 27" 4K', 'Periférico', 'SM27K4567', 
     '2024-02-01', 2, 1500000.00, '0987654321', 'María Gómez'),
    
    ('Sede Principal', 'Oficina de Extensión', 'Oficina 202', 'Equipos Cómputo', 'Alto',
     'UD-2024-004', 'Portátil HP EliteBook 840', 'Equipo de Cómputo', 'HP840XYZ', 
     '2024-02-10', 1, 2800000.00, '1122334455', 'Carlos Rodríguez'),
    
    ('Sede Principal', 'Oficina de Extensión', 'Sala de Reuniones', 'Equipos Cómputo', 'Medio',
     'UD-2024-005', 'Teclado Logitech K380', 'Periférico', 'LK380ABC', 
     '2024-02-15', 3, 180000.00, '0987654321', 'María Gómez');

-- Mensaje de confirmación
DO $$
BEGIN
    RAISE NOTICE 'Base de datos inicializada correctamente';
    RAISE NOTICE 'Tablas creadas: inventario, prestamos';
    RAISE NOTICE 'Datos de ejemplo insertados: 5 registros';
END $$;