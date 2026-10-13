# 游戏 BGM

当前使用《The Rebel Path》的三声道前奏改编 v6，已接入 `src/carts/practice.p8`。

## 文件与播放

- `bgm/level1_rebel_path_intro_v6.p8`：独立试听卡带。
- `bgm/level1_rebel_path_intro_v6_approx.wav`：近似合成试听，实际音色以PICO-8播放为准。

项目根目录运行完整第一关：

```powershell
.\pico-8\pico8.exe -run .\src\carts\practice.p8
```

单独试听 BGM：

```powershell
.\pico-8\pico8.exe -run .\music\bgm\level1_rebel_path_intro_v6.p8
```

试听卡带左右键切换段落，Z停止／重启当前段，X从头播放。

## 当前编曲

在v5低音与鼓点基础上增加原创的第三声部：低音域三角波短击，使用A2、C3、Bb2、G2、E2，以错拍与半音摩擦表现机械压迫。约5.7秒开始进入，后半段逐渐加密，每个段落改变节奏与落音。单次发声约0.25秒，音量不超过2/7，不恢复此前的高音及持续嗡鸣。

原有低音、鼓点逐音保留；开头空隙约3秒，全段26.02秒。开场10.96秒播放一次，后半段15.06秒循环。声道0机械短击、1低音、2鼓组，声道3留给游戏音效；音乐mask为7，原有音效槽16、17、20、21保留。

音频在src/data/audio.p8data，开局／重玩淡入，进入事故淡出。独立试听和第一关的PICO-8初始化、更新、绘制、播放事件、资源引用及音效保留检查通过。WAV为近似合成，实际音色以PICO-8为准。


## 制作资料

`tmp/music/rebel-path/` 保存参考副本、分析、音符表、构建脚本和验证记录。原MP3保持不变。更早的BGM归档在 `tmp/music/previous-bgm/`，旧Rebel Path版本保存在 `tmp/music/rebel-path/v1/` 和 `tmp/music/rebel-path/v2/`、`tmp/music/rebel-path/v3/`、`tmp/music/rebel-path/v4/`、`tmp/music/rebel-path/v5/`。

重新生成音频资源后再构建游戏：

```powershell
python tmp/music/rebel-path/build.py
python src/tools/build_game.py
python tmp/music/rebel-path/validate.py
```


## 第三关 BGM

`bgm/retrogressive_game_v1.p8` 是第三关BGM，保留原文件内容。近似试听为 `bgm/retrogressive_game_v1_approx.wav`。这两个文件已从旧版归档移回正式目录；第一关使用Rebel Path v6，第三关继续保留Retrogressive Game v1。第三关尚未在本次任务中接入玩法卡带。
