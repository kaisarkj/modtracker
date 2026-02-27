import nodemailer from 'nodemailer';
import dotenv from 'dotenv';

dotenv.config();

// Настройка транспорта для отправки email
const transporter = nodemailer.createTransport({
    host: process.env.SMTP_HOST,
    port: process.env.SMTP_PORT,
    secure: process.env.SMTP_PORT == 465, // true for 465, false for other ports
    auth: {
        user: process.env.SMTP_USER,
        pass: process.env.SMTP_PASS,
    },
});

/**
 * Отправляет письмо для восстановления пароля
 * @param {string} email - Email получателя
 * @param {string} token - Токен сброса пароля
 */
export const sendResetPasswordEmail = async (email, token) => {
    const resetUrl = `${process.env.FRONTEND_URL || 'http://localhost:3000'}/reset-password?token=${token}`;

    const mailOptions = {
        from: `"MoodTracker" <${process.env.SMTP_USER}>`,
        to: email,
        subject: 'Восстановление пароля - MoodTracker',
        html: `
      <div style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto; padding: 20px; border: 1px solid #e0e0e0; border-radius: 10px;">
        <h2 style="color: #6200EE; text-align: center;">MoodTracker</h2>
        <p>Здравствуйте!</p>
        <p>Вы получили это письмо, так как мы получили запрос на восстановление пароля для вашей учетной записи.</p>
        <p>Ваш код для сброса пароля:</p>
        <div style="background-color: #f3f3f3; padding: 15px; text-align: center; font-size: 24px; font-weight: bold; letter-spacing: 5px; color: #333; border-radius: 5px; margin: 20px 0;">
          ${token}
        </div>
        <p>Этот код действителен в течение 1 часа.</p>
        <p>Если вы не запрашивали сброс пароля, просто проигнорируйте это письмо.</p>
        <hr style="border: none; border-top: 1px solid #eeeeee; margin: 20px 0;">
        <p style="font-size: 12px; color: #888; text-align: center;">Это автоматическое письмо, пожалуйста, не отвечайте на него.</p>
      </div>
    `,
    };

    try {
        const info = await transporter.sendMail(mailOptions);
        console.log('Email sent: %s', info.messageId);
        return info;
    } catch (error) {
        console.error('Error sending email:', error);
        throw new Error('Ошибка при отправке email');
    }
};
