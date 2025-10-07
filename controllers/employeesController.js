const { pool } = require('../config/database');

const getAllEmployees = async (req, res) => {
  try {
    const result = await pool.query('SELECT * FROM employees ORDER BY name');
    res.json(result.rows);
  } catch (error) {
    console.error('Error obteniendo empleados:', error);
    res.status(500).json({ error: 'Error interno del servidor' });
  }
};

const getEmployeeById = async (req, res) => {
  try {
    const { id } = req.params;
    const result = await pool.query('SELECT * FROM employees WHERE id = $1', [id]);
    
    if (result.rows.length === 0) {
      return res.status(404).json({ error: 'Empleado no encontrado' });
    }
    
    res.json(result.rows[0]);
  } catch (error) {
    console.error('Error obteniendo empleado:', error);
    res.status(500).json({ error: 'Error interno del servidor' });
  }
};

const createEmployee = async (req, res) => {
  try {
    const { name, phone, email, position, salary } = req.body;

    if (!name || !phone || !email || !position) {
      return res.status(400).json({ error: 'Nombre, teléfono, email y posición son requeridos' });
    }

    const employeeId = Date.now().toString();

    const result = await pool.query(
      'INSERT INTO employees (id, name, phone, email, position, salary) VALUES ($1, $2, $3, $4, $5, $6) RETURNING *',
      [employeeId, name, phone, email, position, salary || null]
    );

    res.status(201).json(result.rows[0]);
  } catch (error) {
    console.error('Error creando empleado:', error);
    res.status(500).json({ error: 'Error interno del servidor' });
  }
};

const updateEmployee = async (req, res) => {
  try {
    const { id } = req.params;
    const { name, phone, email, position, salary, is_active } = req.body;

    const result = await pool.query(
      'UPDATE employees SET name = $1, phone = $2, email = $3, position = $4, salary = $5, is_active = $6 WHERE id = $7 RETURNING *',
      [name, phone, email, position, salary, is_active, id]
    );

    if (result.rows.length === 0) {
      return res.status(404).json({ error: 'Empleado no encontrado' });
    }

    res.json(result.rows[0]);
  } catch (error) {
    console.error('Error actualizando empleado:', error);
    res.status(500).json({ error: 'Error interno del servidor' });
  }
};

const deleteEmployee = async (req, res) => {
  try {
    const { id } = req.params;

    const result = await pool.query('DELETE FROM employees WHERE id = $1 RETURNING *', [id]);

    if (result.rows.length === 0) {
      return res.status(404).json({ error: 'Empleado no encontrado' });
    }

    res.json({ message: 'Empleado eliminado exitosamente' });
  } catch (error) {
    console.error('Error eliminando empleado:', error);
    res.status(500).json({ error: 'Error interno del servidor' });
  }
};

const getEmployeeStats = async (req, res) => {
  try {
    const result = await pool.query('SELECT * FROM employee_stats ORDER BY total_revenue DESC');
    res.json(result.rows);
  } catch (error) {
    console.error('Error obteniendo estadísticas de empleados:', error);
    res.status(500).json({ error: 'Error interno del servidor' });
  }
};

module.exports = {
  getAllEmployees,
  getEmployeeById,
  createEmployee,
  updateEmployee,
  deleteEmployee,
  getEmployeeStats
};