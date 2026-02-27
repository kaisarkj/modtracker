// Маршруты для статистики и аналитики
import express from 'express';
import {
  getStatistics,
  getTopTags,
  getPatterns,
} from '../controllers/statisticsController.js';
import { authenticateToken } from '../middleware/auth.js';

const router = express.Router();

// Все маршруты требуют аутентификации
router.use(authenticateToken);

// Маршруты статистики
router.get('/', getStatistics);
router.get('/tags', getTopTags);
router.get('/patterns', getPatterns);

export default router;
