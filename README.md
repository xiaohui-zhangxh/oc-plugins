# oc-plugins

Four MIT-licensed [OpenCode](https://opencode.ai) v2 plugins that put the information the native UI leaves out back on screen: account quota, message timestamps, subagent timelines, and the handoff tree.

四个 MIT 开源的 OpenCode v2 插件，补上原生界面里看不到的四类信息：账号额度、消息时间戳、子代理时间线、会话交棒树。可以单独装，也可以一起装。

> 中文介绍：https://c456.com/tools/420

![OpenCode 插件四件套](assets/hero.png)

## 插件 / Plugins

| 插件 | 补上的信息 | 你会看到 |
|---|---|---|
| [quota-widget](https://github.com/xiaohui-zhangxh/oc-plugin-quota-widget) | 多账号额度 | 输入框上方的剩余额度胶囊；点开是 5h / 周 / 月三档、重置倒计时和自动切换 |
| [message-timestamps](https://github.com/xiaohui-zhangxh/oc-plugin-message-timestamps) | 回复到底花了多久 | 每条提问下的 `发 HH:MM:SS`，每条回复末尾的 `回 HH:MM:SS`，生成时顶部还有一行状态 |
| [subagent-timeline](https://github.com/xiaohui-zhangxh/oc-plugin-subagent-timeline) | 子代理的运行情况 | 右侧甘特图和明细表：启动顺序、时长、状态、Token、缓存率、估算金额 |
| [handoff](https://github.com/xiaohui-zhangxh/oc-plugin-handoff) | 跨会话的上下文 | 右侧交棒树：父 / 子会话、状态、fork、引用，以及「整理到新窗口」 |

## 安装 / Install

需要 OpenCode v2。把四个插件克隆到全局插件目录：

```sh
curl -fsSL https://raw.githubusercontent.com/xiaohui-zhangxh/oc-plugins/main/install.sh | bash
```

然后在 `~/.config/opencode/opencode.json` 的 `plugins` 数组里加上：

```jsonc
{
  "plugins": [
    "./plugins/quota-widget",
    "./plugins/message-timestamps",
    "./plugins/subagent-timeline",
    "./plugins/handoff"
  ]
}
```

GUI bundle 已提交在仓库里，不需要构建。首次安装后重载 Desktop 窗口（`Cmd+R`）；server 和 TUI 部分会自动加载。

脚本默认装到 `~/.config/opencode/plugins`，也可以传一个目录：

```sh
curl -fsSL https://raw.githubusercontent.com/xiaohui-zhangxh/oc-plugins/main/install.sh | bash -s -- ~/somewhere/plugins
```

## 为什么是这四个 / Why these four

OpenCode 把「和模型一起写代码」这件事做得很顺，但长任务跑起来之后，界面会漏掉四类信息：

- 这个账号还剩多少额度，下一次重置是什么时候；
- 这条回复到底花了多久，现在是不是还在生成；
- 我派出去的几个子代理，谁在跑、跑了多久、烧了多少 Token；
- 这个会话是从哪个会话交接下来的，后面又分出去了哪些。

它们都不是宏大功能，而是每天使用时反复要查、又不想切窗口去查的东西。四个插件各自独立，按需安装。

## 截图 / Screenshots

| | |
|---|---|
| ![额度面板](assets/quota.png) | ![消息时间戳](assets/timestamps.png) |
| 额度面板：5h / 周 / 月、重置倒计时、点账号切换 | 每条提问和回复都有发送 / 回复时间 |
| ![子代理明细](assets/timeline.png) | ![交棒树](assets/handoff.png) |
| 子代理明细：时长、Token、缓存率、估算金额 | 交棒树：父子会话、状态、当前节点 |

## 兼容性 / Compatibility

- OpenCode v2，测试版本为 Desktop 2.4.4。
- Desktop GUI plugin API 还在实验阶段；时间戳的桌面部分是 DOM 注入，交棒树的分组标签色依赖 tab 的 DOM / CSS。桌面端改版后可能失效，插件会静默失败，不阻塞会话。
- TUI 部分在终端里可用；Desktop 部分需要支持 GUI 插件的版本。
- 所有数据都在本地。额度请求在 server 进程内完成，key 不出进程、不落盘。

## 开发 / Development

每个插件有自己的 `README.md`、源码结构和构建方式；这个仓库只做汇总和安装脚本，不包含插件源码。

## License

MIT
