# Reverse Gravity Lab

PICO-8 单卡五关游戏。源码与正式卡带在当前 main 分支维护。

已交付单张 [Gravity Lab.p8.png](<src/carts/Gravity Lab.p8.png>)，保留原版五关地图、物理、Boss 规则和游戏内 UI。按要求依次移除菜单、存档、成就、四五关演出、Martius 分支及对白剧情；第一关跟随无人机、全部过场和对白已删除，结局只保留结果 UI；平台、充电仓与重力仪恢复原像素，背景恢复原版 16 色并保留 2×2 像素块压缩；Luna、Terra、Sol 判定保留。加载 PNG 即从第一关开始，无外部资源。容量及核对范围见 [PNG 发行说明](src/docs/png-release.md)。

以下按键、剧情与启动器说明对应完整 `.p8` 版；PNG 版没有 P 菜单、对白、信件或存档，F 保留交互、选择确认和失败重试，结局按 F 重新开始。

双击 [完整游戏](src/launchers/run_game.cmd) 从第一关开始。本仓库不包含 PICO-8 商业运行时，请自行准备 PICO-8 并将路径放入 `PICO8_EXE` 环境变量或本地 `pico-8/pico8.exe`（已忽略，不入库），也可直接在 PICO-8 中加载 [Gravity Lab.p8](<src/carts/Gravity Lab.p8>) 或独立版 [Gravity Lab.p8.png](<src/carts/Gravity Lab.p8.png>)。正式产物运行时无需外部图片、音频或其他卡带。

| 按键 | 行为 |
|---|---|
| A / D | 移动；弹窗左右选择 |
| 空格 | 跳跃 |
| W | 解锁后反转重力，保留速度 |
| F | 附近交互优先，其次通知；对白继续、选项确认、读信和重启；第五关部署时射击 |
| S | 获得第三份礼包后切换部署 |
| P | 打开游戏菜单 |

前四关交电目标为50、100、150、200。第五关Boss三阶段血量100、100、999；最后一阶段是终局演出。炮台每次射击消耗5电，命中伤害10，射击间隔30帧。四份礼包全部接受且未过期进入Terra，否则完成第五关进入Sol；第三关选择GET OUT进入Luna。

三结局共享原色CG、字幕、署名与EVE信件。每段字幕显示10秒，署名显示10秒；进入画面50秒后可按F打开信件，再按F确认。读完三封信解锁未送达信件成就。按P打开菜单，可通过选关重新进入关卡。结局画面前有2秒黑屏。

| 入口 | 内容 |
|---|---|
| [第二关](src/launchers/preview_level2.cmd) | 同一正式卡带的第二关入口 |
| [第三关](src/launchers/preview_level3_logic.cmd) | 同一正式卡带的第三关入口 |
| [第四关](src/launchers/preview_level4.cmd) | 同一正式卡带的第四关入口 |
| [第五关](src/launchers/preview_level5.cmd) | 预置能力的Boss预览 |
| [二三关衔接](src/launchers/preview_level23_bridge.cmd) | 扫描、监控与音乐交接 |

## 构建与维护

若需在本地打包 Windows 单文件版，可先设置 `PICO8_EXE`（或将 PICO-8 放在已忽略的 `pico-8/` 目录），再运行 `python src/tools/package_windows.py`（输出到已忽略的 `dist/`）。注意：此类封装包含本地 PICO-8 引擎，依据 PICO-8 许可协议仅供个人本机使用，不得作为公开游戏发行版分发；对外发行应使用 PICO-8 原生导出或直接分发 `.p8` / `.p8.png`。

```powershell
python src/tools/build_game.py --skip-runtime-check
```

仅在用户明确要求时运行测试；默认构建跳过游戏启动，容量与素材生成照常执行。原生模拟检查、性能采样和本轮限制见[2026-10-17审核记录](src/docs/audit-2026-10-17.md)。

`src/game`保存逻辑；`src/level5`保存正式适配和渲染及有引用的原型来源；`src/data`保存素材；`src/carts`保存正式、预览和原CG；`src/launchers`保存启动脚本；`src/docs`保存当前说明，历史验收集中在其`archive`目录；`plan`保存策划。本地日志、截图和本轮临时交接放`tmp`。

卡带的精灵/地图ROM现在存放无损压缩资源，运行时恢复原素材。请编辑源码和`src/data`，不要在编译卡带内直接编辑精灵表。原CG仍为 [walle_eva_creation.p8](src/carts/walle_eva_creation.p8)。

`tools`和`tests`仍按规则忽略；必要且实际改动的构建助手单独跟踪。完整重建还需要本地既有烘焙依赖及PICO-8；没有把整个工具目录或运行时加入Git。

[游戏策划](plan/游戏策划.md) · [源码说明](src/README.md) · [结局呈现](src/docs/结局呈现.md) · [历史验收](src/docs/archive/1014-validation/FIVE_LEVEL_VALIDATION.md)

指定现有卡带封装（不重建）：`python src/tools/package_windows.py --cart "卡带路径" --runtime "引擎目录" --output "输出.exe"`。启动器在游戏窗口位于前台时拦截 Esc，其他窗口不受影响。

手柄版 EXE 支持 Windows XInput 手柄（Xbox 及兼容模式）。左摇杆／十字键移动、菜单选择；A 跳跃；B 反重力；X 交互、确认或射击；Y 切换部署；Start（Xbox Menu ≡）对应 P 打开菜单，X 确认。仅游戏前台接收映射，断开手柄或切换窗口会释放按键。其他类型手柄需启用 XInput 兼容模式。
