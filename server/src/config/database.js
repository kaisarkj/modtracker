// Конфигурация подключения к базе данных через Prisma
import { PrismaClient } from '@prisma/client';

// Создание экземпляра Prisma Client
const prisma = new PrismaClient({
  log: process.env.NODE_ENV === 'development' ? ['query', 'error', 'warn'] : ['error'],
});

// Обработка отключения приложения для корректного закрытия соединения
process.on('beforeExit', async () => {
  await prisma.$disconnect();
});

export default prisma;
