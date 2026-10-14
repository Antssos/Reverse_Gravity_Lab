# Reverse Gravity Lab

PICO-8 四关游戏。所有启动脚本集中在 [src/launchers/](src/launchers/)。

## 开始游戏

双击 [run_game.cmd](src/launchers/run_game.cmd) 启动完整游戏。本地运行程序应位于 `pico-8/pico8.exe`；也可以通过环境变量 `PICO8_EXE` 指定安装路径。

| 入口 | 内容 |
|---|---|
| [完整游戏](src/launchers/run_game.cmd) | 从第一关开始 |
| [第二关](src/launchers/preview_level2.cmd) | 第二关独立预览 |
| [第三关](src/launchers/preview_level3_logic.cmd) | 正式卡带直接进入第三关 |
| [第四关](src/launchers/preview_level4.cmd) | 第四关独立预览 |
| [过场](src/launchers/preview_cinematic.cmd) | 第一关过场演出 |

## 1014迭代

当前四关目标依次为50、100、150、200，支持小额交付。E打开礼包，A/D选择、F确认；S在获得奖励后切换部署，W继续反转重力。基础容量25格，容量奖励升至50格。

双击[完整游戏](src/launchers/run_game.cmd)试玩；[黄色拾取无人机](src/launchers/preview_collector.cmd)提供独立能力演示。本轮按用户确认交付单个`.p8`，取消PNG导出要求。

奖励、能力、剧情与音频已通过原生回归，前两关各自完成实际按键自然路线。两条完整四关路线仍待验收，实施规格和验证状态记录在[游戏策划](plan/游戏策划.md)的1014实施章节。

## 目录

| 路径 | 内容 |
|---|---|
| `src/game/` | 玩法、物理、剧情及绘制源码 |
| `src/data/` | 图像、音频及烘焙数据 |
| `src/carts/` | 当前正式卡带和各关预览 |
| `src/carts/archive/` | 历史地图卡带与旧版 PNG 卡带 |
| `src/launchers/` | 所有 CMD 启动入口 |
| `src/docs/` | 流程说明与开发记录 |
| `plan/游戏策划.md` | 唯一进入 Git 的策划案 |
| `plan/level2/`、`level3/`、`level4/` | 本地各关地图、对白和截图 |
| `music/` | 音乐及音效源文件 |

[源码说明](src/README.md)介绍构建及预览用途；[游戏策划](plan/游戏策划.md)记录关卡设计；当前玩法见[第三、四关流程](src/docs/第三四关流程.md)。

## 本地开发文件

`src/tests/` 和 `src/tools/` 保留在本地，已加入 Git 忽略并停止跟踪。新克隆的仓库需要另行复制这两个目录才能构建或运行开发测试。在当前工作区根目录执行 `python src/tools/build_game.py` 可更新正式卡带。

`pico-8/`、`tmp/`、`.tmp/`、`pic/`、本地工具配置和对话附件也按现有忽略规则保留。临时文件归档及恢复清单位于 `tmp/workspace-organization-2026-10-14/`。
