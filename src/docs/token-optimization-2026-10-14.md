# 三关单卡带压缩结果

2026-10-14，正式卡带 `src/carts/practice.p8` 包含前三关逻辑、美术和音乐。原生计数为 **7118 / 8192 token**，剩余 **1074 token**；Lua 源码为 **64753 / 65535 字符**，剩余 **782 字符**。第四关开发还需要安排字符与资源容量。

双击 `src/launchers/run_game.cmd` 从第一关试玩；`src/launchers/preview_level3_logic.cmd` 可直接进入正式卡带的第三关。PNG 导出仍报告 `could not compress code`，归档的 `src/carts/archive/practice.p8.png` 是较早的前两关版本。本次交付使用 P8。

## 本轮修改

第一关日常浮窗已删除。最后的炸弹与重力实验室警告显示在底部，Reverse 从该位置飘出。第二关对白从 17 页缩为 9 页，保留逃离垃圾场、42 号通讯、获取重力装置、反转和倒置交电教程。Eva 的对话头像原本已烘焙，本轮统一了头像及对话框的绘制入口。

第三关地图放入共用地图区，入场时无损替换飞行角色图块和第三关音频。重开沿用已装载的图块；返回前两关时恢复基础图集。音乐使用原有槽位，音效使用声道 3。

计算和绘制共用缓存程序。配置中的只读数值由构建器专用化；源码继续保留可读的字段和函数。静态车间与灯光烘焙后直接绘制。第一关两件背景装饰省略，爆炸烟雾和碎片数量减半；机器人、Reverse 和搅碎机使用四个方向或阶段的烘焙帧。玩家、充电仓和对白头像的原始像素保持一致。图集回收了未使用的倒置姿态区域；实际倒置玩法沿用原始姿态的上下翻转。

## 验证

```powershell
python src/tools/build_game.py
python src/tools/check_cart.py src/carts/practice.p8
python src/tests/verify_token_cart.py --case smoke
python src/tests/verify_token_cart.py --case contracts
python src/tests/verify_token_cart.py --case lab
python src/tests/verify_token_cart.py --case map
python src/tests/verify_token_cart.py --case aircraft
python src/tests/verify_token_cart.py --case transition
python src/tests/verify_token_cart.py --case story
python src/tests/verify_token_cart.py --case cinema
python src/tests/verify_token_cart.py --case pixels
python src/tests/verify_token_cart.py --case performance
```

已通过三关原生更新与绘制、第二关完整跳跃和正反载客路线、第三关地图及巡航避碰、同一卡带切关、底部警告、Reverse 起点和九页对白暂停。战斗规则覆盖截满、伤害、无敌、Eva 吸收炸弹、无人机死亡奖励、补位、登场时钟、暂停及失败优先。教学面板和两个静态标题画面的像素及调色板与压缩前一致。

600 帧实际更新与绘制的稳定峰值 CPU：第一关 0.483、第二关 0.7261、第三关 0.8842，均低于单帧预算 1。第一关完整过场峰值为 0.7078。本轮未新增自然收集 200 格的完整通关路线测试。

达到 7200 token 以内且至少预留 1024 token 的目标后，停止继续删减。阶段提交 `798b2b1` 保存了首次纳入第三关美术的版本。
