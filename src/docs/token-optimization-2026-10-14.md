# 三关逻辑单卡带

正式 `src/carts/practice.p8` 已接入完整三关逻辑。第一、二关保留工业美术、教学、对白和过场；第三关使用矩形占位，保留当前地图、战斗规则及第三关音乐。

| 检查项 | 实测结果 |
|---|---:|
| 原生 token | 8191 / 8192 |
| Lua 字符 | 62231 / 65535 |
| 第一关稳定帧峰值 CPU | 0.6390 |
| 第二关稳定帧峰值 CPU | 0.9384 |
| 第三关稳定帧峰值 CPU | 0.5305 |

CPU 预算为 1.00。每关测试 600 帧；第一关保持实际战斗更新，第三关包含 Eva 及两架敌机。第二关剩余性能余量较小，后续扩展应重新运行性能检查。

## 启动与构建

- 双击 `src/run_game.cmd` 连续游玩三关。
- 双击 `src/preview_level3_logic.cmd` 直接进入正式卡带的第三关逻辑版。
- `src/preview_level3.cmd` 保留第三关独立预览；该预览可包含尚未接入正式卡带的美术。

```powershell
python src/tools/build_game.py
python src/tools/check_cart.py src/carts/practice.p8
```

构建默认生成三关逻辑单卡带。使用 `--candidate-only` 时输出保留在 `tmp/game-build.p8`。超出 token 或字符上限、原生初始化失败时，正式 P8 保持上一版本。

## 复用内容

共用矩形绘制、按键边沿、电池及炸弹的子步积分、重力反转、地图构造、对白表、字体和部分计算逻辑。计算与绘制计划首次解析后缓存；碰撞框相交保留直接计算，以控制每帧耗时。普通源码继续保留在 `src/game`，生成卡带使用压缩后的函数与数据。

原来的逐字绘制输出已烘焙到 PICO-8 自定义字体，字形和字符间距保持原样。第三关音频在进入关卡时无损装载，音效使用声道 3。构建可同时读取原矩形第三关源码和新增美术包装后的源码，输出相同逻辑卡带。

## 原生验证

```powershell
python src/tests/verify_token_cart.py --case smoke
python src/tests/verify_token_cart.py --case contracts
python src/tests/verify_token_cart.py --case lab
python src/tests/verify_token_cart.py --case map
python src/tests/verify_token_cart.py --case aircraft
python src/tests/verify_token_cart.py --case transition
python src/tests/verify_token_cart.py --case pixels
python src/tests/verify_token_cart.py --case performance
```

已通过三关更新与绘制、第二关完整跳跃与交付路线、第三关地图及正反载客、巡航避碰与撞平台补位、同一卡带第二关到第三关切换。战斗测试覆盖截满 20 格、3→0 存活、2→负数死亡、无敌期、Eva 吸收炸弹、无人机死亡奖励、剧情暂停、长时钟回绕及失败优先。

前两关 12 组场景（教学、对白、普通场景和过场）的像素与显示调色板与原版本完全一致。原始第三关音频字节无损装载验证通过。本轮没有新增自然收集 200 格的完整通关脚本。

## 格式限制

新版采用 P8 文件。原生 PNG 导出仍报告 `could not compress code`；`practice.p8.png` 保留旧的第一、二关版本。剩余 token 为 1，后续修改应先运行构建和原生检查。
