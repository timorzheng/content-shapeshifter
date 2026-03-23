# Content Shapeshifter 🔀

> 跨平台内容变形金刚 — 一篇输入，多平台原生内容输出

## ✨ 简介

Content Shapeshifter 是一个 AI Agent 技能，能将一篇文章/文本自动适配为多个平台的原生内容。不是简单复制粘贴，而是真正的「文化翻译」——针对每个平台的语气、格式、结构、标签和封面图进行重新创作。

## 🎯 支持平台

| 平台 | 代号 | 封面比例 | 风格特点 |
|------|------|---------|----------|
| 小红书 | `xhs` | 3:4 | 闺蜜聊天、emoji 密集、种草感 |
| Twitter/X | `twitter` | 16:9 | 精炼、有观点、hook 感强 |
| 微信公众号 | `wechat` | 2.35:1 | 深度、有温度、信息密度高 |
| LinkedIn | `linkedin` | 1.91:1 | 专业、有洞察、数据支撑 |
| 即刻 | `jike` | 1:1 | 真诚、接地气、社区感 |

## 🚀 使用方式

### 单平台适配
```
把这篇文章转成小红书版本：[你的文章内容]
```

### 多平台分发
```
帮我多平台分发一下这篇文章
```

### URL 输入
```
https://example.com/article — 帮我适配 Twitter 和 LinkedIn
```

### 触发词

中文：`帮我转成XX版本`、`多平台分发`、`跨平台适配`、`一稿多投`、`变成XX平台的内容`

English：`content repurpose`、`adapt for [platform]`、`content transform`、`shapeshifter`

## 📂 项目结构

```
content-shapeshifter/
├── SKILL.md                          # 技能主文件（完整工作流）
├── README.md                         # 项目说明
├── scripts/
│   └── extract_url.sh                # URL 内容提取脚本
└── references/
    └── platforms/
        ├── xiaohongshu.md            # 小红书平台 DNA
        ├── twitter.md                # Twitter/X 平台 DNA
        ├── wechat.md                 # 微信公众号平台 DNA
        ├── linkedin.md              # LinkedIn 平台 DNA
        └── jike.md                   # 即刻平台 DNA
```

## 🔄 工作流程

1. **获取内容** — 支持直接粘贴、URL、飞书文档链接、本地文件
2. **分析结构** — 提取核心论点、关键论据、情感基调、数据点
3. **确定平台** — 用户指定或默认（小红书 + Twitter + 公众号）
4. **生成内容** — 加载平台 DNA 参考，按原生风格重写
5. **输出结果** — 每个平台版本 + 标签 + 封面图 Prompt
6. **交互优化** — 支持 "更口语化"、"更专业"、"换标题" 等调整

## 🌐 多语言处理

- 中文内容 → Twitter：用英文**重写**（不是翻译）
- 英文内容 → 小红书/公众号：用中文**重写**
- 同语言平台：仅调整语气和结构

## 📦 安装

这是一个 [OpenClaw](https://github.com/openclaw/openclaw) AI Agent 技能，可通过 SkillHub 安装：

```bash
skillhub install content-shapeshifter
```

## 📄 License

MIT
