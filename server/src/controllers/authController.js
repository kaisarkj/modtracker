// Контроллер для аутентификации пользователей
import bcrypt from 'bcrypt';
import prisma from '../config/database.js';
import { generateToken } from '../config/jwt.js';
import crypto from 'crypto';
import { sendResetPasswordEmail } from '../utils/emailService.js';

// Регистрация нового пользователя
export const register = async (req, res) => {
  try {
    const { email, password, name, language } = req.body;

    // Валидация входных данных
    if (!email || !password) {
      return res.status(400).json({ error: 'Email и пароль обязательны' });
    }

    // Проверка существования пользователя
    const existingUser = await prisma.user.findUnique({ where: { email } });
    if (existingUser) {
      return res.status(409).json({ error: 'Пользователь с таким email уже существует' });
    }

    // Хеширование пароля
    const saltRounds = 10;
    const passwordHash = await bcrypt.hash(password, saltRounds);

    // Создание пользователя
    const user = await prisma.user.create({
      data: {
        email,
        passwordHash,
        name: name || null,
        language: language || 'ru',
      },
      select: {
        id: true,
        email: true,
        name: true,
        language: true,
        createdAt: true,
      },
    });

    // Генерация токена
    const token = generateToken(user.id);

    res.status(201).json({
      message: 'Регистрация успешна',
      token,
      user,
    });
  } catch (error) {
    console.error('Ошибка регистрации:', error);
    res.status(500).json({ error: 'Ошибка сервера при регистрации' });
  }
};

// Авторизация пользователя
export const login = async (req, res) => {
  try {
    const { email, password } = req.body;

    // Валидация входных данных
    if (!email || !password) {
      return res.status(400).json({ error: 'Email и пароль обязательны' });
    }

    // Поиск пользователя
    const user = await prisma.user.findUnique({ where: { email } });
    if (!user) {
      return res.status(401).json({ error: 'Неверный email или пароль' });
    }

    // Проверка пароля
    const isPasswordValid = await bcrypt.compare(password, user.passwordHash);
    if (!isPasswordValid) {
      return res.status(401).json({ error: 'Неверный email или пароль' });
    }

    // Генерация токена
    const token = generateToken(user.id);

    res.status(200).json({
      message: 'Авторизация успешна',
      token,
      user: {
        id: user.id,
        email: user.email,
        name: user.name,
        language: user.language,
      },
    });
  } catch (error) {
    console.error('Ошибка авторизации:', error);
    res.status(500).json({ error: 'Ошибка сервера при авторизации' });
  }
};

// Получение информации о текущем пользователе
export const getProfile = async (req, res) => {
  try {
    const user = await prisma.user.findUnique({
      where: { id: req.userId },
      select: {
        id: true,
        email: true,
        name: true,
        language: true,
        createdAt: true,
      },
    });

    if (!user) {
      return res.status(404).json({ error: 'Пользователь не найден' });
    }

    res.status(200).json({ user });
  } catch (error) {
    console.error('Ошибка получения профиля:', error);
    res.status(500).json({ error: 'Ошибка сервера' });
  }
};

// Обновление профиля пользователя
export const updateProfile = async (req, res) => {
  try {
    const { name, language } = req.body;
    const updateData = {};

    if (name !== undefined) updateData.name = name;
    if (language !== undefined) updateData.language = language;

    const user = await prisma.user.update({
      where: { id: req.userId },
      data: updateData,
      select: {
        id: true,
        email: true,
        name: true,
        language: true,
      },
    });

    res.status(200).json({
      message: 'Профиль обновлен',
      user,
    });
  } catch (error) {
    console.error('Ошибка обновления профиля:', error);
    res.status(500).json({ error: 'Ошибка сервера' });
  }
};

// Смена пароля
export const changePassword = async (req, res) => {
  try {
    const { oldPassword, newPassword } = req.body;

    if (!oldPassword || !newPassword) {
      return res.status(400).json({ error: 'Старый и новый пароли обязательны' });
    }

    // Поиск пользователя
    const user = await prisma.user.findUnique({ where: { id: req.userId } });
    if (!user) {
      return res.status(404).json({ error: 'Пользователь не найден' });
    }

    // Проверка старого пароля
    const isPasswordValid = await bcrypt.compare(oldPassword, user.passwordHash);
    if (!isPasswordValid) {
      return res.status(401).json({ error: 'Неверный старый пароль' });
    }

    // Хеширование нового пароля
    const saltRounds = 10;
    const passwordHash = await bcrypt.hash(newPassword, saltRounds);

    // Обновление пароля
    await prisma.user.update({
      where: { id: req.userId },
      data: { passwordHash },
    });

    res.status(200).json({ message: 'Пароль успешно изменен' });
  } catch (error) {
    console.error('Ошибка смены пароля:', error);
    res.status(500).json({ error: 'Ошибка сервера при смене пароля' });
  }
};

// Запрос на восстановление пароля
export const forgotPassword = async (req, res) => {
  try {
    const { email } = req.body;

    if (!email) {
      return res.status(400).json({ error: 'Email обязателен' });
    }

    // Поиск пользователя
    const user = await prisma.user.findUnique({ where: { email } });
    if (!user) {
      // Для безопасности не сообщаем, что email не найден
      return res.status(200).json({ message: 'Инструкции по восстановлению отправлены на вашу почту' });
    }

    // Генерация токена (6-значный цифровой код)
    const resetToken = Math.floor(100000 + Math.random() * 900000).toString();
    const resetTokenExpiry = new Date(Date.now() + 3600000); // 1 час

    // Сохранение токена
    await prisma.user.update({
      where: { id: user.id },
      data: {
        resetToken,
        resetTokenExpiry,
      },
    });

    // Отправка email
    try {
      await sendResetPasswordEmail(email, resetToken);
    } catch (emailError) {
      console.error('Ошибка отправки email:', emailError);
      // Мы продолжаем, даже если email не отправился, чтобы не выдавать существование email
      // Но в консоли ошибка будет видна
    }

    res.status(200).json({
      message: 'Если учетная запись с таким email существует, вам будет отправлено письмо с инструкциями.',
    });
  } catch (error) {
    console.error('Ошибка запроса восстановления пароля:', error);
    res.status(500).json({ error: 'Ошибка сервера' });
  }
};

// Сброс пароля по токену
export const resetPassword = async (req, res) => {
  try {
    const { token, newPassword } = req.body;

    if (!token || !newPassword) {
      return res.status(400).json({ error: 'Токен и новый пароль обязательны' });
    }

    // Поиск пользователя по токену
    const user = await prisma.user.findFirst({
      where: {
        resetToken: token,
        resetTokenExpiry: {
          gt: new Date(),
        },
      },
    });

    if (!user) {
      return res.status(400).json({ error: 'Неверный или просроченный токен' });
    }

    // Хеширование нового пароля
    const saltRounds = 10;
    const passwordHash = await bcrypt.hash(newPassword, saltRounds);

    // Обновление пароля и очистка токена
    await prisma.user.update({
      where: { id: user.id },
      data: {
        passwordHash,
        resetToken: null,
        resetTokenExpiry: null,
      },
    });

    res.status(200).json({ message: 'Пароль успешно изменен' });
  } catch (error) {
    console.error('Ошибка сброса пароля:', error);
    res.status(500).json({ error: 'Ошибка сервера' });
  }
};
