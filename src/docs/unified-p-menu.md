# 菜单统一使用 P

本规则替代此前 P 暂停、B 返回及双击 B 的说明。游戏内不再读取 B，也不显示 B 键提示。

- 游戏中第一次按 P 打开自定义游戏菜单；在菜单主页再次按 P 打开 PICO-8 系统菜单。选择 RETURN 后按 F 恢复游戏，主页页脚提示为 P Menu。
- 子页面按 P 返回上一层；设置页增加右上角 Back，可通过 W/S 选择，按 F 返回。设置选项仍通过 A/D 修改。
- W/S 导航提示使用两个独立键帽及分隔斜线，设置页右下改为 F Confirm。
- 署名页保持 F Confirm 和 P 返回；结局的菜单提示统一为 P。
- SELECT LEVEL 内，单击 F 等待0.3秒后进入选中节点，双击 F 切换全部解锁／初始化清空。初始化仍清空游戏进度与成就、保留设置。P 返回不等待双击窗口；切换选中节点会取消待确认的单击 F。

Back 按钮采用流程图节点的黑底、深蓝阴影、蓝色未选边框；选中为白色内框及文字、黄色外框。设置页 W 从第一项上移可选到 Back，S 从最后一项下移也可选到 Back。

按项目约定只构建和导出静态界面，未运行游戏测试。

PICO-8 default pause interception is suppressed each update with poke(0x5f30,1). The menu home explicitly clears suppression before extcmd("pause"). Use the generated cartridge from this worktree; another checkout may contain older local changes.
