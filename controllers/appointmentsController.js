const { pool } = require('../config/database');

const getAllAppointments = async (req, res) => {
  try {
    const result = await pool.query('SELECT * FROM appointments_with_details ORDER BY date, start_time');
    res.json(result.rows);
  } catch (error) {
    console.error('Error obteniendo citas:', error);
    res.status(500).json({ error: 'Error interno del servidor' });
  }
};

const getAppointmentById = async (req, res) => {
  try {
    const { id } = req.params;
    const result = await pool.query('SELECT * FROM appointments_with_details WHERE id = $1', [id]);
    
    if (result.rows.length === 0) {
      return res.status(404).json({ error: 'Cita no encontrada' });
    }
    
    res.json(result.rows[0]);
  } catch (error) {
    console.error('Error obteniendo cita:', error);
    res.status(500).json({ error: 'Error interno del servidor' });
  }
};

const createAppointment = async (req, res) => {
  try {
    const { client_id, service_id, employee_id, date, start_time, end_time, notes } = req.body;

    if (!client_id || !service_id || !employee_id || !date || !start_time || !end_time) {
      return res.status(400).json({ error: 'Todos los campos obligatorios son requeridos' });
    }

    // Verificar conflictos de horarios
    const conflictCheck = await pool.query(
      'SELECT check_appointment_conflict($1, $2, $3, $4) as has_conflict',
      [employee_id, date, start_time, end_time]
    );

    if (conflictCheck.rows[0].has_conflict) {
      return res.status(409).json({ error: 'El empleado ya tiene una cita programada en ese horario' });
    }

    const appointmentId = Date.now().toString();

    const result = await pool.query(
      'INSERT INTO appointments (id, client_id, service_id, employee_id, date, start_time, end_time, notes) VALUES ($1, $2, $3, $4, $5, $6, $7, $8) RETURNING *',
      [appointmentId, client_id, service_id, employee_id, date, start_time, end_time, notes]
    );

    res.status(201).json(result.rows[0]);
  } catch (error) {
    console.error('Error creando cita:', error);
    res.status(500).json({ error: 'Error interno del servidor' });
  }
};

const updateAppointment = async (req, res) => {
  try {
    const { id } = req.params;
    const { client_id, service_id, employee_id, date, start_time, end_time, status, notes } = req.body;

    // Verificar conflictos de horarios (excluyendo la cita actual)
    if (employee_id && date && start_time && end_time) {
      const conflictCheck = await pool.query(
        'SELECT check_appointment_conflict($1, $2, $3, $4, $5) as has_conflict',
        [employee_id, date, start_time, end_time, id]
      );

      if (conflictCheck.rows[0].has_conflict) {
        return res.status(409).json({ error: 'El empleado ya tiene una cita programada en ese horario' });
      }
    }

    const result = await pool.query(
      'UPDATE appointments SET client_id = $1, service_id = $2, employee_id = $3, date = $4, start_time = $5, end_time = $6, status = $7, notes = $8 WHERE id = $9 RETURNING *',
      [client_id, service_id, employee_id, date, start_time, end_time, status, notes, id]
    );

    if (result.rows.length === 0) {
      return res.status(404).json({ error: 'Cita no encontrada' });
    }

    res.json(result.rows[0]);
  } catch (error) {
    console.error('Error actualizando cita:', error);
    res.status(500).json({ error: 'Error interno del servidor' });
  }
};

const deleteAppointment = async (req, res) => {
  try {
    const { id } = req.params;

    const result = await pool.query('DELETE FROM appointments WHERE id = $1 RETURNING *', [id]);

    if (result.rows.length === 0) {
      return res.status(404).json({ error: 'Cita no encontrada' });
    }

    res.json({ message: 'Cita eliminada exitosamente' });
  } catch (error) {
    console.error('Error eliminando cita:', error);
    res.status(500).json({ error: 'Error interno del servidor' });
  }
};

const getAppointmentsByDateRange = async (req, res) => {
  try {
    const { start_date, end_date } = req.query;

    if (!start_date || !end_date) {
      return res.status(400).json({ error: 'Fechas de inicio y fin son requeridas' });
    }

    const result = await pool.query(
      'SELECT * FROM get_appointments_by_date_range($1, $2)',
      [start_date, end_date]
    );

    res.json(result.rows);
  } catch (error) {
    console.error('Error obteniendo citas por rango de fechas:', error);
    res.status(500).json({ error: 'Error interno del servidor' });
  }
};

const getMonthlyRevenue = async (req, res) => {
  try {
    const result = await pool.query('SELECT * FROM monthly_revenue ORDER BY month DESC LIMIT 12');
    res.json(result.rows);
  } catch (error) {
    console.error('Error obteniendo ingresos mensuales:', error);
    res.status(500).json({ error: 'Error interno del servidor' });
  }
};

module.exports = {
  getAllAppointments,
  getAppointmentById,
  createAppointment,
  updateAppointment,
  deleteAppointment,
  getAppointmentsByDateRange,
  getMonthlyRevenue
};