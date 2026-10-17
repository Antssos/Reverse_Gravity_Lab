# PNG 发行修正记录

2026-10-18，用户明确要求保留原版地图、逻辑与 UI；可删减动画、压缩画质和重写过长剧情。上一版 `bc389c3` 另写了关卡、玩法和界面，不符合要求，已撤回。历史文件位于 `src/carts/archive/rejected-compact-2026-10-18.p8.png`，不再放在正式发行路径。

## 当前实现

`--png-release` 现在组装原版游戏源码，不再使用独立精简玩法。前四关地图与交付目标 50/100/150/200、碰撞、移动平台、重力翻转、电池、礼包、部署、收集、轰炸机与第五关 Boss 规则均沿用原版。菜单、选关、HUD、对白框、礼包弹窗、设置、成就与署名继续使用原 UI 代码。

本轮只做这些内容调整：

- 第一关事故动画缩至 120 帧，保留后续标题和关卡回调。
- 二三关过场加速，继续等待原资源加载完成和 F 确认。
- 四五关转场、Boss 阶段过场和终局飞行改为短演出及对白，继续调用原阶段和结局回调。
- 结局 CG 用 64×64 采样再放大到 128×128。原美术源文件保持原样。
- 去掉外部目录存档镜像，保留原版 cartdata、菜单和进度逻辑。

删除上一版 `src/game/png_release.lua`、`src/tools/build_png_release.py` 的替代实现。新演出处理位于 `src/tools/png_presentations.py`；普通完整版构建不经过该处理。

## 保留核对

演出处理前后逐项比较 247 个受保护函数的函数体，包括关卡初始化、布局、物理、礼包、Boss 和 UI 函数；并比较完整 `level`、`third`、`fifth_config`、`lab` 配置，以及菜单标签和选关数据。初始化与第二关更新的例外只允许移除外部存档镜像、改变过场时钟，额外变化会拒绝构建。报告同时记录可编辑玩法与 UI 源文件摘要。

VM 编译的程序引用核对通过：483 个程序、271 个不同调用目标，没有未解析调用。基础精灵、地图、选关路线和降采样后的 CG 均通过构建还原核对。这里的 CG 一致性针对允许降采样后的候选，不声称与原版分辨率相同。

以上均为静态构建核对，不是游戏运行验证。按项目约定，本轮没有启动游戏、试听或执行通关测试。

## 容量现状

| 指标 | 原版保留候选 | 上限 |
|---|---:|---:|
| token | 7,139 | 8,192 |
| 代码字符 | 63,762 | 65,535 |
| 压缩代码字节 | 36,041 | 15,616 |

候选仍超过压缩容量 20,425 字节，不能作为标准单张 PNG 发行。当前没有符合本轮要求的新 `.p8.png`；这项交付尚未完成。此前精简版的 10,298 字节不能作为本轮进展，因为它替换了用户要求保留的地图、逻辑和 UI。

可供人工审阅的原版保留候选为 [png-original-preserved.p8](../carts/archive/png-original-preserved.p8)，它是 `.p8`，不是已完成的 PNG。构建候选同时位于 `tmp/png-release/game-build.p8`，报告见 [release-export.json](release-export.json)。核对明细同时位于 `tmp/png-release/preservation.json`。导出器要求原版保留报告，全部容量达标后才允许写出 PNG，并回读核对代码、ROM 与封面。

```powershell
python src/tools/export_release.py --profile png
```

上述命令会构建并如实报告容量失败；它使用 `--skip-runtime-check`。只生成候选可用 `python src/tools/build_game.py --skip-runtime-check --png-release`。旧 VM 容量研究选项 `--legacy-png-vm` 不满足当前保留约束，不能通过 PNG 导出保护。

`png-byte-breakdown.json` 与 `png-optimization.json` 保留此前方案的数据，不代表本轮候选。
