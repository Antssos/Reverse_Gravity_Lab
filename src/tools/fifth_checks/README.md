# 第五关原生运行检查

仅在用户明确授权测试后运行。先在项目根目录构建：

```powershell
python src/tools/build_game.py --skip-runtime-check
python src/tools/fifth_checks/test_minify_records.py
python src/tools/fifth_checks/fifth_validation.py
python src/tests/test_audit_full_round.py
python src/tests/test_audit_full_round.py --routes
python src/tests/test_audit_full_round.py --profile --capture
python src/tools/fifth_checks/fifth_branches.py
python src/tools/fifth_checks/test_cell_render.py
python src/tools/fifth_checks/test_cell_physics.py
python src/tools/fifth_checks/test_ending_cache.py
python src/tools/fifth_checks/fifth_mechanics.py
python src/tools/fifth_checks/fifth_physics.py
python src/tools/fifth_checks/fifth_settings_menu.py
python src/tools/fifth_checks/fifth_phase2.py two
python src/tools/fifth_checks/fifth_combat.py
python src/tools/fifth_checks/fifth_combat.py sol
python src/tools/fifth_checks/fifth_combat.py default
python src/tools/fifth_checks/fifth_input_guard.py
python src/tools/fifth_checks/fifth_endings.py Luna
python src/tools/fifth_checks/fifth_endings.py Terra
python src/tools/fifth_checks/fifth_endings.py Sol
```

驱动从 `tmp/game-build.p8` 和同次构建的符号表读取正式打包代码，使用其已有执行器执行测试程序。仅替换第四关的 `mini_world`、`mini_background`、`fourth_route`、`fourth_fog`，为驱动腾出卡带空间；第五关的战斗、碰撞、绘制、剧情、结局函数保持原样。部分不涉及机器人旋转的检查另去掉 `robot_turn`，见脚本的 `strip` 参数。桥接测试因此验证时序、状态、音乐编号及入口，不验证第四关迷雾画面。

键盘输入由 `stat(28, key)` 驱动，其他 stat 查询仍调用原生函数。测试使用独立的 `ants_fifth_validation_<case>` 存档命名空间；不写玩家存档。日志、测试卡带和截图在 `tmp/fifth-*`。

战斗用例默认在合法设置 0.5× Boss 血量下运行两个阶段，`default` 参数使用默认 1× 血量，`default-sol` 参数使用默认血量进入 Sol。按 F 实际发射、碰撞和扣血，未调用伤害函数或直接修改 Boss HP 来通关。为隔离战斗链，驱动启用免伤、补足玩家电量，并定点放置玩家完成充能/部署；这不是人工无辅助通关或路线难度评估。两种奖励记录分别进入 Terra 和 Sol。倍率用例另外检查全部五档的两个阶段血量。

`fifth_phase2.py two` 布置 25 个电池与两束激光并让游戏继续正常更新。`fifth_phase2.py` 无参数会额外注入第三束激光，用于超出常规发生器并发量的压力检查。布置当帧开销与自动降帧恢复期不计作稳定帧率；保留日志原始样本。

驱动对超时、原生加载失败和运行错误返回失败。正式发布卡带还应单独原生启动，确认原样卡带可加载；测试卡带不替代发布产物。

完整串联驱动保留五关全部绘制、更新和资源，只替换宿主入口及键盘查询；使用补电、定点放置和每四个模拟帧提交一次画面来加速串联，不代表无辅助操作通关。性能模式逐帧提交，分别测量更新和绘制开销，不能把宿主报告的 FPS 单独当作满足预算的证据。构建结束后再启动驱动，避免混用不同构建的符号表。

完整串联还包含默认 100/100 血量的 Boss 实弹战斗、Terra 读信以及重新开局。重复更新/绘制通过测试专用原生辅助函数执行，减少驱动解析缓存占用；正式游戏函数保持原样。`--boss-only` 仅用于恢复该驱动保存的第五关快照，不能作为五关串联通过的证明。剧情保护帧会吞掉当帧按下沿，输入专项检查验证持续按住 W 不翻转、释放后新按下沿可以翻转。

两类驱动在加载时拒绝字符超限或加载期间被改写的候选，并保留加载时的源快照；不要与构建/导出同时启动测试。完整串联的测试卡带、外部数据和日志使用进程编号，避免相互覆盖。
