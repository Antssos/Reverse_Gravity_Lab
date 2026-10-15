# 1015 B：剧情接口交接

分支 `codex/1015-story`；基线 `509b4e6`；工作目录 `tmp/1015-story`。

## 交付文件

- `src/game/story_scenes.lua`：新增演出状态机、结局判定与整轮重开。
- `src/game/level4.lua`：完成后调用 `scene_begin("bridge")`，立即保存入口电量/重力。
- `src/game/level3.lua`：移除30帧直接跳第五关，先调用 `scene_update()`。
- `src/game/progression.lua`：非第五关演出先于奖励、部署和普通玩法更新；防止第四关演出期间发生部署/资源/收集更新。
- `src/game/warehouse_story.lua`：GET OUT 调用 `ending_enter("Luna")`，移除旧 normal end 文案。

未改第五关业务、绘制器、整合器、构建脚本及生成卡带。C合入本分支后须把新模块接入正式源码和仓库独立预览。

## A 的更新接口

`scene_begin(kind, phase)`、`scene_update()`、`ending_resolve()`、`ending_enter(name)`已实现。

- `scene_update()` 返回 true，表示本帧已由演出处理；调用方立即 return，不再处理奖励、伤害、供电、停供、平台、冷却或蓄力。
- 首次第五关开场对白完成后，A调用 `scene_begin("phase",1)`。重试跳过对白时也必须走此入口。
- 阶段耗尽由A的一次性通知调用 phase 2/3。B将Boss中心置于(98,40)、hp置零，15帧补满，15帧停留。第一二阶段镜头返回玩家后清空scene。
- A已使用的 `fifth_scene_wait` 可以检测scene_update结束，重置 bomb_clock / attack_clock / emitter_clock / emitter_side，再恢复战斗。B不推进这些业务计时。
- B清空 `bombs`、`lasers`、`shells`及旧单激光字段，解除部署，重置 `turret.charge=0`，`turret.locked=stat(28,44)`；保留 `turret.energy`、背包和电池。若A更名字段请同步；可选 `fifth_cancel_charge()` 会在阶段开始调用。
- A的第五关死亡重置需清理 `scene=nil ending=nil`，不能保留中断演出。第三阶段不接受普通伤害，不调用旧fifth_victory/rescue/true_end。
- `ending_resolve()` 在第三阶段开始（第二阶段结束时）使pending第四礼包过期；四项picked均为true且无expired才为Terra，否则Sol。受EVE阻止而未完成的REJECT不改变记录，仍可进入Terra。

## C 的只读绘制接口

由C实现 `scene_draw()`，B没有定义任何绘制函数。建议 `scene_draw()` 返回true表示已完整绘制，主绘制入口先处理它。`ending`非nil时必须最先拦截所有关卡HUD/奖励/世界，仅黑屏居中显示该字符串。

共享字段：

| 字段 | 含义 |
| --- | --- |
| `scene.kind` | `bridge` / `phase` / `finale` |
| `scene.step` | 下表的子状态 |
| `scene.age` | 当前子状态已过帧数，转入新子状态归零 |
| `scene.page` | `{speaker,text,color,portrait}`，已有 `dialogue_page` / `fifth_page_draw`格式 |
| `scene.phase` | phase演出的阶段1/2/3 |
| `scene.scale` | 非nil时全场景比例 `min(128/lab.width,128/lab.height)`；水平偏移 `(128-lab.width*scale)/2`，竖直偏移0 |
| `scene.ending` | Terra / Sol，阶段三及终局期间固定 |
| `scene.rotation` | 0..0.5圈，bridge上升和Sol飞行；无需改变原精灵资源 |
| `scene.actor` | Terra的EVE中心世界坐标 `{x,y}`，不借用或覆盖C000 |
| `scene.locked` | 终局锁定，无普通玩法/伤害 |
| `scene.beam` | `{x,w=64}`，x是瓦力锁定时的**屏幕中心**；矩形为x-32..x+31、y0..127，不随世界比例缩宽 |
| `scene.blast_x/y` | 蜂群中心世界坐标 |
| `ending` | Luna / Terra / Sol黑屏标题；scene此时已清空 |

### bridge

`signal`45帧：冻结仓库世界，显示干扰，SFX4声道3。`speech`：8页按F，每页带头像；第7页到第8页前切曲目0（第一关BGM）。`rise`：60帧倒置向上，每帧上移2世界像素，scene.rotation渐增0.5圈，镜头跟随；结束进入 `black` 一帧（C只清屏），下帧切第五关，start_fifth恢复曲目7。

`bridge_entry`保存剧情开始时的run引用、电量、重力；剧情反转只改当前gravity，传给start_fifth的快照保持不变。完整上升结束后才记 `run.seen.fourth_bridge=true`；同轮重走入口跳过，死亡由第五关恢复自身入口。

### phase

`pan`：B每帧最多4像素将cam_x/y移向圆圈；第三阶段从开始即有scale，显示双方。`fill`：boss.hp在15帧由0补到boss.max_hp；`hold`15帧。阶段1/2 `return`时镜头每帧最多4像素返回玩家并结束scene。阶段3保持全场景，`wait`再30帧，随后进入finale锁定。血条读boss.phase/hp/max_hp（分别100/100/999），颜色由C按11/13/8绘制。

### finale

保持全图scale与scene.beam；Terra `lock`：EVE从左上pod附近，每帧3世界像素冲蜂群，中心坐标见actor。Sol `speech`：WALLE原文在源码用ASCII `--`表达破折号；F后 `fly`：60帧插值移到蜂群中心，scene.rotation从0到0.5，gravity=-1。演员由C按既有缓存绘制，B只改坐标。

`blast`：actor/page/beam清空，调用第一关 `explosion_start(y,60)` 并按帧更新smoke/debris。C用 `draw_explosion(scene.blast_y,scene.age,8)` 绘制，Terra局部蓝白换色，Sol黑色火球与暗轮廓，画完恢复调色板。此阶段不再画存活蜂群。B读取 `stat(49)`（手册：声道3正在播放的SFX），等60号音效实际停止后进入ending并播放music(7,0,7)，不使用旧160帧固定切换。

## 整合必须处理的旧覆盖

C须调整integrate_fifth.py里覆盖fifth_talk、fifth_story、fifth_victory、boss_blast、rescue和true_end的替换，以及progression的重写。保留A的新更新入口、phase入口和激光列表。第五关 `scene_update()` 必须先于reward_update，不能让同一次F读完对白又打开奖励。

第三/四关draw_third及iteration_draw旧分支会在fourth_end直接return；C在主绘制先拦截scene，bridge信号/对白绘制冻结的仓库及头像，上升绘制仓库+旋转演员。Luna同样由统一ending绘制拦截。scene_draw不得发奖、推进时间或切阶段。

## 检查与容量

仅静态检查；遵照AGENTS未运行任何测试、游戏启动或构建。静态核对了A当前turret.charge/locked、lasers、fifth_scene_wait字段及现有全图投影、SFX手册。模块约5.2K字符（未做整卡token统计），完整卡带token与字符容量由C整合后统一校验。本分支不提交生成产物。

## C合入后的静态复核

- PICO-8本地手册明确46..49为声道0..3当前SFX索引；因此stat(49)对应爆炸所在声道3。explosion_start显式接收60并调用sfx(60,3)，音频数据第60槽头部00090000（speed=9、loop start/end=0），没有循环。scene_blast先停止music，演出暂停期间不会有普通战斗音效抢占。blast前两帧不结束，此后仅在stat(49)!=60时切标题并播放曲目7；没有沿用旧160帧计时。
- 第三阶段开始即有全图scale；镜头到位后fill恰15更新帧，hold恰15更新帧，再wait恰30更新帧才调用finale锁定。Sol按F后fly恰60更新帧；Terra每次最多3世界像素，最后不足3时视为碰撞并爆炸。
- 可选fifth_cancel_charge在当前A中未定义，且phase入口已直接清空turret.charge并设置locked。C可从生成代码删除该可选分支，不影响当前规则。
- 本次仅阅读源码、音频头和本地手册、执行git diff --check；未运行测试、启动游戏或构建。暂无需要修改的业务逻辑。

### 结局重开头像缓存修正

已核对bake_warehouse_dialogue.py：实际头像缓存标志为warehouse_portraits。ending的F整轮重开分支新增warehouse_portraits=nil，使后续头像解码不会误用已被第五关缓存覆盖的C000；原资源恢复字段保留。仅静态检查，未测试或构建。
