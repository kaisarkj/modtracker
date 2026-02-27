// Главный файл сервера MoodTracker Backend
import express from 'express';
import cors from 'cors';
import dotenv from 'dotenv';
import authRoutes from './routes/authRoutes.js';
import moodRoutes from './routes/moodRoutes.js';
import statisticsRoutes from './routes/statisticsRoutes.js';
import reminderRoutes from './routes/reminderRoutes.js';
import prisma from './config/database.js';

// Загрузка переменных окружения
dotenv.config();

const app = express();
const PORT = process.env.PORT || 3000;

// Middleware
// CORS configuration - allows multiple origins for development
const allowedOrigins = [
  process.env.FRONTEND_URL,
  'http://localhost:8080',
  /^http:\/\/localhost:\d+$/,  // Allows any localhost port (for Flutter web dev)
  /^http:\/\/127\.0\.0\.1:\d+$/,  // Allows any 127.0.0.1 port
];

app.use(cors({
  origin: (origin, callback) => {
    // Allow requests with no origin (like mobile apps or curl requests)
    if (!origin) return callback(null, true);

    // Check if origin matches any allowed pattern
    const isAllowed = allowedOrigins.some(allowed => {
      if (typeof allowed === 'string') {
        return allowed === origin || allowed === '*';
      }
      if (allowed instanceof RegExp) {
        return allowed.test(origin);
      }
      return false;
    });

    if (isAllowed) {
      callback(null, true);
    } else {
      callback(new Error('Not allowed by CORS'));
    }
  },
  credentials: true,
}));

app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Логирование запросов в режиме разработки
if (process.env.NODE_ENV === 'development') {
  app.use((req, res, next) => {
    console.log(`${new Date().toISOString()} - ${req.method} ${req.path}`);
    next();
  });
}

// Основной маршрут для проверки работы сервера
app.get('/', (req, res) => {
  res.json({
    message: 'MoodTracker API работает!',
    version: '1.0.0',
    endpoints: {
      auth: '/api/auth',
      moods: '/api/moods',
      statistics: '/api/statistics',
      reminders: '/api/reminders',
    },
  });
});

// Проверка здоровья сервера и подключения к БД
app.get('/health', async (req, res) => {
  try {
    await prisma.$queryRaw`SELECT 1`;
    res.json({
      status: 'ok',
      database: 'connected',
      timestamp: new Date().toISOString(),
    });
  } catch (error) {
    res.status(503).json({
      status: 'error',
      database: 'disconnected',
      error: error.message,
    });
  }
});

// Подключение маршрутов API
app.use('/api/auth', authRoutes);
app.use('/api/moods', moodRoutes);
app.use('/api/statistics', statisticsRoutes);
app.use('/api/reminders', reminderRoutes);

// Обработка несуществующих маршрутов (404)
app.use((req, res) => {
  res.status(404).json({
    error: 'Маршрут не найден',
    path: req.path,
  });
});

// Глобальная обработка ошибок
app.use((err, req, res, next) => {
  console.error('Ошибка сервера:', err);
  res.status(err.status || 500).json({
    error: 'Внутренняя ошибка сервера',
    message: process.env.NODE_ENV === 'development' ? err.message : undefined,
  });
});

// Запуск сервера
app.listen(PORT, () => {
  console.log('='.repeat(50));
  console.log(`🚀 MoodTracker Backend запущен!`);
  console.log(`📡 Сервер работает на порту: ${PORT}`);
  console.log(`🌐 URL: http://localhost:${PORT}`);
  console.log(`🔗 API Docs: http://localhost:${PORT}/`);
  console.log(`⚙️  Режим: ${process.env.NODE_ENV || 'development'}`);
  console.log('='.repeat(50));
});

// Обработка завершения процесса
process.on('SIGINT', async () => {
  console.log('\n⏳ Завершение работы сервера...');
  await prisma.$disconnect();
  console.log('✅ Соединение с БД закрыто');
  process.exit(0);
});

export default app;
