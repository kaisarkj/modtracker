// Маршруты для напоминаний
import express from 'express';
import {
  createReminder,
  getReminders,
  updateReminder,
  deleteReminder,
} from '../controllers/reminderController.js';
import { authenticateToken } from '../middleware/auth.js';

const router = express.Router();

// Все маршруты требуют аутентификации
router.use(authenticateToken);

// CRUD операции для напоминаний
router.post('/', createReminder);
router.get('/', getReminders);
router.put('/:id', updateReminder);
router.delete('/:id', deleteReminder);

export default router;
