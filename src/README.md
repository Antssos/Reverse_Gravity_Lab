# 源码与构建

当前正式游戏为单个[carts/practice.p8](carts/practice.p8)。关卡预览共用同一编译结果，以启动参数选择关卡；collector与二三关桥接预览只替换初始化入口。原CG[carts/walle_eva_creation.p8](carts/walle_eva_creation.p8)保留原路径。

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
