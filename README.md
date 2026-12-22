**Discord:** https://discord.gg/5xEezr7ku | **Destek / Support:** [Ko-fi](https://ko-fi.com/volkytolky) · [Buy Me a Coffee](https://buymeacoffee.com/volkybaba) · [Patreon](https://patreon.com/volkytolky) · [YouTube](https://youtube.com/@Volkybaba)

## Notes

Thanks to [elyosh](https://github.com/elyosh) for OpenXWA, the open-source
reimplementation of Star Wars: X-Wing Alliance that this port is built
on, and for the aeron framework it uses.

This port runs X-Wing Alliance (1999) in Turkish, natively on aarch64
with Vulkan (upstream SDL3, no compatibility shim). Game data is NOT
included — you must provide your own legally owned copy (see the
install instructions in port.json).

The launcher creates the VolkyTolky pilot on first run (no keyboard
needed) and seeds the controller config so the Fn button takes
screenshots.

Features added for handheld play:
- Fn (guide) button takes screenshots (frontscreen / moviescreen /
  flightscreen BMPs in conf/TotallyOpen/OpenXWA/)
- Left analog stick moves the mouse cursor in menus, hangar and rooms
- A clicks, B is Space, X is Tab, Y is Shift+D (cargo docking)
- R1 speeds up, R2 slows down
- Concourse film door (bottom-right) opens the Cutscene Viewer (story
  films); Back returns straight to the hangar
- L2 (target nearest enemy) no longer freezes the game in the Death
  Star tunnel run (the HUD target view no longer tries to render the
  tunnel model)

## Controls

| Button | Action |
|--|--|
| Left analog | Mouse cursor (menus / hangar / rooms) |
| A | Left click |
| B | Space |
| X | Tab |
| Y | D + Shift (cargo docking) |
| Start | Enter |
| R1 | ] (speed up) |
| R2 | - (slow down) |
| Fn (guide) | Screenshot |

## Compile

The game is built from the OpenXWA source (elyosh) with the Volkyxwalltr
patches (version 1.0.5, Turkish). Native aarch64 Vulkan via upstream SDL3
3.4.0 (no compatibility shim; the original full-PBR shaders are used
as-is).

git clone https://github.com/elyosh/OpenXWA.git
cd OpenXWA
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXWA_VERSION=0.50
cmake --build build --target OpenXWA -j4
