const express = require('express');
const { authenticateToken } = require('../middleware/auth');
const {
  getAllAppointments,
  getAppointmentById,
  createAppointment,
  updateAppointment,
  deleteAppointment,
  getAppointmentsByDateRange,
  getMonthlyRevenue
} = require('../controllers/appointmentsController');

const router = express.Router();

// Todas las rutas requieren autenticación
router.use(authenticateToken);

router.get('/', getAllAppointments);
router.get('/revenue/monthly', getMonthlyRevenue);
router.get('/date-range', getAppointmentsByDateRange);
router.get('/:id', getAppointmentById);
router.post('/', createAppointment);
router.put('/:id', updateAppointment);
router.delete('/:id', deleteAppointment);

module.exports = router;