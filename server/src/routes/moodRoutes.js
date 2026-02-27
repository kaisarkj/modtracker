// Маршруты для записей настроения
import express from 'express';
import {
  createMoodEntry,
  getMoodEntries,
  getMoodEntryById,
  updateMoodEntry,
  deleteMoodEntry,
} from '../controllers/moodController.js';
import { authenticateToken } from '../middleware/auth.js';

const router = express.Router();

// Все маршруты требуют аутентификации
router.use(authenticateToken);

// CRUD операции для записей настроения
router.post('/', createMoodEntry);
router.get('/', getMoodEntries);
router.get('/:id', getMoodEntryById);
router.put('/:id', updateMoodEntry);
router.delete('/:id', deleteMoodEntry);

export default router;
