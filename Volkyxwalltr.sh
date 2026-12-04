#!/bin/bash
XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}

if [ -d "/opt/system/Tools/PortMaster/" ]; then
  controlfolder="/opt/system/Tools/PortMaster"
elif [ -d "/opt/tools/PortMaster/" ]; then
  controlfolder="/opt/tools/PortMaster"
elif [ -d "$XDG_DATA_HOME/PortMaster/" ]; then
  controlfolder="$XDG_DATA_HOME/PortMaster"
else
  controlfolder="/roms/ports/PortMaster"
fi

source $controlfolder/control.txt
[ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && source "${controlfolder}/mod_${CFW_NAME}.txt"
get_controls

# PORTMASTER: volkyxwalltr.zip, Volkyxwalltr.sh
# OpenXWA (X-Wing Alliance 1999), native aarch64 Vulkan, Turkish version; game data not included (standard PC install only).
# GAMEDIR: $directory is the CFW default; also check /roms and /mnt/mmc (MUOS) — use the folder with the game.
for _cand in "/$directory/ports/volkyxwalltr" "/roms2/ports/volkyxwalltr" "/roms/ports/volkyxwalltr" "/mnt/mmc/ports/volkyxwalltr"; do
  if [ -f "$_cand/openxwatr" ]; then
    GAMEDIR="$_cand/"
    break
  fi
done
unset _cand
GAMEDIR=${GAMEDIR:-/$directory/ports/volkyxwalltr/}
mkdir -p "$GAMEDIR/conf" "$GAMEDIR/gamedata"
cd $GAMEDIR

> "$GAMEDIR/log.txt" && exec > >(tee "$GAMEDIR/log.txt") 2>&1
echo "volkyxwalltr v1.0.5 - $(date)"
echo "GAMEDIR=$GAMEDIR"

# Shaders ship packed (shaders.tar.gz, PortMaster 100-file limit); extracted once on first launch.
SHADER_ARCHIVE="$GAMEDIR/shaders.tar.gz"
if [ ! -f "$GAMEDIR/shaders/sky_stars.frag.spv" ]; then
  if [ -f "$SHADER_ARCHIVE" ]; then
    echo "Extracting shaders, this can take a few minutes..."
    if ! gunzip -c "$SHADER_ARCHIVE" | tar --no-same-owner -xf -; then
      pm_show_error "Could not extract $SHADER_ARCHIVE. Check that there is enough free space, then launch again." --title "Extraction failed"
      exit 1
    fi
  else
    pm_show_error "No shaders found and shaders.tar.gz is missing. Reinstall the port." --title "Extraction failed"
    exit 1
  fi
fi

# OpenXWA saves live in ~/.local/share/TotallyOpen; bind that folder into conf/.
mkdir -p "$HOME/.local/share/TotallyOpen" "$GAMEDIR/conf/TotallyOpen"
bind_directories "$HOME/.local/share/TotallyOpen" "$GAMEDIR/conf/TotallyOpen"
export SDL_GAMECONTROLLERCONFIG="${sdl_controllerconfig%,},guide:b10"

# Jump pilots (J00-J52): extract once before the game starts (first-launch flicker fix).
if [ -f "$GAMEDIR/pilots.zip" ] && [ ! -f "$GAMEDIR/conf/TotallyOpen/OpenXWA/VolkyTolky_J00.plt" ]; then
  echo "Extracting pilots, this can take a moment..."
  unzip -o -q "$GAMEDIR/pilots.zip" -d "$GAMEDIR/conf/TotallyOpen/OpenXWA/"
fi

# Fn (guide) screenshot: slot 12 = guide, action 232; seed config only when none exists.
XWA_USER_CONF="$GAMEDIR/conf/TotallyOpen/OpenXWA/config.yaml"
mkdir -p "$(dirname "$XWA_USER_CONF")"
if [ ! -f "$XWA_USER_CONF" ]; then
  cat > "$XWA_USER_CONF" <<'XWACFG'
input:
  controller:
    gamepad:
      buttons:
        '1': 'south'
        '2': 'east'
        '3': 'west'
        '4': 'north'
        '5': 'leftshoulder'
        '6': 'rightshoulder'
        '7': 'back'
        '8': 'start'
        '9': 'none'
        '10': 'none'
        '11': 'none'
        '12': 'guide'
        '13': 'none'
        '14': 'none'
        '15': 'none'
        '16': 'none'
      actions:
        - 156
        - 157
        - 114
        - 108
        - 119
        - 93
        - 91
        - 8
        - 13
        - 27
        - 116
        - 232
        - 0
        - 0
        - 0
        - 0
        - 186
        - 184
        - 180
        - 182
XWACFG
  echo "config.yaml olusturuldu (Fn ekran goruntusu: buton 12 = guide, aksiyon 232)"
fi
unset XWA_USER_CONF

# conf backup (first launch only): keep a known-good copy next to conf/ so a
# broken config can be restored. Created once, never overwritten.
if [ -d "$GAMEDIR/conf" ] && [ ! -d "$GAMEDIR/conf.bak" ]; then
  mkdir -p "$GAMEDIR/conf.bak"
  cp -r "$GAMEDIR/conf/." "$GAMEDIR/conf.bak/"
  cat > "$GAMEDIR/read.me" <<'CONFBK'
If your game doesn't start, copy the contents of this conf.bak folder into the conf folder and try.
CONFBK
fi

$ESUDO chmod +x "$GAMEDIR/openxwatr"

# gptokeyb: SDL gamepad in-game; gptokeyb emulates mouse+keys in menus (Select+Start exits).
KBD_EMU=1
if [ "$KBD_EMU" = "1" ]; then
  $GPTOKEYB "openxwatr" -c "$GAMEDIR/volkyxwalltr.gptk" &
else
  $GPTOKEYB "openxwatr" &
fi
GPTOKEYB_PID=$!
pm_platform_helper "$GAMEDIR/openxwatr"

unset DISPLAY
unset LIBGL_ALWAYS_SOFTWARE
# SDL driver zorlamasi kaldirildi (pmcheck); oyun acilmazsa export satirini geri ac
# export SDL_VIDEODRIVER=kmsdrm
export VK_LOADER_DEBUG=error

# DEBUG_GDB=1: oyunu gdb altinda calistirir, cokunce backtrace'i log'a yazar
# (cihazda gdb kuruluysa). Cokme fonksiyonunu bulmak icin.
DEBUG_GDB=0
if [ "$DEBUG_GDB" = "1" ] && command -v gdb >/dev/null 2>&1; then
  gdb -batch -ex "set debuginfod enabled off" -ex "handle SIGPIPE nostop noprint pass" -ex run -ex "bt 30" -ex "x/3i \$pc" -ex "info sharedlibrary" --args ./openxwatr --game-data "$GAMEDIR/gamedata" '"p=VolkyTolky"'
else
  ./openxwatr --game-data "$GAMEDIR/gamedata" '"p=VolkyTolky"'
fi

kill $GPTOKEYB_PID 2>/dev/null
pm_finish
