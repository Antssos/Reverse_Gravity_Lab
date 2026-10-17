# 文案重构3.0

基线：main 的 ccb7494。文案依据：[文案1017](../../plan/文案1017.md)。对白按原稿保留，只调整屏幕换行。操作引导由后续设计处理。

## 剧情对应

| 原稿节点 | 运行内容 | 来源文件 |
| --- | --- | --- |
| D11、D12、D13 | 开工4句、交货5句、神秘人3句、事故4句 | level1.lua、progression.lua、cinematic.lua |
| L20、D21 | 醒来、三次信号干扰、切换频道、Dr.Red接入、邀请3句 | lab_dialogue_data.lua、level2.lua、progression.lua |
| L30监控 | sudo WALL-E back → WALLE跳起 → How dare you. → HUNTER UNITS | level2.lua |
| L30、D31 | Dr.Red追击3句、EVE与WALLE通讯3句 | warehouse_story.lua第1–6页 |
| D32 | EVE抵达4句 | warehouse_story.lua第7–10页 |
| M32、C31 | 出口攻击3句、EVE催促2句、GET OUT / RETURN | warehouse_story.lua第11–15页 |
| D41 | 返回救援3句 | warehouse_story.lua第16–18页 |
| D42 | 重接信号及对话11句 | story_scenes.lua的bridge_pages |
| D51、D52 | 面对Dr.Red 7句、第二阶段2句 | level5.lua |
| D53、D54 | Terra、Sol各4句 | story_scenes.lua |
| G10–G40 | 原稿物品名称及每份礼包的EVE对白2句 | progression.lua |

## 交互与入口

礼包先显示EVE的两句通讯，再显示GIFT RECEIVED、物品名称和ACCEPT / REJECT。G30拒绝后播放45帧干扰与三段各60帧定时消息，随后接受礼包并继续。期间保持游戏暂停。

D21先显示前两句邀请，再在选择器显示Will you come with me?。拒绝后的A05 : NINE TO FIVE沿用2.0已经确认的成就与假结局。

L3开场依次显示追击和回应。D31单独入口从EVE回应开始；M31跳过这组对话；D32从抵达开始；M32进入抵达后的玩法阶段。C31保持离开或返回的双选项。

地图节点编号统一为L10、D11、M21、G10等无小数点形式，D21名称为AN INVITATION。照片墙使用A01–A05。

Luna、Terra、Sol的结局字幕和信件沿用原版。本文不新增操作引导。

## 验证范围

按项目约定进行容量构建及素材生成，跳过运行检查；未运行通关测试。

最终构建：7934 / 8192 tokens，65486 / 65535字符。程序引用审计检查572条程序、285个调用目标，未发现未解析调用；素材还原校验通过。压缩采用扩展字典、移除未引用字典项和构建缓存，保留原始对白。
