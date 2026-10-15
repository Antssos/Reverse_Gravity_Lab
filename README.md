# Reverse Gravity Lab

PICO-8 单卡五关游戏。本文件对应 `codex/1015-integration` 的1015收尾版本；主协调者审查后合并，不直接覆盖主工作区。

双击 [完整游戏](src/launchers/run_game.cmd) 从第一关开始。PICO-8 位于本地 `pico-8/pico8.exe`，也可用 `PICO8_EXE` 指定。正式产物是 [practice.p8](src/carts/practice.p8)，运行时无需外部图片、音频或其他卡带。

| 按键 | 行为 |
|---|---|
| A / D | 移动；弹窗左右选择 |
| 空格 | 跳跃；第五关部署时按住1秒蓄力，松开后才能再次发射 |
| W | 解锁后反转重力，保留速度 |
| F | 附近交互优先，其次通知；对白继续、选项确认、读信和重启 |
| S | 获得第三份礼包后切换部署 |
| P | 按下沿跳过当前控制单元；下一段对白或动画需要另按一次 |

前四关交电目标为50、100、150、200。第五关Boss三阶段血量100、100、999；最后一阶段是终局演出。炮台蓄力消耗10电，命中伤害10。四份礼包全部接受且未过期进入Terra，否则完成第五关进入Sol；第三关选择GET OUT进入Luna。

三结局共享原色CG与32秒字幕、黑屏和署名时间轴。32秒后出现浅黄色信件通知，F打开、再按F关闭，再按F开始新一轮。自然流程在爆炸音效真正结束后启动结局音乐；P跳过会先停止当前爆炸音效。新的共同音轨尚待指定，目前统一沿用已有曲目7。

P不会替玩家选择GET OUT / RETURN、接受或拒绝礼包，也不会代读尾信或重启。每次只完成当前单元，长按不重复。完整规则见[收尾方案](plan/1015收尾迭代.md)。

| 入口 | 内容 |
|---|---|
| [第二关](src/launchers/preview_level2.cmd) | 同一正式卡带的第二关入口 |
| [第三关](src/launchers/preview_level3_logic.cmd) | 同一正式卡带的第三关入口 |
| [第四关](src/launchers/preview_level4.cmd) | 同一正式卡带的第四关入口 |
| [第五关](src/launchers/preview_level5.cmd) | 预置能力的Boss预览 |
| [二三关衔接](src/launchers/preview_level23_bridge.cmd) | 扫描、监控与音乐交接 |

## 构建与维护

```powershell
python src/tools/build_game.py --skip-runtime-check
```

仅在用户明确要求时运行测试；默认构建跳过游戏启动，容量与素材生成照常执行。当前版本只做构建及静态核对，未启动、试听或完成通关。准确容量和资源哈希见[当前构建清单](src/docs/current-build.json)。

`src/game`保存逻辑；`src/level5`保存正式适配和渲染及有引用的原型来源；`src/data`保存素材；`src/carts`保存正式、预览和原CG；`src/launchers`保存启动脚本；`src/docs`保存当前说明，历史验收集中在其`archive`目录；`plan`保存策划。本地日志、截图和本轮临时交接放`tmp`。

卡带的精灵/地图ROM现在存放无损压缩资源，运行时恢复原素材。请编辑源码和`src/data`，不要在编译卡带内直接编辑精灵表。原CG仍为 [walle_eva_creation.p8](src/carts/walle_eva_creation.p8)。

`tools`和`tests`仍按规则忽略；必要且实际改动的构建助手单独跟踪。完整重建还需要本地既有烘焙依赖及PICO-8；没有把整个工具目录或运行时加入Git。

[游戏策划](plan/游戏策划.md) · [源码说明](src/README.md) · [结局呈现](src/docs/结局呈现.md) · [历史验收](src/docs/archive/1014-validation/FIVE_LEVEL_VALIDATION.md)
