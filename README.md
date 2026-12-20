# 亿万负翁｜搞笑反诈互动文字游戏

> 《移动应用开发基础》期末大作业 · 主题一：交互式剧情探索与多分支决策系统  
> 作者：金岚　学号：20240406229  
> GitHub：<https://github.com/lanxue1123/->

## 一、项目介绍

《亿万负翁》是一款基于 HarmonyOS ArkTS / ArkUI 开发的搞笑反诈互动文字游戏。游戏借鉴“表面像恋爱/继承爽文，实际是反诈套路识别”的叙事结构，但弱化恋爱内容，把“霸总遗产管家、主播福利、学长理财群、陌生贷款 APP、霸王协议”等现实骗局改成夸张、轻松的剧情关卡。

玩家将在“一个亿遗产”的诱惑下做出选择，通过警惕值、证据数、风险值、资金和周目标记进入不同结局。首次通关后可开启二周目隐藏选项，串联信息泄露、遗产诈骗、诱导贷款、屏幕共享和虚假投资等线索，解锁真结局。

## 二、核心功能

- **多分支剧情引擎**：剧情节点、选项、数值效果、条件锁定和规则跳转均由数据驱动。
- **9 个结局**：包含搞笑坏结局、普通止损结局、好结局和二周目真结局。
- **二周目系统**：通关后保留结局图鉴，新周目解锁“似曾相识”的隐藏选项。
- **状态管理**：实时维护余额、警惕、证据、风险、信任、周目、线索标签和决策记录。
- **存档/读档**：使用 `@kit.ArkData` Preferences 持久化自动存档与 3 个手动存档，关闭应用后可恢复。
- **结局图鉴与反诈手册**：已解锁结局、反诈知识点可在主菜单查看。
- **自定义组件**：存档面板、状态标签、选项卡片等组件化实现。
- **单元测试**：覆盖正常、边界、异常、二周目规则和剧情图完整性。

## 三、工程结构

```text
entry/src/main/ets/
├── common/ImageAssets.ets          # 图片资源映射
├── components/SavePanel.ets       # 存档/读档弹窗组件
├── core/
│   ├── GameEngine.ets             # 剧情引擎、数值结算、条件判断、结局规则
│   └── GameSession.ets            # 全局会话
├── data/
│   ├── StoryData.ets              # 剧情节点、选项、结局文案
│   └── SaveStore.ets              # Preferences 存档与元数据持久化
├── model/StoryTypes.ets           # 核心接口和数据模型
└── pages/
    ├── Index.ets                  # 主菜单、结局图鉴、反诈手册
    └── GamePage.ets               # 剧情播放、选项、状态、存档界面
```

## 四、运行环境

- DevEco Studio 5.0.13 / 5.0.5(17) SDK
- HarmonyOS API 17，runtimeOS：HarmonyOS
- Node.js 18+（使用 DevEco 自带 Node 即可）
- 真机、模拟器或 DevEco Previewer

## 五、运行方式

1. 打开 DevEco Studio。
2. 选择 **Open Project**，打开本仓库根目录。
3. 等待 hvigor 和 ohpm 同步完成。
4. 选择模拟器或真机，点击 Run；也可执行命令行构建：

```powershell
$env:DEVECO_SDK_HOME='D:\DevEco Studio\sdk'
$env:JAVA_HOME='D:\DevEco Studio\jbr'
$env:PATH="$env:JAVA_HOME\bin;D:\DevEco Studio\tools\node;D:\DevEco Studio\tools\hvigor\bin;$env:PATH"
hvigorw assembleHap --mode module -p product=default --no-daemon
```

构建产物：

```text
entry/build/default/outputs/default/entry-default-unsigned.hap
```

## 六、模拟器实测

实测环境：HarmonyOS API 17 模拟器，分辨率 1260×2720，hdc 地址 `127.0.0.1:5555`。HAP 安装、EntryAbility 启动、剧情选择、手动存档/读档、结局图鉴、反诈手册和强制停止后的存档恢复均已实际操作通过。

实际运行录屏：[`docs/运行录屏.mp4`](docs/运行录屏.mp4)。模拟器系统未提供 `screenrecord`，该视频由 hdc 连续抓取真机画面帧合成，内容为主菜单、反诈手册、结局图鉴、剧情推进、分支选择和存档/读档面板的真实操作过程。

```powershell
hdc install entry\build\default\outputs\default\entry-default-unsigned.hap
hdc shell aa start -a EntryAbility -b com.jinlan.antifraudstory
hdc shell aa force-stop com.jinlan.antifraudstory
```

| 主菜单 | 剧情播放 | 分支选项 |
| --- | --- | --- |
| <img src="docs/screenshots/01-menu.jpeg" width="240" alt="主菜单"> | <img src="docs/screenshots/02-story.jpeg" width="240" alt="剧情播放"> | <img src="docs/screenshots/03-choices.jpeg" width="240" alt="分支选项"> |

| 手动存档槽 | 载入存档槽 | 强制停止后重启 |
| --- | --- | --- |
| <img src="docs/screenshots/09-save-panel.jpeg" width="240" alt="存档面板"> | <img src="docs/screenshots/10-load-panel.jpeg" width="240" alt="读档面板"> | <img src="docs/screenshots/12-restart-menu.jpeg" width="240" alt="重启后的主菜单"> |

| 重启后恢复进度 | 反诈手册 | 结局图鉴 |
| --- | --- | --- |
| <img src="docs/screenshots/13-restored-after-restart.jpeg" width="240" alt="重启后恢复进度"> | <img src="docs/screenshots/07-handbook.jpeg" width="240" alt="反诈手册"> | <img src="docs/screenshots/08-endings.jpeg" width="240" alt="结局图鉴"> |

## 七、测试

执行本地单元测试：

```powershell
hvigorw test --mode module -p product=default --no-daemon
```

测试文件：`entry/src/test/LocalUnit.test.ets`

已覆盖：

- 正常选项跳转、数值变化和好结局规则；
- 警惕值上限、负余额、二周目锁定选项等边界条件；
- 不存在选项、损坏存档等异常输入；
- 二周目真结局规则；
- 全部剧情选项目标节点存在性检查。

## 八、存档说明

- `auto`：每次选择后自动写入。
- `1`、`2`、`3`：玩家手动存档位。
- `meta_state`：保存已解锁结局、周目数和累计选择次数。

存档以 JSON 字符串形式写入 HarmonyOS Preferences，键名前缀为 `save_`。

## 九、剧情素材

应用内封面、闺蜜、诈骗管家和反诈胜利插画均为本次项目生成的原创风格素材，位于：

```text
entry/src/main/resources/base/media/
```

## 十、说明

本项目为课程学习与反诈科普用途，剧情中的机构、人物、APP 和事件均为虚构夸张表达，不对应任何真实个人或平台。
