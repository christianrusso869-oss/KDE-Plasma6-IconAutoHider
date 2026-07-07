# KDE Plasma 6 Icon Auto Hider (Wayland)

A lightweight bash script for KDE Plasma 6 that automatically hides desktop icons after 5 seconds of inactivity and restores them instantly when the mouse moves. Inspired by Windows' IconAutoHider.

## Dependencies
- `hypridle`

## Installation
1. Clone the repository:
   ```bash
   git clone https://github.com/christianrusso869-oss/KDE-Plasma6-IconAutoHider.git
   cd KDE-Plasma6-IconAutoHider
   chmod +x plasma_autohider.sh
   ```
2. Run the script:
   ```bash
   ./plasma_autohider.sh
   ```
3. ## Autostart (Run in background)

To make the script run automatically in the background when you log in, choose one of these methods:

### Method 1: Via KDE System Settings (GUI)
1. Open **System Settings** -> **Autostart**.
2. Click **Add...** -> **Add Application Script...**.
3. Browse and select `plasma_autohider.sh`.

### Method 2: Via Systemd User Service
1. Create a service file: `nano ~/.config/systemd/user/desktop-autohider.service`
2. Paste the following configuration:
   ```ini
   [Unit]
   Description=Icon Auto Hider for KDE Plasma 6 Wayland
   After=graphical-session.target

   [Service]
   ExecStart=%h/.local/bin/plasma_autohider.sh
   Restart=on-failure

   [Install]
   WantedBy=graphical-session.target
   ```
3. Enable and start the service:
   ```bash
   systemctl --user daemon-reload
   systemctl --user enable --now desktop-autohider.service
   ```

