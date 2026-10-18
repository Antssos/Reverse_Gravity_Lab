# 游戏卡带

| 文件 | 用途 |
|---|---|
| `Gravity Lab.p8.png` | 单张独立资源 PNG，原版五关地图、玩法和游戏内 UI；移除菜单、存档、成就、四五关演出、Martius 分支及对白剧情 |
| `Gravity Lab.p8` | 五关正式单卡，包含Luna、Terra、Sol |
| `level2_preview.p8`、`level3_preview.p8`、`level5_preview.p8` | 同一五关编译结果，启动参数选择关卡 |
| `collector_preview.p8` | 预置能力的第五关拾取无人机入口 |
| `level23_bridge_preview.p8` | 二三关扫描与监控入口 |
| `walle_eva_creation.p8` | 三结局共用CG原稿，路径和像素保留 |
| `archive/` | 历史地图、旧PNG及合并前第五关原型 |

从[启动目录](../launchers/)打开。正式游戏不切换卡带，不要求外部资源。

`Gravity Lab.p8.png` 是本轮交付：无需外部资源，使用 PICO-8 加载即可。第一关跟随无人机、全部过场与对白已删除，结局仅显示结果；平台、充电仓及重力仪恢复原像素，背景恢复原版 16 色（仍保留 2×2 像素块压缩）；机器人、电池和 UI 字体保留原像素。礼包选择与 Luna、Terra、Sol 判定保留。容量和静态核对见 [发行说明](../docs/png-release.md)。此前改写地图、逻辑和 UI 的错误 PNG 仍保存在 `archive/rejected-compact-2026-10-18.p8.png`，不属于正式发行版。

`Gravity Lab.p8`中的精灵/地图ROM承载压缩数据，启动后恢复原美术；编辑素材请修改`src/data`或原CG，再重新构建。说明与静态结果见[源码说明](../README.md)和[当前构建清单](../docs/current-build.json)。
