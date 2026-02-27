// Middleware для проверки аутентификации пользователя
import { verifyToken } from '../config/jwt.js';

// Проверка JWT токена в заголовке Authorization
export const authenticateToken = (req, res, next) => {
  try {
    // Получение токена из заголовка
    const authHeader = req.headers['authorization'];
    const token = authHeader && authHeader.split(' ')[1]; // Bearer TOKEN

    if (!token) {
      return res.status(401).json({ 
        error: 'Токен не предоставлен', 
        message: 'Необходима авторизация' 
      });
    }

    // Верификация токена
    const decoded = verifyToken(token);
    req.userId = decoded.userId;
    next();
  } catch (error) {
    return res.status(403).json({ 
      error: 'Неверный токен', 
      message: error.message 
    });
  }
};

export default authenticateToken;
