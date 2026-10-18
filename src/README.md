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

## 单张 PNG 发行

[Gravity Lab.p8.png](<carts/Gravity Lab.p8.png>) 使用原版五关地图、物理、礼包、Boss 规则和游戏内 HUD。按用户要求依次删除菜单、整个存档系统、成就、第四到第五关演出、Martius 分支及对白剧情；保留 Luna、Terra、Sol 的原有判定。另已删除第一关跟随无人机及所有剩余过场。无菜单、选关、设置或持久进度，启动直接进入第一关。

```powershell
python src/tools/export_release.py --profile png
```

导出命令使用 `--skip-runtime-check`，重新烘焙素材、执行六步删除、压缩、容量检查、源函数与资源还原核对，再导出 PNG 并回读代码、ROM 和封面。只构建候选可用 `python src/tools/build_game.py --skip-runtime-check --png-release --candidate-only --candidate-dir=tmp/png-release`；导出已有候选可加 `--no-build`。原版 `.p8` 的完整流程不经过这些删除。

平台、充电仓、重力仪圆盘和重力装置恢复原像素与颜色。背景恢复原版 16 色并保留 2×2 像素块压缩，其余装饰/头像仍为 7 色；结局只显示名称和重启按钮。机器人九种姿态、电池图标、自定义 UI 字体保持原像素。原美术源文件保持原样。程序和音频压入单卡 ROM，启动时还原，不依赖外部文件。ROM 的精灵、地图、音效区不能直接当作可编辑素材。

压缩测量需要 Shrinko8，默认位置 `tmp/shrinko8`，可通过 `SHRINKO8_DIR` 或 `--shrinko8-dir` 指定。构建还需要本地 PICO-8 烘焙素材。上一版启动修复的运行记录仅对应当时版本；本轮按要求仅构建和静态核对，没有运行游戏测试。容量及核对明细见 [PNG 发行记录](docs/png-release.md) 和 [导出报告](docs/release-export.json)。
