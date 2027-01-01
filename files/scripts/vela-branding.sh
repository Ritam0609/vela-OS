#!/usr/bin/env bash
set -oue pipefail

# 1. Update OS branding to Vela OS 0.3 (keeps Fedora ID for updates)
sed -i 's/^NAME=.*/NAME="Vela OS"/' /usr/lib/os-release
sed -i 's/^PRETTY_NAME=.*/PRETTY_NAME="Vela OS 0.3"/' /usr/lib/os-release
sed -i 's/^VERSION=.*/VERSION="0.3"/' /usr/lib/os-release

# 2. Create lightweight Vela traffic-light SVG window buttons (Red/Yellow/Green)
THEME_DIR="/usr/share/aurorae/themes/VelaGlass"
mkdir -p "$THEME_DIR"

cat > "$THEME_DIR/metadata.json" << 'EOF'
{
  "KPlugin": {
    "Id": "VelaGlass",
    "Name": "Vela Glass"
  }
}
EOF

cat > "$THEME_DIR/VelaGlassrc" << 'EOF'
[General]
TitleAlignment=Center
ButtonWidth=16
ButtonHeight=16
ButtonSpacing=8
ButtonMarginTop=6
ButtonMarginLeft=10
ButtonMarginRight=10
TitleHeight=28
CornerRadius=12
Shadow=true
Animation=120
EOF

# Close (Red #FF5F57)
cat > "$THEME_DIR/close.svg" << 'EOF'
<svg xmlns="http://www.w3.org/2000/svg" width="16" height="16">
  <circle cx="8" cy="8" r="6" fill="#FF5F57"/>
</svg>
EOF

# Maximize (Yellow #FEBC2E)
cat > "$THEME_DIR/maximize.svg" << 'EOF'
<svg xmlns="http://www.w3.org/2000/svg" width="16" height="16">
  <circle cx="8" cy="8" r="6" fill="#FEBC2E"/>
</svg>
EOF

# Restore (Yellow #FEBC2E)
cp "$THEME_DIR/maximize.svg" "$THEME_DIR/restore.svg"

# Minimize (Green #28C840)
cat > "$THEME_DIR/minimize.svg" << 'EOF'
<svg xmlns="http://www.w3.org/2000/svg" width="16" height="16">
  <circle cx="8" cy="8" r="6" fill="#28C840"/>
</svg>
EOF

# Minimal dark rounded decoration frame
cat > "$THEME_DIR/decoration.svg" << 'EOF'
<svg xmlns="http://www.w3.org/2000/svg" width="64" height="64">
  <rect x="0" y="0" width="64" height="64" rx="12" ry="12" fill="#1E1E24" fill-opacity="0.92"/>
</svg>
EOF
