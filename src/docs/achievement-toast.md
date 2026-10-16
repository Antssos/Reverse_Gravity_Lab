# 局内成就通知

分支：`codex/achievement-toast`，以 `9f26b7e` 为基线，未合入 main。

新增 `src/game/achievements.lua`。`achievement_unlock(id)` 使用一基 ID，复用照片墙的图标、名称和存档位 31。首次解锁立即存档并排队，重复触发不再提示。现有 Luna、Terra、Sol 三个结局已接入；探索成就尚未新增触发条件。

通知位于屏幕左下角 `(0,108)..(126,127)`，深蓝色 1、白色 7，左侧为照片墙同一个 4×4 图标。显示五秒自动关闭，不占用确认按键、不暂停游戏，多个通知依次展示。全局 `_draw` 的最后一步绘制，覆盖普通 HUD、对话框和过场。重置镜头、裁剪、绘图调色板及填充图案，结局 CG 使用其保留的蓝白色槽，保留整屏调色板。

## 提示音

网上核对了 Steam 桌面版提示音文件名（与 Big Picture 的版本不同）：
https://steamcommunity.com/groups/SteamClientBeta/discussions/0/3873718561392134072/

参考本机 Steam 官方安装资源 `steamui/sounds/desktop_toast_default.wav`，44.1kHz 双声道、约 0.634 秒。当前工具无法听辨音频，未声称完成主观试听；采用分段频谱及音量包络分析，主要频率约 466、698、880、1047Hz，以 PICO-8 三角波及衰减音符近似复刻。没有把 Steam 原始录音放入项目。近似试听文件为 `demo/achievement-toast/achievement_chime_approx.wav`，音符资源为同目录 `achievement_chime.p8`。

提示音使用 SFX 23 的静音尾段（音符 8..23），原有入库四音保留且限制播放音符 0..3。基础音库及第三关替换音库都写入同一尾段，使用效果通道 3，不改变背景音乐的三个通道。

## 构建

按 AGENTS.md 使用 `python src/tools/build_game.py --skip-runtime-check`；只做构建容量检查、引用及资源审计、静态画面素材导出，未运行通关测试或启动检查。

最终构建：8150/8192 tokens，65412/65535 字符；574 个打包程序的 271 个调用目标没有未解析引用；基础贴图、地图和结局 CG 资源逐像素还原审计通过。

为容纳新功能，构建器复用图标绘制，压缩字典的字符表使用等价的 split 初始化；为转发程序选择无损压缩顺序与阈值，最终长文本使用 Lua 长字符串保存真实制表符和换行。计数工具同步识别长字符串。纯解码器用 sub 的末尾相对索引与自带截断减少指令；运行数据和画面不删减。
