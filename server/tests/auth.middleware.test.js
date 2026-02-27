// Тесты для middleware аутентификации
import { jest } from '@jest/globals';

// Мокаем jwt модуль
const mockVerifyToken = jest.fn();
jest.unstable_mockModule('../src/config/jwt.js', () => ({
    verifyToken: mockVerifyToken,
    generateToken: jest.fn(),
    default: { verifyToken: mockVerifyToken, generateToken: jest.fn() },
}));

const { authenticateToken } = await import('../src/middleware/auth.js');

describe('Auth Middleware Tests', () => {
    let req, res, next;

    beforeEach(() => {
        req = {
            headers: {},
        };
        res = {
            status: jest.fn().mockReturnThis(),
            json: jest.fn().mockReturnThis(),
        };
        next = jest.fn();
        mockVerifyToken.mockReset();
    });

    test('должен вернуть 401 если токен не предоставлен', () => {
        authenticateToken(req, res, next);

        expect(res.status).toHaveBeenCalledWith(401);
        expect(res.json).toHaveBeenCalledWith(
            expect.objectContaining({ error: expect.any(String) })
        );
        expect(next).not.toHaveBeenCalled();
    });

    test('должен вернуть 401 если Authorization header пустой', () => {
        req.headers['authorization'] = '';

        authenticateToken(req, res, next);

        expect(res.status).toHaveBeenCalledWith(401);
        expect(next).not.toHaveBeenCalled();
    });

    test('должен вызвать next() для валидного токена', () => {
        req.headers['authorization'] = 'Bearer valid-token-123';
        mockVerifyToken.mockReturnValue({ userId: 'user-123' });

        authenticateToken(req, res, next);

        expect(next).toHaveBeenCalled();
        expect(req.userId).toBe('user-123');
    });

    test('должен установить userId в req при валидном токене', () => {
        req.headers['authorization'] = 'Bearer valid-token';
        mockVerifyToken.mockReturnValue({ userId: 'test-user-id' });

        authenticateToken(req, res, next);

        expect(req.userId).toBe('test-user-id');
    });

    test('должен вернуть 403 для невалидного токена', () => {
        req.headers['authorization'] = 'Bearer invalid-token';
        mockVerifyToken.mockImplementation(() => {
            throw new Error('Неверный токен');
        });

        authenticateToken(req, res, next);

        expect(res.status).toHaveBeenCalledWith(403);
        expect(next).not.toHaveBeenCalled();
    });

    test('должен корректно извлекать токен из Bearer формата', () => {
        req.headers['authorization'] = 'Bearer my-special-token';
        mockVerifyToken.mockReturnValue({ userId: 'user-1' });

        authenticateToken(req, res, next);

        expect(mockVerifyToken).toHaveBeenCalledWith('my-special-token');
    });
});
