# GameJam · Reverse Gravity Lab

使用 PICO-8 开发的四关游戏。双击 [src/run_game.cmd](src/run_game.cmd) 启动当前正式卡带。

## 常用入口

| 用途 | 入口 |
|---|---|
| 启动完整游戏 | [src/run_game.cmd](src/run_game.cmd) |
| 第三关试玩 | [src/preview_level3_logic.cmd](src/preview_level3_logic.cmd) |
| 第四关试玩 | [src/preview_level4.cmd](src/preview_level4.cmd) |
| 构建、测试与各关预览 | [源码说明](src/README.md) |
| 当前策划 | [游戏策划](plan/游戏策划.md) |
| 第三、四关流程 | [流程说明](src/docs/第三四关流程.md) |
| 地图与截图 | [素材索引](plan/README.md) |

## 工作区目录

| 目录 | 用途 |
|---|---|
| `src/game/` | 玩法、物理、剧情和绘制源码 |
| `src/data/` | 构建使用的图像、音频和烘焙数据 |
| `src/carts/` | 正式卡带及独立预览；文件由构建脚本生成 |
| `src/tools/`、`src/tests/` | 构建与回归检查 |
| `src/docs/` | 开发说明，早期第三关记录放在 `archive/` |
| `plan/` | 策划、对白、地图参考及关卡全景 |
| `music/` | 各关 BGM 和爆炸音效的源卡带与试听文件 |
| `pic/` | 本地图片素材 |
| `teach/` | 本地课程资料 |
| `pico-8/` | 本地 PICO-8 运行程序 |
| `tmp/` | 当前构建、测试日志、截图及历史产物归档 |
| `.tmp/` | 音频分析依赖、缓存及早期实验归档 |
| `.codex/`、`.codex-remote-attachments/` | 本地工具文件与对话附件 |

在仓库根目录运行 `python src/tools/build_game.py` 生成正式卡带。修改游戏请编辑 `src/game/`；启动、构建脚本保留现有路径。

## 临时文件与历史记录

2026-10-14 整理时，超过一小时的散落临时文件归档到 `tmp/archive/2026-10-14/` 和 `.tmp/archive/2026-10-14/`。归档采用移动方式，保留完整内容；当前构建输入、基线目录、依赖及被程序占用的文件保留原位。

移动清单与 SHA-256 校验记录位于本地 `tmp/workspace-organization-2026-10-14/moves.json`，可按其中的 `from`、`to` 路径逐个恢复。当前未提交的玩法、策划和截图修改继续保留。
