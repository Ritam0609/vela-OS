#!/usr/bin/env bash
set -oue pipefail

# 1. OS Branding
sed -i 's/^NAME=.*/NAME="Vela OS"/' /usr/lib/os-release
sed -i 's/^PRETTY_NAME=.*/PRETTY_NAME="Vela OS 0.5"/' /usr/lib/os-release
sed -i 's/^VERSION=.*/VERSION="0.5"/' /usr/lib/os-release

# 2. Build animated Plymouth boot theme ("vela-boot") from vela-boot.mp4
if [ -f /usr/share/pixmaps/vela-boot.mp4 ]; then
  THEME_DIR="/usr/share/plymouth/themes/vela-boot"
  rm -rf "$THEME_DIR"
  mkdir -p "$THEME_DIR"

  ffmpeg -y -i /usr/share/pixmaps/vela-boot.mp4 \
    -vf "fps=25,scale=1280:720:force_original_aspect_ratio=decrease:flags=lanczos,eq=contrast=1.08:saturation=1.18,fade=t=in:st=0:d=0.35" \
    "$THEME_DIR/frame-%04d.png"

  FRAME_COUNT=$(ls -1 "$THEME_DIR"/frame-*.png | wc -l)

  cat > "$THEME_DIR/vela-boot.plymouth" << 'EOF'
[Plymouth Theme]
Name=Vela Boot
Description=Vela OS cinematic liquid-glass reveal
ModuleName=script

[script]
ImageDir=/usr/share/plymouth/themes/vela-boot
ScriptFile=/usr/share/plymouth/themes/vela-boot/vela-boot.script
EOF

  cat > "$THEME_DIR/vela-boot.script" << EOF
Window.SetBackgroundTopColor(0.0, 0.0, 0.0);
Window.SetBackgroundBottomColor(0.0, 0.0, 0.0);

frame_count = ${FRAME_COUNT};
for (i = 1; i <= frame_count; i++) {
  if (i < 10)        name = "frame-000" + i + ".png";
  else if (i < 100)  name = "frame-00" + i + ".png";
  else if (i < 1000) name = "frame-0" + i + ".png";
  else               name = "frame-" + i + ".png";
  frames[i] = Image(name);
}

sprite = Sprite();
tick = 0;
current = 1;
quitting = 0;
fade_opacity = 1.0;

fun refresh_callback() {
  tick++;

  if (quitting == 1) {
    fade_opacity = fade_opacity - 0.06;
    if (fade_opacity < 0.0) fade_opacity = 0.0;
    sprite.SetOpacity(fade_opacity);
    return;
  }

  if (tick % 2 == 0 && current < frame_count) {
    current++;
  }

  img = frames[current];
  sprite.SetImage(img);
  sprite.SetX(Window.GetWidth() / 2 - img.GetWidth() / 2);
  sprite.SetY(Window.GetHeight() / 2 - img.GetHeight() / 2);

  if (current == frame_count) {
    pulse = 0.90 + 0.10 * Math.Sin(tick * 0.08);
    sprite.SetOpacity(pulse);
  } else {
    sprite.SetOpacity(1.0);
  }
}

fun quit_callback() {
  quitting = 1;
}

Plymouth.SetRefreshFunction(refresh_callback);
Plymouth.SetQuitFunction(quit_callback);
EOF

  plymouth-set-default-theme vela-boot
fi

# 3. Register a dedicated "Vela OS" Splash Screen card in System Settings
SPLASH_DIR="/usr/share/plasma/look-and-feel/org.vela.desktop"
mkdir -p "$SPLASH_DIR/contents/splash" "$SPLASH_DIR/contents/previews"

cat > "$SPLASH_DIR/metadata.json" << 'EOF'
{
  "KPackageStructure": "Plasma/LookAndFeel",
  "KPlugin": {
    "Id": "org.vela.desktop",
    "Name": "Vela OS",
    "Description": "Vela OS liquid-glass splash screen"
  }
}
EOF

cp /usr/share/plasma/look-and-feel/org.kde.breezedark.desktop/contents/splash/Splash.qml "$SPLASH_DIR/contents/splash/Splash.qml"

if [ -f /usr/share/pixmaps/vela-logo.jpg ]; then
  magick /usr/share/pixmaps/vela-logo.jpg -resize 400x250 "$SPLASH_DIR/contents/previews/splash.png"
fi
