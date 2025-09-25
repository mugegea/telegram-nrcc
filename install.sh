#!/bin/bash

# telegram-nrcc 机器人一键部署脚本
# 适用于 Ubuntu 20.04/22.04

set -e

echo "🚀 开始部署 telegram-nrcc 机器人..."

# 检查是否为root用户
if [ "$EUID" -ne 0 ]; then
    echo "❌ 请使用 root 权限运行此脚本"
    echo "使用: sudo bash install.sh"
    exit 1
fi

# 更新系统包
echo "📦 更新系统包..."
apt update -y

# 安装必要的软件包
echo "🔧 安装必要软件包..."
apt install -y python3 python3-pip python3-venv git curl wget

# 检查Python版本
PYTHON_VERSION=$(python3 --version | cut -d' ' -f2 | cut -d'.' -f1,2)
echo "✅ Python版本: $PYTHON_VERSION"

# 创建虚拟环境（可选）
echo "🐍 设置Python环境..."
python3 -m pip install --upgrade pip

# 安装Python依赖
echo "📚 安装Python依赖..."
pip3 install python-telegram-bot python-dotenv

# 创建storage目录
echo "📁 创建存储目录..."
mkdir -p storage

# 初始化配置文件
echo "⚙️ 初始化配置文件..."

# 创建空的配置文件
cat > storage/admin_ids.json << 'EOF'
[]
EOF

cat > storage/bind_channels.json << 'EOF'
[]
EOF

cat > storage/backup_channels.json << 'EOF'
[]
EOF

cat > storage/bind_channel.txt << 'EOF'

EOF

cat > storage/intro.txt << 'EOF'
欢迎使用 telegram-nrcc 机器人！
EOF

cat > storage/force_follow.json << 'EOF'
{
  "enabled": false,
  "channel_id": "",
  "channel_username": ""
}
EOF

cat > storage/follow_stats.json << 'EOF'
{
  "total_follows": 0,
  "today_follows": 0,
  "last_reset_date": "",
  "follow_records": []
}
EOF

cat > storage/users.json << 'EOF'
[]
EOF

cat > storage/broadcast_history.json << 'EOF'
[]
EOF

# 设置文件权限
chmod 755 storage
chmod 644 storage/*.json storage/*.txt

# 创建systemd服务文件
echo "🔧 创建systemd服务..."
cat > /etc/systemd/system/telegram-nrcc-bot.service << 'EOF'
[Unit]
Description=Telegram NRCC Bot
After=network.target

[Service]
Type=simple
WorkingDirectory=/root/telegram-nrcc
ExecStart=/usr/bin/python3 -m bot.main
Restart=always
RestartSec=10
User=root
Environment=PYTHONUNBUFFERED=1
Environment=PYTHONPATH=/root/telegram-nrcc

[Install]
WantedBy=multi-user.target
EOF

# 重新加载systemd
systemctl daemon-reload

echo ""
echo "✅ 部署完成！"
echo ""
echo "📋 下一步操作："
echo "1. 复制 .env.example 为 .env："
echo "   cp .env.example .env"
echo ""
echo "2. 编辑 .env 文件，填入你的配置："
echo "   nano .env"
echo "   - BOT_TOKEN: 你的机器人Token"
echo "   - BOT_USERNAME: 你的机器人用户名"
echo "   - CHANNEL_ID: 你的频道ID"
echo ""
echo "3. 设置管理员ID："
echo "   nano storage/admin_ids.json"
echo "   将你的Telegram ID添加到数组中"
echo ""
echo "4. 启动机器人："
echo "   systemctl enable telegram-nrcc-bot"
echo "   systemctl start telegram-nrcc-bot"
echo ""
echo "5. 查看运行状态："
echo "   systemctl status telegram-nrcc-bot"
echo ""
echo "6. 查看日志："
echo "   journalctl -u telegram-nrcc-bot -f"
echo ""
echo "🎉 部署完成！请按照上述步骤配置并启动机器人。"
