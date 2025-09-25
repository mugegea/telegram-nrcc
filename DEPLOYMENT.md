# Telegram NRCC Bot - Deployment Guide

## Overview

The **Telegram NRCC Bot** is a powerful resource management bot for Telegram with advanced features including content submission, auto-delete functionality, spoiler support, broadcast management, and admin controls. This guide will help you deploy the bot on your VPS or local machine.

## Features

- 🎯 **Content Management**: Submit and manage various types of content (text, photos, videos, documents, etc.)
- 🎭 **Spoiler Support**: Full spoiler support for all media types including text, images, videos, and media groups
- ⏰ **Auto-Delete**: Configurable auto-deletion for user content and broadcast messages
- 📢 **Broadcast System**: Send messages to all users with auto-delete options
- 🔗 **Hyperlink Support**: Preserve rich text formatting including hyperlinks
- 👥 **Admin Controls**: Comprehensive admin panel with user management
- 🛡️ **Force Follow**: Optional channel follow requirements
- 📊 **Statistics**: User and follow statistics tracking

## Prerequisites

- **Operating System**: Ubuntu 20.04/22.04 (recommended) or any Linux distribution
- **Python**: Python 3.8 or higher
- **RAM**: Minimum 512MB (1GB recommended)
- **Storage**: At least 100MB free space
- **Network**: Stable internet connection

## Quick Start (One-Click Deployment)

### Step 1: Connect to Your VPS

Connect to your VPS using SSH tools like:
- **Windows**: Xshell, MobaXterm, PuTTY
- **macOS/Linux**: Terminal with SSH
- **Web**: VPS provider's web console

### Step 2: Download and Run Installation Script

```bash
# Clone the repository
git clone https://github.com/mugegea/telegram-nrcc.git
cd telegram-nrcc

# Run the installation script (requires root privileges)
sudo bash install.sh
```

The script will automatically:
- Update system packages
- Install Python and required dependencies
- Create necessary directories and configuration files
- Set up systemd service
- Configure file permissions

### Step 3: Configure Your Bot

After installation, you need to configure your bot:

#### 3.1 Create Environment Configuration

```bash
# Copy the example configuration
cp .env.example .env

# Edit the configuration file
nano .env
```

Add your bot credentials:
```env
# Telegram Bot Configuration
BOT_TOKEN=1234567890:ABCdefGHIjklMNOpqrsTUVwxyz
BOT_USERNAME=your_bot_name
CHANNEL_ID=-1001234567890
```

#### 3.2 Set Admin Users

```bash
# Edit admin configuration
nano storage/admin_ids.json
```

Add your Telegram user ID:
```json
[123456789, 987654321]
```

#### 3.3 Configure Channels (Optional)

```bash
# Edit channel configuration
nano storage/bind_channels.json
```

Add your channel IDs:
```json
["-1001234567890", "-1009876543210"]
```

### Step 4: Start the Bot

```bash
# Enable the service
sudo systemctl enable telegram-nrcc-bot

# Start the bot
sudo systemctl start telegram-nrcc-bot

# Check status
sudo systemctl status telegram-nrcc-bot
```

### Step 5: Verify Installation

```bash
# View logs
sudo journalctl -u telegram-nrcc-bot -f
```

Look for "Polling started" message to confirm the bot is running successfully.

## Manual Installation

If you prefer manual installation or the script doesn't work:

### Step 1: Install Dependencies

```bash
# Update system
sudo apt update && sudo apt upgrade -y

# Install Python and tools
sudo apt install -y python3 python3-pip git curl wget

# Install Python packages
pip3 install python-telegram-bot==20.0 python-dotenv
```

### Step 2: Clone Repository

```bash
git clone https://github.com/mugegea/telegram-nrcc.git
cd telegram-nrcc
```

### Step 3: Create Configuration Files

```bash
# Create storage directory
mkdir -p storage

# Create configuration files
echo '[]' > storage/admin_ids.json
echo '[]' > storage/bind_channels.json
echo '[]' > storage/backup_channels.json
echo '[]' > storage/users.json
echo '[]' > storage/broadcast_history.json
echo '[]' > storage/bind_channel.txt
echo '欢迎使用 telegram-nrcc 机器人！' > storage/intro.txt

# Create force follow configuration
cat > storage/force_follow.json << 'EOF'
{
  "enabled": false,
  "channel_id": "",
  "channel_username": ""
}
EOF

# Create follow statistics
cat > storage/follow_stats.json << 'EOF'
{
  "total_follows": 0,
  "today_follows": 0,
  "last_reset_date": "",
  "follow_records": []
}
EOF
```

### Step 4: Configure Environment

```bash
# Copy and edit environment file
cp .env.example .env
nano .env
```

### Step 5: Set Up Systemd Service

```bash
# Create service file
sudo nano /etc/systemd/system/telegram-nrcc-bot.service
```

Add the following content:
```ini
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
```

### Step 6: Start the Service

```bash
# Reload systemd
sudo systemctl daemon-reload

# Enable and start service
sudo systemctl enable telegram-nrcc-bot
sudo systemctl start telegram-nrcc-bot
```

## Configuration Guide

### Environment Variables

| Variable | Description | Example |
|----------|-------------|---------|
| `BOT_TOKEN` | Your bot token from @BotFather | `1234567890:ABCdefGHIjklMNOpqrsTUVwxyz` |
| `BOT_USERNAME` | Your bot username (without @) | `my_awesome_bot` |
| `CHANNEL_ID` | Your main channel ID | `-1001234567890` |

### Storage Files

| File | Purpose | Format |
|------|---------|--------|
| `admin_ids.json` | Admin user IDs | `[123456789, 987654321]` |
| `bind_channels.json` | Bound channel IDs | `["-1001234567890"]` |
| `users.json` | User database | Auto-generated |
| `broadcast_history.json` | Broadcast records | Auto-generated |
| `force_follow.json` | Force follow settings | JSON object |
| `follow_stats.json` | Follow statistics | JSON object |

## Bot Commands

### User Commands

- `/start` - Start the bot and get introduction
- `/help` - Show help information

### Admin Commands

- `/admin` - Access admin panel
- `/broadcast` - Send broadcast messages
- `/stats` - View statistics
- `/users` - Manage users
- `/autodelete` - Configure auto-delete settings
- `/broadcastdelete` - Configure broadcast auto-delete
- `/forcefollow` - Configure force follow settings

## Service Management

### Basic Commands

```bash
# Check status
sudo systemctl status telegram-nrcc-bot

# Start service
sudo systemctl start telegram-nrcc-bot

# Stop service
sudo systemctl stop telegram-nrcc-bot

# Restart service
sudo systemctl restart telegram-nrcc-bot

# View logs
sudo journalctl -u telegram-nrcc-bot -f

# View recent logs
sudo journalctl -u telegram-nrcc-bot --since "1 hour ago"
```

### Log Management

```bash
# View real-time logs
sudo journalctl -u telegram-nrcc-bot -f

# View logs from today
sudo journalctl -u telegram-nrcc-bot --since today

# View last 100 lines
sudo journalctl -u telegram-nrcc-bot -n 100

# Clear old logs
sudo journalctl --vacuum-time=7d
```

## Troubleshooting

### Common Issues

#### 1. .env File Shows Garbled Text (乱码问题)

**Problem**: When editing `.env` file with nano, you see garbled characters like `^@` instead of readable text.

**Solution**:

```bash
# Method 1: Delete and recreate the file
rm -f .env
cat > .env << 'EOF'
# Telegram Bot Configuration
BOT_TOKEN=your_bot_token_here
BOT_USERNAME=your_bot_username_here
CHANNEL_ID=your_channel_id_here
EOF

# Method 2: Use vim instead of nano
vim .env
# Press 'i' to enter insert mode, type your content, then press Esc and type ':wq' to save

# Method 3: Use echo commands
echo "BOT_TOKEN=your_bot_token_here" > .env
echo "BOT_USERNAME=your_bot_username_here" >> .env
echo "CHANNEL_ID=your_channel_id_here" >> .env

# Verify the file content
cat .env
```

**Prevention**: Always use UTF-8 encoding and avoid Windows Notepad for editing Linux files.

#### 2. Bot Not Responding

```bash
# Check service status
sudo systemctl status telegram-nrcc-bot

# Check logs for errors
sudo journalctl -u telegram-nrcc-bot -f
```

**Possible causes:**
- Invalid BOT_TOKEN
- Network connectivity issues
- Missing dependencies

#### 2. Permission Denied

```bash
# Fix file permissions
sudo chown -R root:root /root/telegram-nrcc
sudo chmod -R 755 /root/telegram-nrcc
sudo chmod 644 /root/telegram-nrcc/storage/*.json
```

#### 3. Configuration Errors

```bash
# Validate JSON files
python3 -m json.tool storage/admin_ids.json
python3 -m json.tool storage/bind_channels.json
```

#### 4. Service Won't Start

```bash
# Check service file syntax
sudo systemctl daemon-reload

# Test configuration
sudo systemd-analyze verify /etc/systemd/system/telegram-nrcc-bot.service
```

### Getting Help

1. **Check Logs**: Always check logs first for error messages
2. **Verify Configuration**: Ensure all required fields are filled
3. **Test Dependencies**: Verify Python packages are installed
4. **Network Issues**: Check firewall and network connectivity

## Security Considerations

### Best Practices

1. **Use Strong Bot Token**: Keep your bot token secure
2. **Limit Admin Access**: Only add trusted users as admins
3. **Regular Updates**: Keep the bot updated with latest changes
4. **Monitor Logs**: Regularly check logs for suspicious activity
5. **Backup Configuration**: Regularly backup your configuration files

### File Permissions

```bash
# Set proper permissions
chmod 600 .env                    # Environment file (readable only by owner)
chmod 644 storage/*.json          # JSON files (readable by all)
chmod 755 storage/                # Storage directory (executable by all)
```

## Updates and Maintenance

### Updating the Bot

```bash
# Navigate to bot directory
cd /root/telegram-nrcc

# Stop the service
sudo systemctl stop telegram-nrcc-bot

# Pull latest changes
git pull origin main

# Install new dependencies (if any)
pip3 install -r requirements.txt

# Start the service
sudo systemctl start telegram-nrcc-bot
```

### Backup and Restore

```bash
# Create backup
tar -czf telegram-nrcc-backup-$(date +%Y%m%d).tar.gz /root/telegram-nrcc

# Restore from backup
tar -xzf telegram-nrcc-backup-YYYYMMDD.tar.gz -C /
```

## Support and Community

- **GitHub Repository**: [https://github.com/mugegea/telegram-nrcc](https://github.com/mugegea/telegram-nrcc)
- **Issues**: Report bugs and request features on GitHub Issues
- **Contact**: Telegram @bengege

## License

This project is open source. Please check the repository for license details.

---

**Happy Botting! 🤖✨**
