# 源码与试玩入口

正式 P8 已接入四关，复用现有工业美术、角色、无人机和头像。第三关新增对白与 A/D 分支，第四关沿用仓库地图，完成反杀供电后直接黑屏。

## 双击启动

| 入口 | 内容 |
|---|---|
| [run_game.cmd](run_game.cmd) | 四关正式 P8 卡带 |
| [preview_level3_logic.cmd](preview_level3_logic.cmd) | 正式卡带第三关逻辑试玩 |
| [preview_level2.cmd](preview_level2.cmd) | 第二关独立试玩 |
| [preview_level3.cmd](preview_level3.cmd) | 第三关独立试玩 |
| [preview_level4.cmd](preview_level4.cmd) | 第四关独立试玩，入口 0 格 |
| [preview_cinematic.cmd](preview_cinematic.cmd) | 过场预览 |
| [preview_map.cmd](preview_map.cmd) | 历史地图预览 |

## 目录

| 目录 | 内容 |
|---|---|
| `game/` | 四关玩法、过场、工业绘制和对白逻辑 |
| `data/` | 美术、音频、机器人数据、对白及标题/教学烘焙数据 |
| `tools/` | 构建、素材烘焙、截图导出和卡带检查脚本 |
| `tests/` | Python 原生测试与 Lua 测试夹具 |
| `carts/` | 正式 P8、PNG 卡带和各关生成预览 |
| `docs/` | 第二关说明、共用物理约定和历史开发记录 |

修改玩法请编辑 `game/`，不要直接改 `carts/` 中的生成文件。临时测试卡带和截图输出到仓库根目录的 `tmp/`。

## 构建

在仓库根目录执行：

```powershell
python src/tools/build_game.py
python src/tools/build_level2_preview.py
python src/tools/build_level3.py
```

输出分别为 `src/carts/practice.p8`、`level2_preview.p8`、`level3_preview.p8`。正式入口使用 P8；PNG 导出仍受压缩容量限制，`practice.p8.png` 保留旧的第一、二关版本。

四关正式卡带为 8178/8192 token、64317/65535 字符。构建默认应用复用与缓存优化，超限时保留已有正式 P8。本轮流程和验证见 [第三、四关说明](docs/第三四关流程.md)；此前压缩记录见 [三关逻辑单卡带](docs/token-optimization-2026-10-14.md)。

`build_game.py` 会烘焙工业图块和标题画面。机器人、头像素材的专项工具位于 `tools/`，仅在修改对应素材时运行。

## 当前验证入口

完整压缩卡带使用 `tests/verify_token_cart.py`，验证命令见上述记录。以下命令用于各关可读源码及独立预览：

```powershell
python src/tests/test_level2.py
python src/tests/test_briefing.py
python src/tests/test_skip.py
python src/tests/verify_industrial.py
python src/tests/test_level3.py --case contracts
python src/tests/test_level3.py --case map
python src/tests/test_level3.py --case aircraft
python src/tests/test_level3.py --case second
```

第三关旧版 `natural`、`routes`、`windows` 和使用旧自动路线的 `smoke` 用例保留作历史参考，不作为当前地图验收入口。

## 文档与全景

- [早期第三关说明](docs/archive/LEVEL3.md)
- [早期第三关验证记录](docs/archive/LEVEL3_VALIDATION.md)
- [共用物理约定](docs/物理与关卡复用约定.md)
- [第二关说明](docs/第二关试玩说明.md)
- [历史开发记录](docs/history.md)

```powershell
python src/tools/capture_level3.py
python src/tools/capture_industrial.py
```

第三关全景输出到 `plan/level3-native-panorama*.png`，工业关卡截图输出到 `tmp/`。

第一关的 `draw_speech`、`dialogue_page` 和 `key_pressed` 是各关共用的对话与输入框架；第一关教学卡片现在实时绘制，旧 `tutorial_frames.lua` 仅保留为历史数据。第二、三关边界搅碎刀改为扣 10 格电并提供 1 秒伤害无敌，存活时回弹到地图内。

本轮回归入口：`tests/test_shared_dialogue_art.py`（对白及连续旋转像素）、`tests/test_blade_damage.py`（搅碎刀伤害）和 `tests/test_dialogue_input.py`（翻页输入）。

继续和死亡重试统一按 F，旧 X 键不再触发。第二关完成后逐行显示五句英文过场，每行间隔 3 秒，15 秒后才出现 F 继续提示；提前按住 F 不会跳过。过场开始淡出第二关音乐，再淡入第三关音乐，进入第三关时保持播放进度。原生回归：`python src/tests/test_f_transition.py`。

第三关完成后依次显示 Dr.Red 对白、Eva 对白和完整爆炸演出，再进入黑屏选择。第四关固定从原第三关充电仓位置出生与重生，保留右上爆破口废墟；按 P 可跳至第四关交电后的黑屏。过场五行之间留一行空白。
