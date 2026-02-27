// Тесты для JWT конфигурации
import jwt from 'jsonwebtoken';
import { generateToken, verifyToken } from '../src/config/jwt.js';

describe('JWT Configuration Tests', () => {

    describe('generateToken', () => {
        test('должен генерировать валидный JWT токен', () => {
            const userId = 'test-user-id-123';
            const token = generateToken(userId);

            expect(token).toBeDefined();
            expect(typeof token).toBe('string');
            expect(token.split('.')).toHaveLength(3); // JWT имеет 3 части
        });

        test('должен содержать userId в payload', () => {
            const userId = 'test-user-id-456';
            const token = generateToken(userId);
            const decoded = jwt.decode(token);

            expect(decoded.userId).toBe(userId);
        });

        test('должен генерировать разные токены для разных userId', () => {
            const token1 = generateToken('user-1');
            const token2 = generateToken('user-2');

            expect(token1).not.toBe(token2);
        });

        test('должен содержать время истечения (exp)', () => {
            const token = generateToken('test-user');
            const decoded = jwt.decode(token);

            expect(decoded.exp).toBeDefined();
            expect(decoded.exp).toBeGreaterThan(decoded.iat);
        });
    });

    describe('verifyToken', () => {
        test('должен верифицировать валидный токен', () => {
            const userId = 'verify-test-user';
            const token = generateToken(userId);
            const decoded = verifyToken(token);

            expect(decoded.userId).toBe(userId);
        });

        test('должен выбрасывать ошибку для невалидного токена', () => {
            expect(() => verifyToken('invalid-token')).toThrow();
        });

        test('должен выбрасывать ошибку для пустого токена', () => {
            expect(() => verifyToken('')).toThrow();
        });

        test('должен выбрасывать ошибку для модифицированного токена', () => {
            const token = generateToken('test-user');
            const modifiedToken = token + 'x';

            expect(() => verifyToken(modifiedToken)).toThrow();
        });
    });
});
