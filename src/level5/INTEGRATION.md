# 第四关到第五关的交接

正式版已采用同卡带整合：`fourth_complete()` 调用 `start_fifth({run=run,charge=charge,gravity=gravity})`，由主入口按 `stage==5` 分派更新和绘制。下面的跨卡带协议仅保留作原型参考，正式版不会调用。


本模块在独立分支完成，主工作区的四关重构继续按原流程进行。第五关的输入状态使用 `1014迭代.md` 中的整轮字段。

## 同一个 Lua 运行环境

调用 `start_fifth({run=run,charge=charge,gravity=gravity})`。第五关保留传入的 `run` 表，恢复容量和已解锁能力，建立自己的重生检查点。第四关完成且礼包4尚未领取、也未作废时，进入第五关后提供礼包。

| 字段 | 含义 |
|---|---|
| `run.capacity` | 25或50格背包 |
| `run.bounce` / `run.deploy` / `run.collect` | 三个能力开关 |
| `run.done[n]` | 关卡完成记录 |
| `run.picked[n]` | 奖励选择，1为减半、2为能力 |
| `run.expired[n]` | 未领礼包作废记录 |
| `run.half[n]` | 减半记录，第五关对应Boss总血量 |
| `run.seen` | 已看剧情记录 |
| `charge` / `gravity` | 新关入口背包和重力 |

第五关使用 `fifth_update()`、`fifth_draw()`，独立卡带已经绑定 `_update()` 和 `_draw()`。整合到已有同卡带入口时，仅接入业务函数，由已有入口按 stage 分派，保留其原 `_init()`、`_update()` 和 `_draw()`；场景初始化在 `fifth_reset()` 内执行。所有第5关的新逻辑位于 `src/game/level5.lua` 及 `src/level5/`，现有玩家与素材快照单独存放。

## 分开加载 P8

把 `handoff.lua` 中的交接函数接入第四关卡带，第四关完成记录写入后调用：

```lua
run.done[4]=true
fifth_handoff(
 {run=run,charge=charge,gravity=gravity},
 "第五关卡带的实际路径.p8")
```

第二个参数由调用者提供实际可加载路径。函数先保存入口，再使用 `load(cart_path,"","handoff")`。第五关收到 `stat(6)=="handoff"` 后读取并消费入口记录；常规双击试玩使用默认预设。

存储命名空间为 `reverse_gravity_lab_level5_v1`，协议版本1，使用0至16号持久槽。保存完成后才写入有效标记，读取时校验版本、容量与重力，成功后清除有效标记。一次交接只消费一次。

保存关卡1至5的完成、减半记录，奖励1至4的选择和作废记录；剧情保留1至16号数值页，以及 `intro`、`delivery`、`gifts`、`accident`、`lab`、`bridge`、`fifth_intro`、`fifth_rescue`。这些覆盖本次读取的迭代字段。新增剧情键应扩展 `fifth_seen_names` 和协议。

PICO-8 每次卡带运行只能初始化一次 `cartdata`，交接模块内部会复用已初始化的存储。若主卡带已经使用其他存储命名空间，需将本协议槽位整合到其存储布局，再调用加载函数。

## 可以直接复用的补充实现

- 第四关礼包的第五关适配：E暂停打开，A/D选择、F确认，保持已经造成的伤害；达到减半后的目标时正常击败。
- `fifth_distance(dx,dy)`：先缩小再平方，适用于跨屏自动拾取，避免PICO-8定点数平方求和溢出。`reward_helpers.lua` 的拾取无人机已采用此函数。
- `fifth_cells()`：四子步反弹、移动面相对速度、刀具/炸弹销毁、统一收集和25格预算。
- `fifth_deploy()` / `deployed_move()`：跟随落脚面、重力独立、实体删除退出。

本版本使用独立音频资源，复用第二关曲目7及原始音效编号。Boss爆炸先停止BGM再播放60号，烟雾演出与救援完成后淡入结局音乐。

救援对白完成时，`run.done[5]` 设为真。调用者可提供 `fifth_on_complete(run)` 回调，接入其结局记录；独立试玩默认显示 TRUE END。
