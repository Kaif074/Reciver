#!/bin/bash
# RADIATRON X-9 DRS Receiver - Raspberry Pi Startup Script

echo "Starting RADIATRON X-9 DRS Receiver..."

# Wait for network connection
while ! ping -c 1 google.com &> /dev/null; do
    echo "Waiting for network..."
    sleep 5
done

echo "Network connected!"

# Navigate to app directory
cd /home/pi/radiatron-receiver

# Start the app in production mode
serve -s build -l 3000 &

# Wait for server to start
sleep 10

# Launch Chromium in kiosk mode
chromium-browser \
    --kiosk \
    --incognito \
    --disable-restore-session-state \
    --disable-session-crashed-bubble \
    --disable-infobars \
    --check-for-update-interval=604800 \
    --disable-pinch \
    --overscroll-history-navigation=0 \
    http://localhost:3000

echo "RADIATRON X-9 DRS Receiver is running!"
