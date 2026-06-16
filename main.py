import asyncio
import logging
from aiogram import Bot, Dispatcher
from bot.config import config
from bot.handlers import router

async def main():
    # Настраиваем логирование в консоль контейнера
    logging.basicConfig(level=logging.INFO)
    
    bot = Bot(token=config.bot_token)
    dp = Dispatcher()
    
    # Подключаем наш обработчик картинок
    dp.include_router(router)

    print("🤖 Бот успешно запущен внутри Docker контейнера!")
    await dp.start_polling(bot)

if __name__ == "__main__":
    asyncio.run(main())