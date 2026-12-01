#!/data/data/com.termux/files/usr/bin/bash
exec > /sdcard/ubuntu_setup.log 2>&1
echo "=== Step 1: Wake lock and update ==="
termux-wake-lock

echo "=== Step 2: Install Ubuntu via proot-distro ==="
if ! proot-distro list | grep -q "ubuntu.*installed"; then
    echo "Installing Ubuntu..."
    proot-distro install ubuntu
else
    echo "Ubuntu is already installed!"
fi

echo "=== Step 3: Run inside Ubuntu ==="
proot-distro login ubuntu -- bash -c '
set -e
export DEBIAN_FRONTEND=noninteractive
echo ">>> Updating apt..."
apt-get update -y
echo ">>> Installing dependencies..."
apt-get install -y python3 python3-pip python3-venv nodejs npm curl

echo ">>> Checking/Installing Cloudflared..."
if [ ! -f /usr/local/bin/cloudflared ]; then
    echo "Downloading cloudflared-linux-arm64..."
    curl -fsSL https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-arm64 -o /usr/local/bin/cloudflared
    chmod +x /usr/local/bin/cloudflared
fi
/usr/local/bin/cloudflared --version

echo ">>> Setting up words-bot directory..."
mkdir -p /root/words-bot
cp -r "/sdcard/words bot"/* /root/words-bot/
rm -rf /root/words-bot/venv

echo ">>> Creating Python venv..."
python3 -m venv /root/words-bot/venv
source /root/words-bot/venv/bin/activate
pip install --upgrade pip
pip install fastapi "uvicorn[standard]" sqlalchemy pydantic python-dotenv pyjwt pyTelegramBotAPI gTTS requests

echo ">>> Setting up Frontend..."
cd /root/words-bot/frontend
npm install
npm run build
cd /root/words-bot

echo ">>> Creating start script..."
cat << "STARTEOF" > /root/words-bot/start.sh
#!/bin/bash
cd /root/words-bot
source venv/bin/activate

echo ">>> Starting Backend on port 8000..."
uvicorn backend.main:app --host 127.0.0.1 --port 8000 > /sdcard/backend.log 2>&1 &
BACKEND_PID=$!

echo ">>> Starting Frontend on port 9988..."
cd /root/words-bot/frontend
npx next start -p 9988 > /sdcard/frontend.log 2>&1 &
FRONTEND_PID=$!
cd /root/words-bot

echo ">>> Starting Telegram Bot..."
python3 test.py > /sdcard/bot.log 2>&1 &
BOT_PID=$!

echo ">>> Starting Cloudflare Tunnel..."
/usr/local/bin/cloudflared tunnel --url http://127.0.0.1:9988 > /sdcard/tunnel.log 2>&1 &
TUNNEL_PID=$!

echo "=== ALL SERVICES RUNNING ==="
echo "Backend PID: $BACKEND_PID"
echo "Frontend PID: $FRONTEND_PID"
echo "Bot PID: $BOT_PID"
echo "Tunnel PID: $TUNNEL_PID"

# Wait a moment for tunnel URL to generate
sleep 6
grep -o "https://[a-zA-Z0-9.-]*\.trycloudflare\.com" /sdcard/tunnel.log | tail -n 1 > /sdcard/current_url.txt
echo "Tunnel URL: $(cat /sdcard/current_url.txt 2>/dev/null || echo 'Waiting for tunnel...')"

wait
STARTEOF
chmod +x /root/words-bot/start.sh

echo "=== UBUNTU SETUP COMPLETE ==="
'

echo "=== Termux wrapper setup ==="
cat << 'WRAPPEOF' > ~/start_bot.sh
#!/data/data/com.termux/files/usr/bin/bash
termux-wake-lock
proot-distro login ubuntu -- /root/words-bot/start.sh
WRAPPEOF
chmod +x ~/start_bot.sh

echo "=== ALL DONE SUCCESSFULLY ==="
