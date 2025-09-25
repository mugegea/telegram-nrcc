import os
from dotenv import load_dotenv
from telegram.ext import Application
from bot.handlers import register_handlers

load_dotenv()

BOT_TOKEN = os.getenv("BOT_TOKEN")

application = Application.builder().token(BOT_TOKEN).build()
register_handlers(application)

if __name__ == "__main__":
    print("=" * 50)
    print("🤖 Telegram NRCC Bot 启动中...")
    print("📝 作者: @bengege")
    print("🔗 联系方式: https://t.me/bengege")
    print("📚 项目地址: https://github.com/mugegea/telegram-nrcc")
    print("=" * 50)
    application.run_polling() 