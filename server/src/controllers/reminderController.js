// Контроллер для управления напоминаниями
import prisma from '../config/database.js';

// Создание нового напоминания
export const createReminder = async (req, res) => {
  try {
    const { time, days, isActive } = req.body;

    // Валидация обязательных полей
    if (!time) {
      return res.status(400).json({ error: 'Время напоминания обязательно' });
    }

    // Создание напоминания
    const reminder = await prisma.reminder.create({
      data: {
        userId: req.userId,
        time: new Date(`1970-01-01T${time}`),
        days: days || 'all',
        isActive: isActive !== undefined ? isActive : true,
      },
    });

    res.status(201).json({
      message: 'Напоминание создано',
      reminder,
    });
  } catch (error) {
    console.error('Ошибка создания напоминания:', error);
    res.status(500).json({ error: 'Ошибка сервера при создании напоминания' });
  }
};

// Получение всех напоминаний пользователя
export const getReminders = async (req, res) => {
  try {
    const reminders = await prisma.reminder.findMany({
      where: {
        userId: req.userId,
      },
      orderBy: {
        time: 'asc',
      },
    });

    res.status(200).json({ reminders });
  } catch (error) {
    console.error('Ошибка получения напоминаний:', error);
    res.status(500).json({ error: 'Ошибка сервера при получении напоминаний' });
  }
};

// Обновление напоминания
export const updateReminder = async (req, res) => {
  try {
    const { id } = req.params;
    const { time, days, isActive } = req.body;

    // Проверка существования напоминания и принадлежности пользователю
    const existingReminder = await prisma.reminder.findFirst({
      where: { id, userId: req.userId },
    });

    if (!existingReminder) {
      return res.status(404).json({ error: 'Напоминание не найдено' });
    }

    // Формирование данных для обновления
    const updateData = {};
    if (time) updateData.time = new Date(`1970-01-01T${time}`);
    if (days !== undefined) updateData.days = days;
    if (isActive !== undefined) updateData.isActive = isActive;

    // Обновление напоминания
    const reminder = await prisma.reminder.update({
      where: { id },
      data: updateData,
    });

    res.status(200).json({
      message: 'Напоминание обновлено',
      reminder,
    });
  } catch (error) {
    console.error('Ошибка обновления напоминания:', error);
    res.status(500).json({ error: 'Ошибка сервера при обновлении напоминания' });
  }
};

// Удаление напоминания
export const deleteReminder = async (req, res) => {
  try {
    const { id } = req.params;

    // Проверка существования напоминания и принадлежности пользователю
    const existingReminder = await prisma.reminder.findFirst({
      where: { id, userId: req.userId },
    });

    if (!existingReminder) {
      return res.status(404).json({ error: 'Напоминание не найдено' });
    }

    // Удаление напоминания
    await prisma.reminder.delete({
      where: { id },
    });

    res.status(200).json({ message: 'Напоминание удалено' });
  } catch (error) {
    console.error('Ошибка удаления напоминания:', error);
    res.status(500).json({ error: 'Ошибка сервера при удалении напоминания' });
  }
};
