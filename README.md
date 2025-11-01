# RADIATRON X-9 DRS - RECEIVER DASHBOARD

## 🟢 Sci-Fi Neon Display System

This is the Receiver dashboard for the RADIATRON X-9 DRS system. It displays messages in a futuristic neon-green sci-fi interface with automatic playback.

## Features
- Neon green glowing text animations
- Automatic intro sequence:
  - "RADIATRON X-9 DRS" (10 seconds)
  - "R-SCOPE / X-9" (3 seconds)
  - Sequential message playback
- Each message displays for 10 seconds
- Scanline and grid effects
- Full-screen kiosk mode compatible

## Installation

1. **Install Dependencies:**
```bash
npm install
```

2. **Start Development Server:**
```bash
npm start
```
The app will open at http://localhost:3000

3. **Build for Production:**
```bash
npm run build
```
The build folder will contain all production files.

## Deployment on Raspberry Pi

### Setup for Kiosk Mode:

1. **Build the app:**
```bash
npm run build
```

2. **Install a web server on Raspberry Pi:**
```bash
sudo apt-get update
sudo apt-get install nginx
```

3. **Copy build files to web directory:**
```bash
sudo cp -r build/* /var/www/html/
```

4. **Auto-start in Kiosk Mode:**

Edit the autostart file:
```bash
nano ~/.config/lxsession/LXDE-pi/autostart
```

Add these lines:
```bash
@chromium-browser --kiosk --incognito --disable-restore-session-state http://localhost
@unclutter -idle 0
```

5. **For 7-inch display optimization:**
```bash
# Edit config.txt
sudo nano /boot/config.txt

# Add or modify:
hdmi_cvt=1024 600 60 3 0 0 0
hdmi_group=2
hdmi_mode=87
```

6. **Reboot:**
```bash
sudo reboot
```

## Alternative: Direct Launch

For quick testing without web server:
```bash
cd radiatron-receiver
npm start
chromium-browser --kiosk http://localhost:3000
```

## Sequence Behavior

1. **On Launch:**
   - Shows "RADIATRON X-9 DRS" for 10 seconds
   - Fades to "R-SCOPE / X-9" for 3 seconds

2. **Message Playback:**
   - Each message shows for 10 seconds
   - Displays "TRANSMISSION X/Y" counter
   - Shows timestamp for each message
   - Fades between messages

3. **After Last Message:**
   - Shows "SYSTEM STANDBY — NO TRANSMISSIONS"
   - Does not loop (stops after all messages shown)

## Visual Effects
- Neon green glow animation
- Scanline effect moving vertically
- Grid overlay pattern
- Fade in/out transitions
- Dark background with green gradient

## Firebase Configuration
The app automatically connects to Firebase and listens for messages at:
```
/radiatron/messages
```

## Notes
- Messages play in chronological order
- Deleted messages disappear immediately
- New messages will trigger playback after current cycle
- Optimized for fullscreen display
- Best viewed in dark environment for maximum effect
