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

PNG 构建直接组装原版五关源码，保留原地图、物理、礼包、Boss 规则和 UI，包括菜单、选关、HUD、对白框、设置及成就。移除了上一版独立精简玩法实现。现在只缩短动画和剧情演出，将结局 CG 降为 64×64 再放大显示；保留原字体和交互组件。

构建在演出处理前后核对 247 个受保护函数、完整关卡配置和 UI 数据。初始化仅移除外部存档镜像读取，仍使用原版 cartdata；第二到第三关只调整过场时钟。原版可编辑地图、玩法与 UI 源文件保持原样。核对详情见 `tmp/png-release/preservation.json`，同样写入导出报告。

当前候选是 `tmp/png-release/game-build.p8`。token 和字符数达标，压缩代码仍超过单张 PNG 的 15,616 字节限制，所以没有导出新的 `.p8.png`。旧简化版已从发行路径撤下并存入 `carts/archive/rejected-compact-2026-10-18.p8.png`；它不符合此次保留要求。

可用 `python src/tools/build_game.py --skip-runtime-check --png-release` 重建候选；`--no-build` 复核现有候选。PNG 导出必须带原版保留报告，旧精简实现及删除菜单/成就的候选会被拒绝。普通 `.p8` 构建仍使用原有完整游戏流程。

压缩测量需要 Shrinko8，默认位置 `tmp/shrinko8`，可通过 `SHRINKO8_DIR` 或导出参数 `--shrinko8-dir` 指定。结果与限制见 [PNG 发行记录](docs/png-release.md)。
