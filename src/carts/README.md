# 游戏卡带

| 文件 | 用途 |
|---|---|
| `Gravity Lab.p8` | 五关正式单卡，包含Luna、Terra、Sol |
| `level2_preview.p8`、`level3_preview.p8`、`level5_preview.p8` | 同一五关编译结果，启动参数选择关卡 |
| `collector_preview.p8` | 预置能力的第五关拾取无人机入口 |
| `level23_bridge_preview.p8` | 二三关扫描与监控入口 |
| `walle_eva_creation.p8` | 三结局共用CG原稿，路径和像素保留 |
| `archive/` | 历史地图、旧PNG及合并前第五关原型 |

从[启动目录](../launchers/)打开。正式游戏不切换卡带，不要求外部资源。

此前简化地图、逻辑和 UI 的 PNG 已撤回至 `archive/rejected-compact-2026-10-18.p8.png`，不能作为正式 PNG 发行版。当前保留原版玩法与 UI 的 PNG 候选尚未达到容量要求，见 [发行说明](../docs/png-release.md)。

`Gravity Lab.p8`中的精灵/地图ROM承载压缩数据，启动后恢复原美术；编辑素材请修改`src/data`或原CG，再重新构建。说明与静态结果见[源码说明](../README.md)和[当前构建清单](../docs/current-build.json)。
