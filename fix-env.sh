#!/bin/bash

# telegram-nrcc .env 文件修复脚本
# 用于解决 .env 文件乱码问题

echo "🔧 修复 .env 文件乱码问题..."

# 检查是否在正确的目录
if [ ! -f "bot/main.py" ]; then
    echo "❌ 请在项目根目录运行此脚本"
    exit 1
fi

# 备份现有文件（如果存在）
if [ -f ".env" ]; then
    echo "📋 备份现有 .env 文件..."
    cp .env .env.backup.$(date +%Y%m%d_%H%M%S)
fi

# 删除损坏的文件
echo "🗑️ 删除损坏的 .env 文件..."
rm -f .env

# 重新创建 .env 文件
echo "📝 重新创建 .env 文件..."
cat > .env << 'EOF'
# Telegram Bot Configuration
BOT_TOKEN=your_bot_token_here
BOT_USERNAME=your_bot_username_here
CHANNEL_ID=your_channel_id_here

# Example:
# BOT_TOKEN=1234567890:ABCdefGHIjklMNOpqrsTUVwxyz
# BOT_USERNAME=your_bot_name
# CHANNEL_ID=-1001234567890
EOF

# 设置正确的权限
chmod 600 .env

echo "✅ .env 文件已重新创建"
echo ""
echo "📋 下一步操作："
echo "1. 编辑 .env 文件，填入你的配置："
echo "   nano .env"
echo ""
echo "2. 或者使用以下命令直接设置："
echo "   sed -i 's/your_bot_token_here/你的机器人Token/g' .env"
echo "   sed -i 's/your_bot_username_here/你的机器人用户名/g' .env"
echo "   sed -i 's/your_channel_id_here/你的频道ID/g' .env"
echo ""
echo "3. 验证文件内容："
echo "   cat .env"
echo ""
echo "🎉 修复完成！"
