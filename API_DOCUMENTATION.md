# JB Aires Backend API - Documentación para Frontend

## 🌐 URL Base de la API
https://jbaires-backend.onrender.com


## 🔐 Autenticación

La API utiliza autenticación JWT. Todos los endpoints (excepto auth) requieren un token Bearer en el header.

### Headers requeridos:
```javascript
{
  'Content-Type': 'application/json',
  'Authorization': 'Bearer YOUR_JWT_TOKEN'
}
```

---

## 📋 Endpoints Disponibles

### 🔑 **Autenticación**

#### **POST** `/api/auth/login`
Iniciar sesión y obtener token JWT.

**Request Body:**
```json
{
  "email": "admin@jb.com",
  "password": "admin123hvac"
}
```

**Response (200):**
```json
{
  "message": "Login exitoso",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": "1",
    "email": "admin@jb.com",
    "name": "Jorge Barrios",
    "role": "admin"
  }
}
```

#### **POST** `/api/auth/register`
Registrar nuevo usuario.

**Request Body:**
```json
{
  "email": "nuevo@jbaires.com",
  "password": "password123",
  "name": "Nombre Usuario",
  "role": "user"
}
```

---

### 👥 **Clientes**

#### **GET** `/api/clients`
Obtener todos los clientes.

**Response (200):**
```json
[
  {
    "id": "1",
    "name": "María González",
    "phone": "+1-555-0123",
    "address": "Calle Principal 123, Centro",
    "email": "maria.gonzalez@email.com",
    "created_at": "2024-01-15T10:30:00.000Z",
    "updated_at": "2024-01-15T10:30:00.000Z"
  }
]
```

#### **GET** `/api/clients/:id`
Obtener cliente por ID.

#### **POST** `/api/clients`
Crear nuevo cliente.

**Request Body:**
```json
{
  "name": "Nuevo Cliente",
  "phone": "+1-555-9999",
  "address": "Nueva Dirección 123",
  "email": "nuevo@email.com"
}
```

#### **PUT** `/api/clients/:id`
Actualizar cliente existente.

#### **DELETE** `/api/clients/:id`
Eliminar cliente.

---

### 🛠️ **Servicios**

#### **GET** `/api/services`
Obtener todos los servicios.

**Response (200):**
```json
[
  {
    "id": "1",
    "name": "Instalación de Aire Acondicionado",
    "description": "Instalación completa de sistema de aire acondicionado",
    "price": "350000.00",
    "created_at": "2024-01-15T10:30:00.000Z",
    "updated_at": "2024-01-15T10:30:00.000Z"
  }
]
```

#### **GET** `/api/services/:id`
Obtener servicio por ID.

#### **POST** `/api/services`
Crear nuevo servicio.

**Request Body:**
```json
{
  "name": "Nuevo Servicio",
  "description": "Descripción del servicio",
  "price": 150000.00
}
```

#### **PUT** `/api/services/:id`
Actualizar servicio existente.

#### **DELETE** `/api/services/:id`
Eliminar servicio.

---

### 👷 **Empleados**

#### **GET** `/api/employees`
Obtener todos los empleados.

**Response (200):**
```json
[
  {
    "id": "1",
    "name": "Juan Pérez",
    "phone": "+1-555-0101",
    "email": "juan.perez@jbaires.com",
    "position": "Técnico Senior",
    "salary": "1200000.00",
    "is_active": true,
    "created_at": "2024-01-15T10:30:00.000Z",
    "updated_at": "2024-01-15T10:30:00.000Z"
  }
]
```

#### **GET** `/api/employees/stats`
Obtener estadísticas de empleados.

**Response (200):**
```json
[
  {
    "id": "1",
    "name": "Juan Pérez",
    "position": "Técnico Senior",
    "salary": "1200000.00",
    "total_appointments": 5,
    "completed_appointments": 4,
    "completion_rate": "80.00",
    "total_revenue": "1400000.00"
  }
]
```

#### **GET** `/api/employees/:id`
Obtener empleado por ID.

#### **POST** `/api/employees`
Crear nuevo empleado.

**Request Body:**
```json
{
  "name": "Nuevo Empleado",
  "phone": "+1-555-8888",
  "email": "empleado@jbaires.com",
  "position": "Técnico",
  "salary": 1000000.00
}
```

#### **PUT** `/api/employees/:id`
Actualizar empleado existente.

#### **DELETE** `/api/employees/:id`
Eliminar empleado.

---

### 📅 **Citas**

#### **GET** `/api/appointments`
Obtener todas las citas con detalles completos.

**Response (200):**
```json
[
  {
    "id": "1",
    "date": "2024-01-16",
    "start_time": "09:00:00",
    "end_time": "12:00:00",
    "status": "pendiente",
    "notes": "Instalación en apartamento nuevo",
    "client_name": "María González",
    "client_phone": "+1-555-0123",
    "client_email": "maria.gonzalez@email.com",
    "client_address": "Calle Principal 123, Centro",
    "service_name": "Instalación de Aire Acondicionado",
    "service_description": "Instalación completa de sistema",
    "service_price": "350000.00",
    "employee_name": "Juan Pérez",
    "employee_position": "Técnico Senior",
    "employee_phone": "+1-555-0101",
    "employee_email": "juan.perez@jbaires.com"
  }
]
```

#### **GET** `/api/appointments/:id`
Obtener cita por ID.

#### **GET** `/api/appointments/date-range?start_date=2024-01-01&end_date=2024-01-31`
Obtener citas por rango de fechas.

#### **GET** `/api/appointments/revenue/monthly`
Obtener ingresos mensuales.

**Response (200):**
```json
[
  {
    "month": "2024-01-01T00:00:00.000Z",
    "total_appointments": 10,
    "completed_appointments": 8,
    "revenue": "2800000.00"
  }
]
```

#### **POST** `/api/appointments`
Crear nueva cita.

**Request Body:**
```json
{
  "client_id": "1",
  "service_id": "1",
  "employee_id": "1",
  "date": "2024-01-20",
  "start_time": "09:00",
  "end_time": "12:00",
  "notes": "Notas opcionales"
}
```

#### **PUT** `/api/appointments/:id`
Actualizar cita existente.

**Request Body:**
```json
{
  "client_id": "1",
  "service_id": "1",
  "employee_id": "1",
  "date": "2024-01-20",
  "start_time": "09:00",
  "end_time": "12:00",
  "status": "completada",
  "notes": "Trabajo completado exitosamente"
}
```

#### **DELETE** `/api/appointments/:id`
Eliminar cita.

---

## 🚀 **Ejemplos de Uso en JavaScript**

### **Configuración Base**
```javascript
const API_BASE_URL = 'https://jbaires-backend.onrender.com';

// Función helper para hacer requests
const apiRequest = async (endpoint, options = {}) => {
  const token = localStorage.getItem('authToken');
  
  const config = {
    headers: {
      'Content-Type': 'application/json',
      ...(token && { 'Authorization': `Bearer ${token}` }),
      ...options.headers
    },
    ...options
  };

  const response = await fetch(`${API_BASE_URL}${endpoint}`, config);
  
  if (!response.ok) {
    throw new Error(`HTTP error! status: ${response.status}`);
  }
  
  return response.json();
};
```

### **Login**
```javascript
const login = async (email, password) => {
  try {
    const response = await apiRequest('/api/auth/login', {
      method: 'POST',
      body: JSON.stringify({ email, password })
    });
    
    // Guardar token
    localStorage.setItem('authToken', response.token);
    localStorage.setItem('user', JSON.stringify(response.user));
    
    return response;
  } catch (error) {
    console.error('Error en login:', error);
    throw error;
  }
};
```

### **Obtener Clientes**
```javascript
const getClients = async () => {
  try {
    return await apiRequest('/api/clients');
  } catch (error) {
    console.error('Error obteniendo clientes:', error);
    throw error;
  }
};
```

### **Crear Cliente**
```javascript
const createClient = async (clientData) => {
  try {
    return await apiRequest('/api/clients', {
      method: 'POST',
      body: JSON.stringify(clientData)
    });
  } catch (error) {
    console.error('Error creando cliente:', error);
    throw error;
  }
};
```

### **Crear Cita**
```javascript
const createAppointment = async (appointmentData) => {
  try {
    return await apiRequest('/api/appointments', {
      method: 'POST',
      body: JSON.stringify(appointmentData)
    });
  } catch (error) {
    console.error('Error creando cita:', error);
    throw error;
  }
};
```

---

## 🔧 **Configuración para React/Next.js**

### **Archivo de configuración (config/api.js)**
```javascript
export const API_CONFIG = {
  BASE_URL: 'https://jbaires-backend.onrender.com',
  ENDPOINTS: {
    AUTH: {
      LOGIN: '/api/auth/login',
      REGISTER: '/api/auth/register'
    },
    CLIENTS: '/api/clients',
    SERVICES: '/api/services',
    EMPLOYEES: '/api/employees',
    APPOINTMENTS: '/api/appointments'
  }
};

export const getAuthHeaders = () => {
  const token = localStorage.getItem('authToken');
  return {
    'Content-Type': 'application/json',
    ...(token && { 'Authorization': `Bearer ${token}` })
  };
};
```

### **Hook personalizado para API (hooks/useApi.js)**
```javascript
import { useState, useEffect } from 'react';
import { API_CONFIG, getAuthHeaders } from '../config/api';

export const useApi = (endpoint, options = {}) => {
  const [data, setData] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    const fetchData = async () => {
      try {
        setLoading(true);
        const response = await fetch(`${API_CONFIG.BASE_URL}${endpoint}`, {
          headers: getAuthHeaders(),
          ...options
        });
        
        if (!response.ok) {
          throw new Error(`HTTP error! status: ${response.status}`);
        }
        
        const result = await response.json();
        setData(result);
      } catch (err) {
        setError(err.message);
      } finally {
        setLoading(false);
      }
    };

    fetchData();
  }, [endpoint]);

  return { data, loading, error };
};
```

---

## 🛡️ **Manejo de Errores**

### **Códigos de Estado HTTP**
- `200` - Éxito
- `201` - Creado exitosamente
- `400` - Solicitud incorrecta
- `401` - No autorizado (token inválido/faltante)
- `403` - Prohibido (permisos insuficientes)
- `404` - No encontrado
- `409` - Conflicto (ej: horario ocupado)
- `500` - Error interno del servidor

### **Estructura de Errores**
```json
{
  "error": "Descripción del error"
}
```

---

## 🔍 **Health Check**

#### **GET** `/health`
Verificar estado del servidor.

**Response (200):**
```json
{
  "status": "OK",
  "timestamp": "2024-01-15T10:30:00.000Z",
  "service": "JB Aires Backend API"
}
```

---

## 📝 **Notas Importantes**

1. **Tokens JWT**: Expiran en 24 horas
2. **Rate Limiting**: Máximo 100 requests por 15 minutos por IP
3. **CORS**: Configurado para permitir requests desde cualquier origen
4. **Validación de Conflictos**: Las citas verifican automáticamente conflictos de horarios
5. **Timestamps**: Todos los timestamps están en UTC
6. **IDs**: Se generan automáticamente como strings

---

## 🚀 **URL de Prueba**

Puedes probar que la API esté funcionando visitando:
https://jbaires-backend.onrender.com


Deberías ver la información básica de la API y los endpoints disponibles.