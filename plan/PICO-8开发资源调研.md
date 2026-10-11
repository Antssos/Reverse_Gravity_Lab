# PICO-8 开发资源调研

检索日期：2026-10-08。通过 GitHub 插件搜索并读取项目 README/部分源码，通过作者网站与官方文档核对用途。以下是候选筛选，不代表已完成安装、代码审计或 Windows 实测。

## 优先采用

| 资源 | 用途与适用阶段 | 选择建议 |
|---|---|---|
| [PICO-8 官方手册](https://www.lexaloffle.com/dl/docs/pico-8_manual.html) | 操作、API、精灵、地图、音效、音乐、导出 | 工作区已有对应 v0.2.7 手册与程序；作为 API 依据 |
| [Nerdy Teachers 入门第一课](https://nerdyteachers.com/PICO-8/course/?lesson=1) | 初次启动、编辑、运行与保存 | 阶段 0 跟做；之后按移动、碰撞等具体问题查教程 |
| [Nerdy Teachers / Gruber 音乐教程](https://nerdyteachers.com/PICO-8/Music/) | SFX、乐器、音乐编辑器 | 阶段 3 先做放弹、爆炸、死亡、胜利，再做循环音乐 |
| [pico8-ls](https://github.com/japhib/pico8-ls) | VS Code 的 PICO-8 Lua 语法、补全、API 提示、跳转、#include 支持 | 优先编辑器扩展；GitHub 显示最近推送为 2026-09-14 |
| [Shrinko8](https://github.com/thisismypassport/shrinko8) | lint、token/字符/压缩体积统计、格式转换与压缩；有浏览器版和 Windows 可执行版 | 阶段 2 开始检查预算；接近限制再压缩发布副本 |
| [Manbomber 游戏页](https://fresh-d.itch.io/manbomber)及[作者源码](https://github.com/Fresh-D101/PICO-8-Manbomber) | 直接对应草案的基础玩法、多人对战与地图参考 | 作者页面直接指向源码仓库。仓库根目录未见整体 LICENSE；源码开头的 MIT 标记针对 PICO-EC 库，素材复用范围需单独确认 |

## 按需要加入

| 资源 | 实际用途 | 成本与限制 |
|---|---|---|
| [ahai64/pico8-definitions](https://github.com/ahai64/pico8-definitions) | 给通用 Lua 语言服务添加 PICO-8 API 定义与配置 | 使用另一套编辑器支持时考虑；初版先选一套语言服务 |
| [picotool](https://github.com/dansanderson/picotool) | Python 读取/修改 .p8 与 .p8.png，统计与代码提取，合并不同卡带的图像/音频数据 | 适合批量资产处理；常规拆文件可先用原生 #include |
| [Aseprite](https://www.aseprite.org/docs/sprite-sheet/) | 角色帧动画、图层和精灵图导出 | 阶段 3 需要更方便的动画编辑时采用；最终按 PICO-8 尺寸、调色板和精灵编号导入 |
| [Denote](https://bikibird.itch.io/denote) | 将 MIDI 转为可粘贴入 PICO-8 的 SFX 和 music 数据 | MIDI 的长度与声部可能被裁减；适合原创短旋律导入后调整 |
| [awesome-PICO-8](https://github.com/pico-8/awesome-PICO-8) | 教程、库、工具、音乐转换器和资产入口 | 用于进一步发现资源；每个候选都要回到作者说明核对 |

## AI 工具与 skill

Skill 是给 AI 的操作说明与配套资源；MCP 是向 AI 暴露可调用工具的服务；VS Code 扩展增强编辑器；PICO-8 程序负责真实运行游戏。它们各有职责。

### 1. PICO-8 MCP 与配套开发 skill：优先试验候选

[nutshot2000/pico-8-mcp](https://github.com/nutshot2000/pico-8-mcp) 提供卡带检查、无窗口模拟、精灵和 SFX/music 数据写入，以及 Windows 窗口运行与截图工具。要求 Python 3.11+、uv、PICO-8，README 声称支持 Codex 等 MCP 客户端。本机接入尚未验证。GitHub 显示最近推送为 2026-09-26，检索时星数为 2，成熟度仍需实测。

它包含真实的 [pico8-dev/SKILL.md](https://github.com/nutshot2000/pico-8-mcp/blob/main/skills/pico8-dev/SKILL.md)，涵盖修改、校验、模拟、视觉检查及数值与精灵布局注意事项。安装示例面向 Claude，需要调整到实际宿主的配置。部分平衡经验来自自动射击游戏，本项目应改成炸弹、移动、连锁、胜负与多人输入的检查。skill 依赖相应 MCP 工具，单独复制无法提供这些能力。

### 2. 交互试玩 MCP：后续候选

[smartfrog/pico8-mcp](https://github.com/smartfrog/pico8-mcp) 在真实 PICO-8 上注入测试驱动，提供按键、按帧推进、截图与变量读取。要求 Node.js 18+，卡带使用标准更新回调和 btn/btnp。README 有输入与 GPIO 等限制，Windows 和多玩家控制仍需核对。适合回归测试踢弹、碰撞、连锁，手感仍需真人试玩。

### 3. 轻量卡带分析 MCP

[EBonura/pico8-mcp-server](https://github.com/EBonura/pico8-mcp-server) 基于 Shrinko8，支持 token 统计、lint、卡带分析、差异与压缩。以分析为主，要求 Python 3.8+ 和 uv。若只需检查卡带，可直接使用 Shrinko8。

### 4. 像素资产 skill

[Gamezxz/pixel-art-studio](https://github.com/Gamezxz/pixel-art-studio) 含 SKILL.md、Python/Pillow 绘制与导出工具、调色板和动画参考。适合阶段 3 制作可重复生成的精灵与地块。仍需真实像素尺寸下检查轮廓，并按 PICO-8 精灵图布局导入；未在本机验证。

[emreozogul/skills 的 pixel-pipeline](https://github.com/emreozogul/skills/tree/main/pixel-pipeline) 提供 PICO-8 调色板、降采样、调色板转换、精灵图打包和 Aseprite 动画脚本。依赖 Rust CLI，部分流程依赖 Aseprite MCP；目前说明无 tilemap 支持。资产量增大后考虑。

### 5. Aseprite MCP

[Vollkorn-Games/aseprite-mcp](https://github.com/Vollkorn-Games/aseprite-mcp) 提供像素绘制、图层/帧/调色板、动画、预览与导出。要求 Node.js 18+、pnpm 和支持 Lua 的 Aseprite。阶段 3 有自动化资产编辑需求时验证；PICO-8 卡带导入仍需另行处理。

### 6. 参考机制分析 skill

[YinsenWANG/retro-game-mechanics](https://github.com/YinsenWANG/retro-game-mechanics) 支持解析 PICO-8 卡带并整理机制证据。适合阶段 0–2 阅读参考卡带；原仓库地址重定向到这个地址。当前只核对 README，用于候选记录。

### 搜索中的误匹配

[pico8-skill-eval](https://github.com/louiese-mady/pico8-skill-eval) 是使用卡带代码评估模型能力的研究流程，不适合作为本项目日常开发 skill。

本次插件目录检索未找到匹配的专用 PICO-8 成品插件。该结果不覆盖全部插件。上面的 GitHub MCP 项目属于自行配置候选，尚未连接；现有 GitHub 插件已经完成资源检索。当前内置图像生成功能可用于角色概念图，游戏精灵仍需要严格的像素与调色板处理，因此暂不增加同类图像插件。

## 对本项目的采用顺序

1. 阶段 0：已有 PICO-8、官方手册、Nerdy Teachers；可选 pico8-ls。
2. 阶段 1–2：普通 Lua 文件 + 原生 #include；加入 Shrinko8 预算检查；按问题阅读 Manbomber。
3. 阶段 3：先用内置精灵/SFX/music 编辑器；需要时加入 Aseprite、像素 skill 或 Denote。
4. 阶段 4–6：选一个 PICO-8 MCP 做小范围实测，先验证启动、截图与单条规则；多人输入验证通过后再扩大自动回归。

工具选择标准：能减少当前阶段的重复劳动、结果能在真实 PICO-8 内确认、配置成本可控。每阶段保留可玩卡带、操作说明、预算记录与已知问题。
