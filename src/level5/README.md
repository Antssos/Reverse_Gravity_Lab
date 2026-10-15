# 第五关：重返重力实验室

正式入口为单个 [practice.p8](../carts/practice.p8)，包含完整第一至第五关。第五关快速测试使用 [preview_level5.cmd](../launchers/preview_level5.cmd)，预设容量50格、反弹及部署能力；正式流程按实际奖励继承。

## 操作

| 按键 | 行为 |
|---|---|
| A / D | 普通移动；奖励页选项 |
| 空格 | 普通模式跳跃；部署后逐发射击 |
| W | 反转重力，保留弹体速度，冷却1秒 |
| F | 在左上充电仓倒置落脚后供电；对白继续；死亡重生 |
| E | 领取第四关礼包 |
| S | 已解锁后，在落脚面上进入或退出部署 |
| P | 测试用跳至 Boss 击败演出 |

## 玩法

复用第二关192×225实验室地图。炮台随右侧升降平台移动，向左平抛实体炸弹；左上原充电仓提供供电。Boss为60架小型两翅无人机组成的球形蜂群，按四个标记点巡航，无视平台。

默认Boss 200血，炮台可存50格，每发消耗1格、命中扣2血，射击冷却12帧。只有炮弹和反转后的敌方炸弹可伤害Boss。没有部署能力的路线通过W反击。第四关礼包可选择总血量减半，或黄色拾取无人机；中途减半保留已造成的伤害。

部署固定在落脚面上，显示全图、炮弹余量和射击提示。电量条与Boss血条间隔4px，名字和血量显示在血条下面。礼物与E作为整体缩放：最小状态与电量条等高、顶边对齐，最大向四边各扩2px，中心固定，周期90帧。过场中隐藏HUD。

死亡保留奖励与能力，恢复第五关入口背包、重力，重置Boss、炮台和弹体。完整看过的开场对白跳过。击败后完整播放160帧爆炸和烟雾，接EVE救援及TRUE END；F从第一关重开整轮。

## 开发

`src/game/level5.lua`保存第五关业务与平衡参数；`assembler.py`将其接入主构建，复用主游戏输入、物理、部署与收集；`integrated_render.lua`负责正式版缓存绘制。

在仓库根目录执行 `python src/tools/build_game.py` 或 `python src/level5/build.py` 构建完整五关卡带。`tools/`、`tests/`继续按项目约定保留在本地并忽略Git。

原型素材、共享快照及`reuse.json`保留作来源记录；旧原型卡带及PNG位于`src/carts/archive/level5-prototype/`。使用`python src/level5/build.py --prototype`会把独立原型输出到`tmp/level5/`，不会覆盖正式入口。

[正式版画面](previews/integrated-contact-sheet.png) · [验收记录](../docs/FIVE_LEVEL_VALIDATION.md)
