# 源码与试玩

五关正式卡带为 [carts/practice.p8](carts/practice.p8)，完整游戏从 [launchers/run_game.cmd](launchers/run_game.cmd) 启动。

## 启动入口

所有 CMD 文件位于 `launchers/`。脚本会定位到 `src/`，使用仓库根目录的 `pico-8/pico8.exe`；设置 `PICO8_EXE` 可覆盖运行程序路径。

| 脚本 | 用途 |
|---|---|
| [run_game.cmd](launchers/run_game.cmd) | 完整五关游戏 |
| [preview_level2.cmd](launchers/preview_level2.cmd) | 第二关独立预览 |
| [preview_level3_logic.cmd](launchers/preview_level3_logic.cmd) | 正式卡带第三关试玩 |
| [preview_level3.cmd](launchers/preview_level3.cmd) | 第三关独立预览 |
| [preview_level3_art.cmd](launchers/preview_level3_art.cmd) | 第三关独立美术预览 |
| [preview_level4.cmd](launchers/preview_level4.cmd) | 第四关独立预览 |
| [preview_level5.cmd](launchers/preview_level5.cmd) | 正式卡带第五关快速测试 |
| [preview_level23_bridge.cmd](launchers/preview_level23_bridge.cmd) | 二、三关衔接预览 |
| [preview_cinematic.cmd](launchers/preview_cinematic.cmd) | 第一关过场预览 |
| [preview_map.cmd](launchers/preview_map.cmd) | 归档地图预览 |

## 1014迭代入口

- [完整五关](launchers/run_game.cmd)
- [黄色拾取无人机](launchers/preview_collector.cmd)

完整游戏与各关预览共用同一份编译结果，预览通过启动参数选择关卡。拾取无人机预览从第五关开始，预置第四关的拾取无人机奖励，保留实际移动、收集、供电和Boss战。

## 文件维护

编辑 `game/` 中的玩法源码和 `data/` 中的素材。`carts/` 保存构建结果，历史版本集中在 `carts/archive/`；启动脚本已使用对应的新路径。

`tools/` 与 `tests/` 是本地开发辅助目录，已从 Git 跟踪中移除并加入忽略规则。现有文件和未提交修改均保留；复制工作区时可按开发需要一起复制。

## 本地构建与检查

在仓库根目录运行：

```powershell
python src/tools/build_game.py
```

构建刷新`carts/practice.p8`、第二/三/五关预览、衔接预览及`carts/collector_preview.p8`。`build_level2_preview.py`和`build_level3.py`调用同一套完整构建。容量或原生启动检查失败时保留此前正式卡带；使用`--candidate-only`可仅更新工作区`tmp/`中的候选文件。本轮交付格式为单个`.p8`，用户已取消PNG导出要求。

原生回归使用本地 PICO-8，例如：

```powershell
python src/tests/test_warehouse_music.py
```

## 说明文档

- [第三、四关流程](docs/第三四关流程.md)
- [第二关试玩说明](docs/第二关试玩说明.md)
- [物理与关卡复用约定](docs/物理与关卡复用约定.md)
- [历史开发记录](docs/history.md)
- [早期第三关记录](docs/archive/README.md)
- [游戏策划](../plan/游戏策划.md)

第五关已合入正式卡带，不使用 `load()` 切换卡带。整合源码由 `level5/assembler.py` 选取第五关业务，并复用主游戏的物理、输入和资源；`level5/integrated_render.lua` 提供正式版绘制。此前独立原型卡带和 PNG 位于 `carts/archive/level5-prototype/`。

礼包使用 F：附近交互优先；无交互物体时打开居中弹窗，再按 F 领取固定能力。弹窗暂停游戏，剧情与演出期间不可打开。E 不再承担操作。GET OUT / RETURN 复用同一弹窗，A/D 选择、F 确认。

通知铃铛与电量条同步显示，固定在原最小礼物HUD的位置；灰色常驻，待领取时每秒闪烁一次并显示F，领取后恢复灰色并隐藏提示。按用户要求，后续仅在明确要求测试时运行测试；构建可使用`--skip-runtime-check`跳过运行检查。

礼包恢复为ACCEPT / REJECT：F打开，A/D选择，F确认。拒绝后奖励作废；第三关礼包的REJECT会叠加EVE定时提醒，按F返回选择，必须ACCEPT才能关闭通知。提醒与通知期间世界保持暂停。
