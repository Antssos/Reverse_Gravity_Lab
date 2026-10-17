# 源码与构建

当前正式游戏为单个[carts/Gravity Lab.p8](<carts/Gravity Lab.p8>)。关卡预览共用同一编译结果，以启动参数选择关卡；collector与二三关桥接预览只替换初始化入口。原CG[carts/walle_eva_creation.p8](carts/walle_eva_creation.p8)保留原路径。

| 目录 | 内容 |
|---|---|
| `game/` | 五关玩法、共享物理、剧情、P单元跳过、结局时间轴 |
| `level5/` | 正式第五关适配/渲染；仍供原型构建使用的来源文件 |
| `data/` | 原始美术、音频、字符表及生成的结局CG流 |
| `carts/` | 正式产物、各关预览和CG源；旧卡带在`archive/` |
| `launchers/` | CMD启动入口 |
| `docs/` | 当前文档和构建清单；旧验收与旧交接在`archive/` |
| `tools/` | 本地构建工具，只有必要改动文件显式跟踪 |

在仓库根目录执行：

```powershell
python src/tools/build_game.py --skip-runtime-check
```

构建生成原CG的无损资源流，复用既有精灵/音频烘焙，整合五关与结局，再做容量、程序调用引用和ROM资源还原核对。所有预览准备完、容量通过后才发布；失败保留之前正式卡带。`--candidate-only`只生成`tmp`候选，不发布。未获用户明确要求，不启动游戏、试听或运行测试。

ROM资源容器使用原精灵和地图的12KiB空间。原素材先编码到容器，开始游戏或恢复基础资源时还原；资源读取使用`0x5e00..0x5eff`的256字节暂存，不覆盖字体和第五关画面缓存。运行不依赖外部文件。源美术仍在`data`，正式卡带的`__gfx__/__map__`不能作为可编辑的美术源。

P入口为`skip_update()`，普通流程与快进共用完成回调；结局入口为`ending_enter(name)`，统一转入`ending_present_begin`。内部接口见[结局呈现](docs/结局呈现.md)与[收尾方案](../plan/1015收尾迭代.md)。

旧版本的测试记录只说明当时产物，不验证本轮版本。[当前构建清单](docs/current-build.json)记录静态结果；[历史五关验收](docs/archive/1014-validation/FIVE_LEVEL_VALIDATION.md)完整保留原日志和截图。

## PNG 发行候选

```powershell
python src/tools/export_release.py --profile png
```

PNG 配置使用 `game/png_release.lua` 的独立精简实现，保留五关、三结局、礼包选择、重力反转、部署和两阶段 Boss 战斗。原版主要美术、标题、角色立绘、仓库素材、音频与结局 CG 无损打包；关卡规模、对白、数值和演出经过调整。去掉自定义菜单、成就和存档，标题按 F 开始，读信后按 F 重新开始。普通构建保留原版实现和存档。

候选位于 `tmp/png-release/game-build.p8`，也可用 `python src/tools/build_game.py --skip-runtime-check --png-release` 只构建候选。导出工具显式选择配置，核对报告与候选摘要，并检查 token、字符数和压缩字节。全部达标后才写入 `src/carts/Gravity Lab.p8.png`，核对 PNG 回读后的代码、ROM 和封面；普通 `.p8` 卡带保持原样。`--profile full` 用完整内容构建独立候选；`--no-build` 复核已构建的所选配置。旧 VM 候选仅供容量研究，可加 `--legacy-png-vm` 构建；它仍然超限。

压缩测量需要 Shrinko8 源码，默认位置为 `tmp/shrinko8`；可用 `SHRINKO8_DIR` 指定构建依赖，导出时可传入 `--shrinko8-dir`。具体结果见 [PNG 精简记录](docs/png-release.md)。
