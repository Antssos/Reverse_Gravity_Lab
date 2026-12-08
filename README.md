# Reverse Gravity Lab

基于 PICO-8 开发的单卡五关重力反转解谜平台游戏（2026 Rhynic GameJam 作品）。

## 发行版本

仓库内提供两个独立可运行的正式卡带，无需任何外部图片或音频资源：

- **[Gravity Lab.p8](<src/carts/Gravity Lab.p8>)**：完整版单卡，包含全部五关、剧情对白、菜单选关、成就照片墙与三结局演出。
- **[Gravity Lab.p8.png](<src/carts/Gravity Lab.p8.png>)**：独立单张 PNG 卡带，保留原版五关地图、物理、Boss 战与 `Luna` / `Terra` / `Sol` 结局判定，加载即从第一关开始。

## 运行方式

在 PICO-8 中直接加载上述 `.p8` 或 `.p8.png` 卡带即可游玩。

Windows 下也可设置环境变量 `PICO8_EXE` 指向本地 `pico8.exe`（或将其放入本地 `pico-8/pico8.exe`），双击 [run_game.cmd](src/launchers/run_game.cmd) 启动。

## 操作说明

| 按键 | 功能 |
|---|---|
| `A` / `D` | 左右移动；弹窗左右选择 |
| `Space` | 跳跃 |
| `W` | 解锁后反转重力（保留当前速度） |
| `F` | 交互、对白推进、选项确认、第五关部署时射击 |
| `S` | 获得第三份礼包后切换部署模式 |
| `P` | 打开游戏菜单（完整版） |

## 玩法与结局

- **前四关**：收集电池并向充电仓交电，目标分别为 `50` / `100` / `150` / `200`。
- **第五关**：Boss 战与终局演出，炮台每次射击消耗 `5` 电、造成 `10` 点伤害。
- **三结局**：
  - **Luna**：第三关选择 `GET OUT`。
  - **Terra**：接受全部四份礼包且未过期，并完成第五关。
  - **Sol**：未满足 `Terra` 条件时完成第五关。

## 目录结构

| 目录 | 说明 |
|---|---|
| `src/carts/` | 正式卡带、关卡预览入口与结局 CG 原稿 |
| `src/game/` | 五关玩法、物理、剧情、菜单与结局逻辑 |
| `src/level5/` | 第五关 Boss 战与渲染模块 |
| `src/data/` | 原始美术、音频与字符数据 |
| `src/launchers/` | Windows 快速启动脚本 |
| `src/tools/` | 构建与 PNG 导出工具 |
| `music/` | 原创 BGM 与音效 PICO-8 源文件 |
| `demo/` | 展板、海报与界面预览图 |
| `plan/` | 游戏策划与文案汇总 |

## 从源码构建

```powershell
# 构建完整版 .p8 卡带
python src/tools/build_game.py --skip-runtime-check

# 导出独立 .p8.png 发行版
python src/tools/export_release.py --profile png
```
