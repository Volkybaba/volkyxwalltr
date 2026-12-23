**Discord:** https://discord.gg/5xEezr7ku | **Destek / Support:** [Ko-fi](https://ko-fi.com/volkytolky) · [Buy Me a Coffee](https://buymeacoffee.com/volkybaba) · [Patreon](https://patreon.com/volkytolky) · [YouTube](https://youtube.com/@Volkybaba)

![Screenshot](screenshot.png)

## Türkçe

### Notlar

Bu portun üzerine kurulduğu, Star Wars: X-Wing Alliance oyununun açık kaynak yeniden uygulaması OpenXWA ve kullandığı aeron çatısı için [elyosh](https://github.com/elyosh)'a teşekkürler.

Bu port, X-Wing Alliance'ı (1999) Türkçe olarak aarch64 üzerinde yerel olarak çalıştırır, Vulkan ile (upstream SDL3, uyumluluk shim'i yok). Oyun verisi dahil DEĞİLDİR — yasal olarak sahip olduğunuz kopyayı kendiniz sağlamalısınız (kurulum talimatları için port.json'a bakın).

Başlatıcı, ilk çalıştırmada VolkyTolky pilotunu oluşturur (klavye gerekmez) ve Fn düğmesinin ekran görüntüsü alması için kumanda yapılandırmasını hazırlar.

El konsolunda oynamak için eklenen özellikler:
- Fn (guide) düğmesi ekran görüntüsü alır (conf/TotallyOpen/OpenXWA/ içinde frontscreen / moviescreen / flightscreen BMP'leri)
- Sol analog çubuk menülerde, hangarda ve odalarda fare imlecini hareket ettirir
- A tıklar, B Space, X Tab, Y Shift+D (kargo kenetlenmesi)
- R1 hızlandırır, R2 yavaşlatır
- Concourse film kapısı (sağ alt) Cutscene Viewer'ı açar (hikâye filmleri); Back doğrudan hangara döner
- L2 (en yakın düşmanı hedefle) artık Death Star tünel koşusunda oyunu dondurmuyor (HUD hedef görünümü artık tünel modelini çizmeye çalışmıyor)

### Kontroller

| Düğme | Eylem |
|--|--|
| Left analog | Fare imleci (menüler / hangar / odalar) |
| A | Sol tık |
| B | Space |
| X | Tab |
| Y | D + Shift (kargo kenetlenmesi) |
| Start | Enter |
| R1 | ] (hızlandır) |
| R2 | - (yavaşlat) |
| Fn (guide) | Ekran görüntüsü |

### Derleme

Oyun, OpenXWA kaynağından (elyosh) Volkyxwalltr yamalarıyla (sürüm 1.0.5, Türkçe) derlenir. Upstream SDL3 3.4.0 üzerinden yerel aarch64 Vulkan (uyumluluk shim'i yok; özgün full-PBR shader'lar olduğu gibi kullanılır).

git clone https://github.com/elyosh/OpenXWA.git
cd OpenXWA
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXWA_VERSION=0.50
cmake --build build --target OpenXWA -j4

## English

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

## Español

### Notas

Gracias a [elyosh](https://github.com/elyosh) por OpenXWA, la reimplementación de código abierto de Star Wars: X-Wing Alliance en la que se basa este port, y por el framework aeron que utiliza.

Este port ejecuta X-Wing Alliance (1999) en turco, de forma nativa en aarch64, con Vulkan (SDL3 upstream, sin shim de compatibilidad). Los datos del juego NO están incluidos: debes proporcionar tu propia copia legal (consulta las instrucciones de instalación en port.json).

El lanzador crea el piloto VolkyTolky en el primer inicio (sin necesidad de teclado) y prepara la configuración del mando para que el botón Fn tome capturas.

Características añadidas para jugar en portátil:
- El botón Fn (guide) toma capturas (BMP frontscreen / moviescreen / flightscreen en conf/TotallyOpen/OpenXWA/)
- El stick analógico izquierdo mueve el cursor del ratón en menús, hangar y salas
- A hace clic, B es Space, X es Tab, Y es Shift+D (acoplamiento de carga)
- R1 acelera, R2 reduce la velocidad
- La puerta de películas del Concourse (abajo a la derecha) abre el Cutscene Viewer (películas de la historia); Back vuelve directamente al hangar
- L2 (apuntar al enemigo más cercano) ya no congela el juego en la carrera del túnel de la Death Star (la vista de objetivo del HUD ya no intenta renderizar el modelo del túnel)

### Controles

| Botón | Acción |
|--|--|
| Left analog | Cursor del ratón (menús / hangar / salas) |
| A | Clic izquierdo |
| B | Space |
| X | Tab |
| Y | D + Shift (acoplamiento de carga) |
| Start | Enter |
| R1 | ] (acelerar) |
| R2 | - (reducir velocidad) |
| Fn (guide) | Captura de pantalla |

### Compilación

El juego se compila desde el código fuente de OpenXWA (elyosh) con los parches de Volkyxwalltr (versión 1.0.5, turco). Vulkan nativo en aarch64 mediante SDL3 3.4.0 upstream (sin shim de compatibilidad; los shaders full-PBR originales se usan tal cual).

git clone https://github.com/elyosh/OpenXWA.git
cd OpenXWA
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXWA_VERSION=0.50
cmake --build build --target OpenXWA -j4

## Português (BR)

### Notas

Obrigado a [elyosh](https://github.com/elyosh) por OpenXWA, a reimplementação de código aberto de Star Wars: X-Wing Alliance na qual este port se baseia, e pelo framework aeron que ele usa.

Este port executa X-Wing Alliance (1999) em turco, nativamente em aarch64, com Vulkan (SDL3 upstream, sem shim de compatibilidade). Os dados do jogo NÃO estão incluídos — você deve fornecer sua própria cópia legal (veja as instruções de instalação em port.json).

O lançador cria o piloto VolkyTolky na primeira execução (sem precisar de teclado) e prepara a configuração do controle para o botão Fn tirar capturas.

Recursos adicionados para jogar no portátil:
- O botão Fn (guide) tira capturas (BMPs frontscreen / moviescreen / flightscreen em conf/TotallyOpen/OpenXWA/)
- O analógico esquerdo move o cursor do mouse em menus, hangar e salas
- A clica, B é Space, X é Tab, Y é Shift+D (acoplamento de carga)
- R1 acelera, R2 reduz a velocidade
- A porta de filmes do Concourse (canto inferior direito) abre o Cutscene Viewer (filmes da história); Back volta direto ao hangar
- L2 (mirar no inimigo mais próximo) não congela mais o jogo na corrida do túnel da Death Star (a vista de alvo do HUD não tenta mais renderizar o modelo do túnel)

### Controles

| Botão | Ação |
|--|--|
| Left analog | Cursor do mouse (menus / hangar / salas) |
| A | Clique esquerdo |
| B | Space |
| X | Tab |
| Y | D + Shift (acoplamento de carga) |
| Start | Enter |
| R1 | ] (acelerar) |
| R2 | - (reduzir velocidade) |
| Fn (guide) | Captura de tela |

### Compilação

O jogo é compilado a partir do código-fonte do OpenXWA (elyosh) com os patches do Volkyxwalltr (versão 1.0.5, turco). Vulkan nativo em aarch64 via SDL3 3.4.0 upstream (sem shim de compatibilidade; os shaders full-PBR originais são usados como estão).

git clone https://github.com/elyosh/OpenXWA.git
cd OpenXWA
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXWA_VERSION=0.50
cmake --build build --target OpenXWA -j4

## 中文

### 说明

感谢 [elyosh](https://github.com/elyosh) 提供 OpenXWA——本移植所基于的 Star Wars: X-Wing Alliance 开源重新实现——以及它使用的 aeron 框架。

本移植在 aarch64 上原生运行土耳其语版 X-Wing Alliance (1999)，使用 Vulkan（上游 SDL3，无兼容 shim）。游戏数据不包含在内——你必须提供自己合法拥有的副本（安装说明见 port.json）。

启动器在首次运行时创建 VolkyTolky 飞行员（无需键盘），并预置控制器配置，使 Fn 按钮可截图。

为掌机游玩添加的功能：
- Fn (guide) 按钮可截图（conf/TotallyOpen/OpenXWA/ 中的 frontscreen / moviescreen / flightscreen BMP）
- 左模拟摇杆在菜单、机库和房间中移动鼠标光标
- A 点击，B 为 Space，X 为 Tab，Y 为 Shift+D（货物对接）
- R1 加速，R2 减速
- Concourse 电影门（右下）打开 Cutscene Viewer（剧情影片）；Back 直接返回机库
- L2（锁定最近敌人）不再使游戏在 Death Star 隧道飞行中冻结（HUD 目标视图不再尝试渲染隧道模型）

### 操作

| 按钮 | 动作 |
|--|--|
| Left analog | 鼠标光标（菜单 / 机库 / 房间） |
| A | 左键点击 |
| B | Space |
| X | Tab |
| Y | D + Shift（货物对接） |
| Start | Enter |
| R1 | ]（加速） |
| R2 | -（减速） |
| Fn (guide) | 截图 |

### 编译

游戏由 OpenXWA 源码（elyosh）加上 Volkyxwalltr 补丁（版本 1.0.5，土耳其语）构建。通过上游 SDL3 3.4.0 实现原生 aarch64 Vulkan（无兼容 shim；原版 full-PBR 着色器原样使用）。

git clone https://github.com/elyosh/OpenXWA.git
cd OpenXWA
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXWA_VERSION=0.50
cmake --build build --target OpenXWA -j4

## 日本語

### ノート

このポートの基盤である Star Wars: X-Wing Alliance のオープンソース再実装 OpenXWA と、それが使用する aeron フレームワークについて [elyosh](https://github.com/elyosh) に感謝します。

このポートは X-Wing Alliance (1999) をトルコ語で aarch64 ネイティブ実行し、Vulkan で描画します（upstream SDL3、互換シムなし）。ゲームデータは含まれていません — 合法的に所有するコピーを自分で用意してください（インストール手順は port.json を参照）。

ランチャーは初回起動時に VolkyTolky パイロットを作成し（キーボード不要）、Fn ボタンでスクリーンショットを撮れるようコントローラー設定を用意します。

携帯機でのプレイ用に追加された機能：
- Fn (guide) ボタンでスクリーンショットを撮ります（conf/TotallyOpen/OpenXWA/ 内の frontscreen / moviescreen / flightscreen BMP）
- 左アナログスティックでメニュー、格納庫、部屋のマウスカーソルを動かします
- A はクリック、B は Space、X は Tab、Y は Shift+D（貨物ドッキング）
- R1 で加速、R2 で減速します
- Concourse の映画ドア（右下）で Cutscene Viewer（ストーリームービー）を開きます。Back で格納庫に直接戻ります
- L2（最も近い敵をターゲット）は Death Star トンネルランでゲームをフリーズさせなくなりました（HUD のターゲットビューがトンネルモデルを描画しようとしなくなりました）

### 操作

| ボタン | アクション |
|--|--|
| Left analog | マウスカーソル（メニュー / 格納庫 / 部屋） |
| A | 左クリック |
| B | Space |
| X | Tab |
| Y | D + Shift（貨物ドッキング） |
| Start | Enter |
| R1 | ]（加速） |
| R2 | -（減速） |
| Fn (guide) | スクリーンショット |

### コンパイル

ゲームは OpenXWA ソース（elyosh）に Volkyxwalltr パッチ（バージョン 1.0.5、トルコ語）を適用してビルドされます。upstream SDL3 3.4.0 によるネイティブ aarch64 Vulkan（互換シムなし。オリジナルの full-PBR シェーダーをそのまま使用）。

git clone https://github.com/elyosh/OpenXWA.git
cd OpenXWA
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXWA_VERSION=0.50
cmake --build build --target OpenXWA -j4

## 한국어

### 참고 사항

이 포트의 기반인 Star Wars: X-Wing Alliance의 오픈 소스 재구현 OpenXWA과 그것이 사용하는 aeron 프레임워크에 대해 [elyosh](https://github.com/elyosh)에게 감사드립니다.

이 포트는 X-Wing Alliance (1999)를 터키어로 aarch64에서 네이티브로 실행하며, Vulkan으로 렌더링합니다(upstream SDL3, 호환 shim 없음). 게임 데이터는 포함되어 있지 않습니다 — 합법적으로 소유한 복사본을 직접 제공해야 합니다(설치 안내는 port.json 참조).

런처는 첫 실행 시 VolkyTolky 파일럿을 만들고(키보드 불필요) Fn 버튼으로 스크린샷을 찍을 수 있도록 컨트롤러 설정을 준비합니다.

휴대용 플레이를 위해 추가된 기능:
- Fn (guide) 버튼으로 스크린샷을 찍습니다(conf/TotallyOpen/OpenXWA/ 안의 frontscreen / moviescreen / flightscreen BMP)
- 왼쪽 아날로그 스틱으로 메뉴, 격납고, 방에서 마우스 커서를 움직입니다
- A는 클릭, B는 Space, X는 Tab, Y는 Shift+D(화물 도킹)
- R1은 가속, R2는 감속합니다
- Concourse 영화 문(오른쪽 아래)은 Cutscene Viewer(스토리 영상)를 엽니다. Back은 격납고로 바로 돌아갑니다
- L2(가장 가까운 적 조준)는 더 이상 Death Star 터널 비행에서 게임을 멈추게 하지 않습니다(HUD 조준 보기가 터널 모델을 렌더링하려 하지 않음)

### 조작

| 버튼 | 동작 |
|--|--|
| Left analog | 마우스 커서(메뉴 / 격납고 / 방) |
| A | 왼쪽 클릭 |
| B | Space |
| X | Tab |
| Y | D + Shift(화물 도킹) |
| Start | Enter |
| R1 | ] (가속) |
| R2 | - (감속) |
| Fn (guide) | 스크린샷 |

### 컴파일

게임은 OpenXWA 소스(elyosh)에 Volkyxwalltr 패치(버전 1.0.5, 터키어)를 적용해 빌드됩니다. upstream SDL3 3.4.0을 통한 네이티브 aarch64 Vulkan(호환 shim 없음; 오리지널 full-PBR 셰이더를 그대로 사용).

git clone https://github.com/elyosh/OpenXWA.git
cd OpenXWA
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXWA_VERSION=0.50
cmake --build build --target OpenXWA -j4
