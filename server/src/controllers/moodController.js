// Контроллер для управления записями настроения
import prisma from '../config/database.js';

// Создание новой записи настроения
export const createMoodEntry = async (req, res) => {
  try {
    const { emotion, intensity, note, photoUrl, entryDate, entryTime, tags } = req.body;

    // Валидация обязательных полей
    if (!emotion || !intensity || !entryDate || !entryTime) {
      return res.status(400).json({
        error: 'Эмоция, интенсивность, дата и время обязательны'
      });
    }

    // Валидация интенсивности (1-10)
    if (intensity < 1 || intensity > 10) {
      return res.status(400).json({ error: 'Интенсивность должна быть от 1 до 10' });
    }

    // Создание записи настроения
    const moodEntry = await prisma.moodEntry.create({
      data: {
        userId: req.userId,
        emotion,
        intensity: parseInt(intensity),
        note: note || null,
        photoUrl: photoUrl || null,
        entryDate: new Date(entryDate),
        entryTime: new Date(`1970-01-01T${entryTime}`),
      },
    });

    // Если переданы теги, связываем их с записью
    if (tags && Array.isArray(tags) && tags.length > 0) {
      // Создаем или находим теги
      const tagRecords = await Promise.all(
        tags.map(async (tagName) => {
          return await prisma.tag.upsert({
            where: {
              userId_name: {
                userId: req.userId,
                name: tagName,
              },
            },
            update: {},
            create: {
              userId: req.userId,
              name: tagName,
            },
          });
        })
      );

      // Связываем теги с записью
      await Promise.all(
        tagRecords.map((tag) =>
          prisma.moodTag.create({
            data: {
              moodEntryId: moodEntry.id,
              tagId: tag.id,
            },
          })
        )
      );
    }

    // Получаем созданную запись с тегами
    const moodWithTags = await prisma.moodEntry.findUnique({
      where: { id: moodEntry.id },
      include: {
        tags: {
          include: {
            tag: true,
          },
        },
      },
    });

    res.status(201).json({
      message: 'Запись настроения создана',
      moodEntry: moodWithTags,
    });
  } catch (error) {
    console.error('Ошибка создания записи настроения:', error);
    res.status(500).json({ error: 'Ошибка сервера при создании записи' });
  }
};

// Получение всех записей настроения пользователя
export const getMoodEntries = async (req, res) => {
  try {
    const { startDate, endDate, emotion, limit, offset } = req.query;

    // Формирование условий фильтрации
    const where = {
      userId: req.userId,
    };

    if (startDate) {
      where.entryDate = { gte: new Date(startDate) };
    }

    if (endDate) {
      where.entryDate = {
        ...where.entryDate,
        lte: new Date(endDate)
      };
    }

    if (emotion) {
      where.emotion = emotion;
    }

    // Получение записей с пагинацией
    const moodEntries = await prisma.moodEntry.findMany({
      where,
      include: {
        tags: {
          include: {
            tag: true,
          },
        },
      },
      orderBy: [
        { entryDate: 'desc' },
        { entryTime: 'desc' },
      ],
      take: limit ? parseInt(limit) : 100,
      skip: offset ? parseInt(offset) : 0,
    });

    // Подсчет общего количества записей
    const total = await prisma.moodEntry.count({ where });

    res.status(200).json({
      moodEntries,
      pagination: {
        total,
        limit: limit ? parseInt(limit) : 100,
        offset: offset ? parseInt(offset) : 0,
      },
    });
  } catch (error) {
    console.error('Ошибка получения записей настроения:', error);
    res.status(500).json({ error: 'Ошибка сервера при получении записей' });
  }
};

// Получение одной записи настроения по ID
export const getMoodEntryById = async (req, res) => {
  try {
    const { id } = req.params;

    const moodEntry = await prisma.moodEntry.findFirst({
      where: {
        id,
        userId: req.userId, // Проверка, что запись принадлежит пользователю
      },
      include: {
        tags: {
          include: {
            tag: true,
          },
        },
      },
    });

    if (!moodEntry) {
      return res.status(404).json({ error: 'Запись настроения не найдена' });
    }

    res.status(200).json({ moodEntry });
  } catch (error) {
    console.error('Ошибка получения записи настроения:', error);
    res.status(500).json({ error: 'Ошибка сервера' });
  }
};

// Обновление записи настроения
export const updateMoodEntry = async (req, res) => {
  try {
    const { id } = req.params;
    const { emotion, intensity, note, photoUrl, tags } = req.body;

    // Проверка существования записи и принадлежности пользователю
    const existingEntry = await prisma.moodEntry.findFirst({
      where: { id, userId: req.userId },
    });

    if (!existingEntry) {
      return res.status(404).json({ error: 'Запись настроения не найдена' });
    }

    // Формирование данных для обновления
    const updateData = {};
    if (emotion) updateData.emotion = emotion;
    if (intensity) {
      const intensityValue = parseInt(intensity);
      if (intensityValue < 1 || intensityValue > 10) {
        return res.status(400).json({ error: 'Интенсивность должна быть от 1 до 10' });
      }
      updateData.intensity = intensityValue;
    }
    if (note !== undefined) updateData.note = note;
    if (photoUrl !== undefined) updateData.photoUrl = photoUrl;

    // Обновление записи
    const moodEntry = await prisma.moodEntry.update({
      where: { id },
      data: updateData,
    });

    // Обновление тегов, если они переданы
    if (tags && Array.isArray(tags)) {
      // Удаляем старые связи с тегами
      await prisma.moodTag.deleteMany({
        where: { moodEntryId: id },
      });

      // Создаем новые связи
      if (tags.length > 0) {
        const tagRecords = await Promise.all(
          tags.map(async (tagName) => {
            return await prisma.tag.upsert({
              where: {
                userId_name: {
                  userId: req.userId,
                  name: tagName,
                },
              },
              update: {},
              create: {
                userId: req.userId,
                name: tagName,
              },
            });
          })
        );

        await Promise.all(
          tagRecords.map((tag) =>
            prisma.moodTag.create({
              data: {
                moodEntryId: id,
                tagId: tag.id,
              },
            })
          )
        );
      }
    }

    // Получаем обновленную запись с тегами
    const updatedMood = await prisma.moodEntry.findUnique({
      where: { id },
      include: {
        tags: {
          include: {
            tag: true,
          },
        },
      },
    });

    res.status(200).json({
      message: 'Запись настроения обновлена',
      moodEntry: updatedMood,
    });
  } catch (error) {
    console.error('Ошибка обновления записи настроения:', error);
    res.status(500).json({ error: 'Ошибка сервера при обновлении записи' });
  }
};

// Удаление записи настроения
export const deleteMoodEntry = async (req, res) => {
  try {
    const { id } = req.params;

    // Проверка существования записи и принадлежности пользователю
    const existingEntry = await prisma.moodEntry.findFirst({
      where: { id, userId: req.userId },
    });

    if (!existingEntry) {
      return res.status(404).json({ error: 'Запись настроения не найдена' });
    }

    // Удаление записи (связанные теги удалятся автоматически благодаря CASCADE)
    await prisma.moodEntry.delete({
      where: { id },
    });

    res.status(200).json({ message: 'Запись настроения удалена' });
  } catch (error) {
    console.error('Ошибка удаления записи настроения:', error);
    res.status(500).json({ error: 'Ошибка сервера при удалении записи' });
  }
};
