-- Script PostgreSQL para crear la base de datos en Neon
-- Idéntica a los datos actuales de la aplicación HVAC

-- Crear extensión para generar UUIDs si no existe
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Eliminar tablas si existen (para recrear)
DROP TABLE IF EXISTS appointments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS services CASCADE;
DROP TABLE IF EXISTS clients CASCADE;
DROP TABLE IF EXISTS users CASCADE;

-- Crear tipos ENUM
CREATE TYPE user_role AS ENUM ('admin', 'user');
CREATE TYPE appointment_status AS ENUM ('pendiente', 'en_progreso', 'completada', 'cancelada');

-- Tabla de usuarios
CREATE TABLE users (
    id VARCHAR(50) PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    password TEXT NOT NULL,
    name VARCHAR(255) NOT NULL,
    role user_role NOT NULL DEFAULT 'user',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Tabla de clientes
CREATE TABLE clients (
    id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    phone VARCHAR(50) NOT NULL,
    address TEXT NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Tabla de servicios
CREATE TABLE services (
    id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    price DECIMAL(12,2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Tabla de empleados
CREATE TABLE employees (
    id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    phone VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL,
    position VARCHAR(255) NOT NULL,
    salary DECIMAL(12,2),
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Tabla de citas
CREATE TABLE appointments (
    id VARCHAR(50) PRIMARY KEY,
    client_id VARCHAR(50) NOT NULL REFERENCES clients(id) ON DELETE CASCADE,
    service_id VARCHAR(50) NOT NULL REFERENCES services(id) ON DELETE CASCADE,
    employee_id VARCHAR(50) NOT NULL REFERENCES employees(id) ON DELETE CASCADE,
    date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    status appointment_status DEFAULT 'pendiente',
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Crear índices para optimizar consultas
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_clients_name ON clients(name);
CREATE INDEX idx_clients_phone ON clients(phone);
CREATE INDEX idx_services_name ON services(name);
CREATE INDEX idx_employees_name ON employees(name);
CREATE INDEX idx_employees_active ON employees(is_active);
CREATE INDEX idx_appointments_date ON appointments(date);
CREATE INDEX idx_appointments_client ON appointments(client_id);
CREATE INDEX idx_appointments_service ON appointments(service_id);
CREATE INDEX idx_appointments_employee ON appointments(employee_id);
CREATE INDEX idx_appointments_status ON appointments(status);
CREATE INDEX idx_appointments_datetime ON appointments(date, start_time);

-- Función para actualizar updated_at automáticamente
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Triggers para actualizar updated_at
CREATE TRIGGER update_clients_updated_at BEFORE UPDATE ON clients
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_services_updated_at BEFORE UPDATE ON services
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_employees_updated_at BEFORE UPDATE ON employees
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_appointments_updated_at BEFORE UPDATE ON appointments
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Insertar datos de muestra idénticos a la aplicación actual

-- Usuario administrador
INSERT INTO users (id, email, password, name, role, created_at) VALUES
('1', 'admin@jb.com', 'YWRtaW4xMjNodmFjX3NhbHQ=', 'Jorge Barrios', 'admin', CURRENT_TIMESTAMP);

-- Empleados
INSERT INTO employees (id, name, phone, email, position, salary, is_active, created_at, updated_at) VALUES
('1', 'Juan Pérez', '+1-555-0101', 'juan.perez@jbaires.com', 'Técnico Senior', 1200000.00, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('2', 'Ana Martínez', '+1-555-0102', 'ana.martinez@jbaires.com', 'Técnico Junior', 900000.00, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('3', 'Luis García', '+1-555-0103', 'luis.garcia@jbaires.com', 'Especialista en Refrigeración', 1400000.00, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Clientes
INSERT INTO clients (id, name, phone, address, email, created_at, updated_at) VALUES
('1', 'María González', '+1-555-0123', 'Calle Principal 123, Centro', 'maria.gonzalez@email.com', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('2', 'Carlos Rodríguez', '+1-555-0124', 'Avenida Libertad 456, Norte', 'carlos.rodriguez@email.com', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Servicios
INSERT INTO services (id, name, description, price, created_at, updated_at) VALUES
('1', 'Instalación de Aire Acondicionado', 'Instalación completa de sistema de aire acondicionado incluyendo mano de obra y materiales básicos', 350000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('2', 'Mantenimiento Preventivo A/C', 'Limpieza de filtros, revisión de gas refrigerante, limpieza de condensador y evaporador', 75000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('3', 'Reparación de Nevera', 'Diagnóstico y reparación de fallas en refrigeradores domésticos', 120000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('4', 'Recarga de Gas Refrigerante', 'Recarga de gas refrigerante R410A o R22 según el sistema', 95000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Citas de ejemplo (opcional)
INSERT INTO appointments (id, client_id, service_id, employee_id, date, start_time, end_time, status, notes, created_at, updated_at) VALUES
('1', '1', '1', '1', CURRENT_DATE + INTERVAL '1 day', '09:00', '12:00', 'pendiente', 'Instalación en apartamento nuevo', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('2', '2', '2', '2', CURRENT_DATE + INTERVAL '2 days', '14:00', '16:00', 'pendiente', 'Mantenimiento anual programado', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('3', '1', '4', '3', CURRENT_DATE + INTERVAL '3 days', '10:00', '11:30', 'pendiente', 'Recarga de gas en unidad principal', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Crear vistas útiles para consultas complejas

-- Vista de citas con detalles completos
CREATE VIEW appointments_with_details AS
SELECT 
    a.id,
    a.date,
    a.start_time,
    a.end_time,
    a.status,
    a.notes,
    a.created_at,
    a.updated_at,
    c.name as client_name,
    c.phone as client_phone,
    c.email as client_email,
    c.address as client_address,
    s.name as service_name,
    s.description as service_description,
    s.price as service_price,
    e.name as employee_name,
    e.position as employee_position,
    e.phone as employee_phone,
    e.email as employee_email
FROM appointments a
JOIN clients c ON a.client_id = c.id
JOIN services s ON a.service_id = s.id
JOIN employees e ON a.employee_id = e.id;

-- Vista de estadísticas por empleado
CREATE VIEW employee_stats AS
SELECT 
    e.id,
    e.name,
    e.position,
    e.salary,
    COUNT(a.id) as total_appointments,
    COUNT(CASE WHEN a.status = 'completada' THEN 1 END) as completed_appointments,
    ROUND(
        (COUNT(CASE WHEN a.status = 'completada' THEN 1 END)::DECIMAL / 
         NULLIF(COUNT(a.id), 0)) * 100, 2
    ) as completion_rate,
    COALESCE(SUM(CASE WHEN a.status = 'completada' THEN s.price ELSE 0 END), 0) as total_revenue
FROM employees e
LEFT JOIN appointments a ON e.id = a.employee_id
LEFT JOIN services s ON a.service_id = s.id
WHERE e.is_active = true
GROUP BY e.id, e.name, e.position, e.salary;

-- Vista de ingresos por mes
CREATE VIEW monthly_revenue AS
SELECT 
    DATE_TRUNC('month', a.date) as month,
    COUNT(a.id) as total_appointments,
    COUNT(CASE WHEN a.status = 'completada' THEN 1 END) as completed_appointments,
    SUM(CASE WHEN a.status = 'completada' THEN s.price ELSE 0 END) as revenue
FROM appointments a
JOIN services s ON a.service_id = s.id
GROUP BY DATE_TRUNC('month', a.date)
ORDER BY month DESC;

-- Función para verificar conflictos de horarios
CREATE OR REPLACE FUNCTION check_appointment_conflict(
    p_employee_id VARCHAR(50),
    p_date DATE,
    p_start_time TIME,
    p_end_time TIME,
    p_appointment_id VARCHAR(50) DEFAULT NULL
)
RETURNS BOOLEAN AS $$
DECLARE
    conflict_count INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO conflict_count
    FROM appointments
    WHERE employee_id = p_employee_id
    AND date = p_date
    AND (p_appointment_id IS NULL OR id != p_appointment_id)
    AND (
        (start_time <= p_start_time AND end_time > p_start_time) OR
        (start_time < p_end_time AND end_time >= p_end_time) OR
        (start_time >= p_start_time AND end_time <= p_end_time)
    );
    
    RETURN conflict_count > 0;
END;
$$ LANGUAGE plpgsql;

-- Función para obtener citas por rango de fechas
CREATE OR REPLACE FUNCTION get_appointments_by_date_range(
    start_date DATE,
    end_date DATE
)
RETURNS TABLE (
    id VARCHAR(50),
    client_name VARCHAR(255),
    service_name VARCHAR(255),
    employee_name VARCHAR(255),
    appointment_date DATE,
    start_time TIME,
    end_time TIME,
    status appointment_status,
    service_price DECIMAL(12,2)
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        a.id,
        c.name,
        s.name,
        e.name,
        a.date,
        a.start_time,
        a.end_time,
        a.status,
        s.price
    FROM appointments a
    JOIN clients c ON a.client_id = c.id
    JOIN services s ON a.service_id = s.id
    JOIN employees e ON a.employee_id = e.id
    WHERE a.date BETWEEN start_date AND end_date
    ORDER BY a.date, a.start_time;
END;
$$ LANGUAGE plpgsql;

-- Comentarios para documentación
COMMENT ON TABLE users IS 'Tabla de usuarios del sistema con roles de administrador y usuario';
COMMENT ON TABLE clients IS 'Tabla de clientes con información de contacto';
COMMENT ON TABLE services IS 'Tabla de servicios ofrecidos con precios';
COMMENT ON TABLE employees IS 'Tabla de empleados con información laboral';
COMMENT ON TABLE appointments IS 'Tabla de citas programadas con relaciones a clientes, servicios y empleados';

COMMENT ON VIEW appointments_with_details IS 'Vista que combina información de citas con detalles de cliente, servicio y empleado';
COMMENT ON VIEW employee_stats IS 'Vista con estadísticas de rendimiento por empleado';
COMMENT ON VIEW monthly_revenue IS 'Vista con ingresos agrupados por mes';

COMMENT ON FUNCTION check_appointment_conflict IS 'Función para verificar conflictos de horarios entre citas';
COMMENT ON FUNCTION get_appointments_by_date_range IS 'Función para obtener citas en un rango de fechas específico';

-- Mensaje de confirmación
DO $$
BEGIN
    RAISE NOTICE 'Base de datos creada exitosamente con datos de muestra';
    RAISE NOTICE 'Tablas creadas: users, clients, services, employees, appointments';
    RAISE NOTICE 'Vistas creadas: appointments_with_details, employee_stats, monthly_revenue';
    RAISE NOTICE 'Funciones creadas: check_appointment_conflict, get_appointments_by_date_range';
END $$;