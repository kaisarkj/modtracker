// Контроллер для получения статистики и аналитики настроения
import prisma from '../config/database.js';

// Получение статистики за период
export const getStatistics = async (req, res) => {
  try {
    const { startDate, endDate, period } = req.query;

    // Определение диапазона дат
    let start = startDate ? new Date(startDate) : new Date();
    let end = endDate ? new Date(endDate) : new Date();

    // Если указан период, вычисляем даты автоматически
    if (period) {
      end = new Date();
      switch (period) {
        case 'week':
          start = new Date(end.getTime() - 7 * 24 * 60 * 60 * 1000);
          break;
        case 'month':
          start = new Date(end.getTime() - 30 * 24 * 60 * 60 * 1000);
          break;
        case 'year':
          start = new Date(end.getTime() - 365 * 24 * 60 * 60 * 1000);
          break;
        default:
          start = new Date(end.getTime() - 7 * 24 * 60 * 60 * 1000);
      }
    }

    // Получение записей за период
    const moodEntries = await prisma.moodEntry.findMany({
      where: {
        userId: req.userId,
        entryDate: {
          gte: start,
          lte: end,
        },
      },
      orderBy: {
        entryDate: 'asc',
      },
    });

    // Подсчет статистики по эмоциям
    const emotionStats = {};
    const intensityByEmotion = {};
    const entriesByDate = {};

    moodEntries.forEach((entry) => {
      // Подсчет количества каждой эмоции
      if (!emotionStats[entry.emotion]) {
        emotionStats[entry.emotion] = 0;
        intensityByEmotion[entry.emotion] = [];
      }
      emotionStats[entry.emotion]++;
      intensityByEmotion[entry.emotion].push(entry.intensity);

      // Группировка по датам
      const dateKey = entry.entryDate.toISOString().split('T')[0];
      if (!entriesByDate[dateKey]) {
        entriesByDate[dateKey] = [];
      }
      entriesByDate[dateKey].push(entry);
    });

    // Расчет средней интенсивности для каждой эмоции
    const averageIntensity = {};
    Object.keys(intensityByEmotion).forEach((emotion) => {
      const intensities = intensityByEmotion[emotion];
      averageIntensity[emotion] =
        intensities.reduce((a, b) => a + b, 0) / intensities.length;
    });

    // Расчет средней интенсивности по дням
    const dailyAverages = Object.keys(entriesByDate).map((date) => {
      const entries = entriesByDate[date];
      const avgIntensity =
        entries.reduce((sum, entry) => sum + entry.intensity, 0) / entries.length;
      return {
        date,
        averageIntensity: Math.round(avgIntensity * 10) / 10,
        entriesCount: entries.length,
      };
    });

    // Общая статистика
    const totalEntries = moodEntries.length;
    const overallAverage = totalEntries > 0
      ? moodEntries.reduce((sum, entry) => sum + entry.intensity, 0) / totalEntries
      : 0;

    res.status(200).json({
      period: {
        startDate: start.toISOString().split('T')[0],
        endDate: end.toISOString().split('T')[0],
      },
      totalEntries,
      overallAverageIntensity: Math.round(overallAverage * 10) / 10,
      emotionDistribution: emotionStats,
      averageIntensityByEmotion: averageIntensity,
      dailyAverages,
    });
  } catch (error) {
    console.error('Ошибка получения статистики:', error);
    res.status(500).json({ error: 'Ошибка сервера при получении статистики' });
  }
};

// Получение наиболее часто используемых тегов
export const getTopTags = async (req, res) => {
  try {
    const { limit } = req.query;

    // Получение тегов пользователя с подсчетом использования
    const tags = await prisma.tag.findMany({
      where: {
        userId: req.userId,
      },
      include: {
        _count: {
          select: {
            moodEntries: true,
          },
        },
      },
      orderBy: {
        moodEntries: {
          _count: 'desc',
        },
      },
      take: limit ? parseInt(limit) : 10,
    });

    res.status(200).json({
      tags: tags.map((tag) => ({
        id: tag.id,
        name: tag.name,
        usageCount: tag._count.moodEntries,
      })),
    });
  } catch (error) {
    console.error('Ошибка получения топ тегов:', error);
    res.status(500).json({ error: 'Ошибка сервера при получении тегов' });
  }
};

// Получение паттернов (часто повторяющихся эмоций в определенное время)
export const getPatterns = async (req, res) => {
  try {
    const { days } = req.query;
    const daysBack = days ? parseInt(days) : 30;

    const startDate = new Date();
    startDate.setDate(startDate.getDate() - daysBack);

    const moodEntries = await prisma.moodEntry.findMany({
      where: {
        userId: req.userId,
        entryDate: {
          gte: startDate,
        },
      },
    });

    // Анализ по времени суток (утро, день, вечер, ночь)
    const timePatterns = {
      morning: { emotions: {}, count: 0 },   // 06:00 - 12:00
      afternoon: { emotions: {}, count: 0 }, // 12:00 - 18:00
      evening: { emotions: {}, count: 0 },   // 18:00 - 00:00
      night: { emotions: {}, count: 0 },     // 00:00 - 06:00
    };

    moodEntries.forEach((entry) => {
      const hour = new Date(entry.entryTime).getUTCHours();
      let period;

      if (hour >= 6 && hour < 12) period = 'morning';
      else if (hour >= 12 && hour < 18) period = 'afternoon';
      else if (hour >= 18 && hour < 24) period = 'evening';
      else period = 'night';

      timePatterns[period].count++;
      if (!timePatterns[period].emotions[entry.emotion]) {
        timePatterns[period].emotions[entry.emotion] = 0;
      }
      timePatterns[period].emotions[entry.emotion]++;
    });

    // Анализ по дням недели
    const dayPatterns = {};
    const dayNames = ['sunday', 'monday', 'tuesday', 'wednesday', 'thursday', 'friday', 'saturday'];

    moodEntries.forEach((entry) => {
      const dayIndex = new Date(entry.entryDate).getDay();
      const dayName = dayNames[dayIndex];

      if (!dayPatterns[dayName]) {
        dayPatterns[dayName] = { emotions: {}, count: 0 };
      }

      dayPatterns[dayName].count++;
      if (!dayPatterns[dayName].emotions[entry.emotion]) {
        dayPatterns[dayName].emotions[entry.emotion] = 0;
      }
      dayPatterns[dayName].emotions[entry.emotion]++;
    });

    res.status(200).json({
      analysisWindow: `${daysBack} дней`,
      timeOfDayPatterns: timePatterns,
      dayOfWeekPatterns: dayPatterns,
    });
  } catch (error) {
    console.error('Ошибка получения паттернов:', error);
    res.status(500).json({ error: 'Ошибка сервера при анализе паттернов' });
  }
};
