# 生成卡带

| 文件 | 用途 |
|---|---|
| `practice.p8` | 四关正式游戏，`run_game.cmd` 使用此文件 |
| `level2_preview.p8` | 第二关独立预览 |
| `level3_preview.p8` | 第三、四关独立预览 |
| `level23_bridge_preview.p8` | 二、三关衔接预览 |
| `map_preview.p8` | 历史地图预览 |
| `practice.p8.png` | 旧版第一、二关 PNG 卡带 |

这些文件由 `src/tools/` 中的构建脚本生成。当前四关版本使用 `practice.p8`；修改玩法后在仓库根目录执行 `python src/tools/build_game.py`。
