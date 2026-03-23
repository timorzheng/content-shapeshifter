---
name: content-shapeshifter
description: >-
  Cross-platform content transformer — input one article/text, output native versions
  for Xiaohongshu (小红书), Twitter/X, WeChat Official Account (微信公众号), LinkedIn,
  and Jike (即刻). Adapts tone, format, structure, hashtags, and generates cover image
  prompts per platform. Use when user says "帮我转成小红书版本", "adapt for Twitter",
  "多平台分发", "跨平台适配", "content repurpose", "一稿多投", "变成XX平台的内容",
  "shapeshifter", "content transform", or provides content and asks for multi-platform
  versions. Also triggers on requests to convert articles to social media posts.
---

# Content Shapeshifter — 跨平台内容变形金刚

One input → native content for every platform. Not copy-paste, but cultural translation.

## Supported Platforms

| Platform | Code | Aspect Ratio | Tone Keywords |
|----------|------|-------------|---------------|
| 小红书 | `xhs` | 3:4 | 闺蜜聊天、emoji 密集、种草感 |
| Twitter/X | `twitter` | 16:9 | 精炼、有观点、hook 感强 |
| 微信公众号 | `wechat` | 2.35:1 (head) | 深度、有温度、信息密度高 |
| LinkedIn | `linkedin` | 1.91:1 | 专业、有洞察、数据支撑 |
| 即刻 | `jike` | 1:1 | 真诚、接地气、社区感 |

## Workflow

### Step 1: Acquire Content

Accept input in any form:

- **Pasted text / Markdown**: Use directly
- **URL**: Use `web_fetch` tool to extract readable content
- **Feishu doc link**: Use `feishu_doc` tool with `action: read`
- **File path**: Read with `read` tool

If the input is short (<100 words), treat it as a topic/idea and expand before adapting.

### Step 2: Analyze Content Structure

Extract from the source:

1. **Core thesis** — the one sentence this content is about
2. **Key arguments** — 3-5 supporting points
3. **Emotional tone** — informational / persuasive / storytelling / humorous
4. **Data points** — statistics, numbers, quotes worth preserving
5. **Target audience** — who is this written for

Present a brief analysis (3-5 lines) to the user before generating.

### Step 3: Determine Target Platforms

- If user specifies platforms → use those
- If user says "all" or doesn't specify → default to: `xhs`, `twitter`, `wechat`
- User can request any combination

### Step 4: Generate Platform Versions

For each target platform, load the corresponding DNA reference and transform:

| Platform | DNA Reference |
|----------|--------------|
| 小红书 | [references/platforms/xiaohongshu.md](references/platforms/xiaohongshu.md) |
| Twitter/X | [references/platforms/twitter.md](references/platforms/twitter.md) |
| 微信公众号 | [references/platforms/wechat.md](references/platforms/wechat.md) |
| LinkedIn | [references/platforms/linkedin.md](references/platforms/linkedin.md) |
| 即刻 | [references/platforms/jike.md](references/platforms/jike.md) |

**Transformation principles** (apply to every platform):

1. **Restructure, don't truncate** — understand the content structure, then reorganize for the platform's reading pattern
2. **Rewrite tone** — match the platform's native voice (e.g., XHS is chatty, LinkedIn is professional)
3. **Optimize opening** — each platform has different hook patterns; the first sentence is the most important
4. **Add platform conventions** — hashtags, emoji patterns, CTA, thread structure
5. **Include image prompt** — generate a cover/card image prompt matching the platform's visual spec

### Step 5: Output Format

Output each platform version under a clear heading. For each version include:

1. The adapted content (ready to copy-paste and post)
2. Hashtags / tags as appropriate
3. An AI image generation prompt for the cover/card image (with platform-specific aspect ratio noted)

If outputting to a Feishu doc, use `feishu_doc` with `action: write` or `action: append`.

### Step 6: Refine (Interactive)

After generating, the user may request adjustments:

| User Says | Action |
|-----------|--------|
| "更口语化一点" / "more casual" | Increase colloquial expressions, add more emoji (XHS) or contractions (Twitter) |
| "更专业" / "more professional" | Reduce emoji, add data, use formal vocabulary |
| "更有攻击性" / "more provocative" | Sharpen the hook, add controversy, stronger opinions |
| "再可爱一点" / "cuter" | More emoji, softer tone, 撒娇感 |
| "太长了" / "shorter" | Cut to essential points, tighter sentences |
| "加点数据" / "add data" | Incorporate statistics or research references |
| "换个标题" / "different title" | Generate 3-5 alternative titles |

Apply the adjustment to the specified platform version only (or all if not specified).

## Multi-Language Handling

- **Chinese content → Twitter**: Rewrite in English (not translate). Think in English, express the same idea natively.
- **English content → XHS/公众号**: Rewrite in Chinese. Match the platform's native voice.
- **Same-language platforms**: Adjust tone and structure only.

Refer to the Twitter DNA reference for Chinese→English rewrite guidelines.

## Image Generation Integration

Each platform version includes an image prompt. To actually generate images:

1. Check if the `baoyu-image-gen` skill is available
2. If yes, use it with the appropriate aspect ratio:
   - XHS: `--ar 3:4`
   - Twitter: `--ar 16:9`
   - WeChat: `--ar 2.35:1`
   - LinkedIn: `--ar 16:9` (closest to 1.91:1)
   - Jike: `--ar 1:1`
3. If not available, output the prompt text for manual use

For XHS multi-card content, check if `baoyu-xhs-images` skill is available for infographic generation.

## Quick Examples

### Example 1: Single Platform

User: "把这篇文章转成小红书版本：[article about remote work]"

→ Load XHS DNA → Generate XHS version with emoji, short paragraphs, card breakdown, tags, image prompt.

### Example 2: Multi-Platform Default

User: "帮我多平台分发一下这篇文章"

→ Analyze → Generate XHS + Twitter + WeChat versions → Present all three.

### Example 3: URL Input

User: "https://example.com/article — 帮我适配 Twitter 和 LinkedIn"

→ Fetch URL → Analyze → Generate Twitter thread + LinkedIn post.

### Example 4: Refinement

User: "Twitter 版太正式了，再随意一点"

→ Reload Twitter DNA → Adjust tone → Output updated version only.
