# Obsidian Clipper（文章收藏 Skill）

把网页文章保存到 Obsidian vault 里，落盘为干净的 Markdown：包含来源 URL、时间、可选标签，以及可选的 AI 总结（由 agent 生成后传入）。

## 你会得到什么

- 一个 Codex/OpenClaw skill：用于识别“收藏/收录/保存到 Obsidian”的意图，并按工作流生成内容
- 一个落盘脚本：`scripts/clip_url.py`（stdlib-only，负责安全文件名、创建目录、写入 Markdown）
- 默认行为：作为 skill 使用时，收藏链接会生成摘要（除非用户明确说不要）

## 目录结构

- `SKILL.md`：skill 的触发规则与工作流说明
- `scripts/clip_url.py`：把 URL 写入 Obsidian 的落盘脚本
- `references/extraction-notes.md`：抽取/反爬/动态页面的处理建议
- `sync_to_openclaw_workspace.sh`：把本仓库同步到 OpenClaw runtime skills 目录

## 快速开始（直接运行脚本）

1) 设置 vault 路径（必须是本机已存在的目录）：

```bash
export OBSIDIAN_VAULT="/ABS/PATH/TO/YourVault"
```

2) 写入一篇文章（默认保存到 `Clippings/`）：

```bash
python3 scripts/clip_url.py \
  --url "https://example.com" \
  --tags "tag1,tag2"
```

成功后脚本会输出生成的 Markdown 文件路径。

## 常用参数

- `--vault`：vault 路径（不传则读 `OBSIDIAN_VAULT`）
- `--folder`：vault 内的保存子目录（默认 `Clippings`）
- `--title`：标题（不传默认用站点 host）
- `--tags`：标签（逗号/分号/空格分隔均可，`#tag` 也可）
- `--note`：附注（会写入 `## Note`）
- `--summary`：总结文本（可直接传；与 `--summary-file` 二选一即可）
- `--summary-file`：总结文件路径（UTF-8 文本；由 agent 生成总结后写到该文件）
- `--require-summary`：强制要求摘要非空（缺失则退出非 0；建议在 skill 调用时开启）
- `--no-fetch`：不抓取网页正文，只写元信息/总结/附注

示例（带总结与备注）：

```bash
python3 scripts/clip_url.py \
  --url "https://example.com" \
  --title "Example Article" \
  --tags "#ai reading" \
  --note "后续可以用在 xxx 项目里" \
  --summary-file "/tmp/summary.md"
```

## 作为 OpenClaw runtime skill 使用

本仓库用于开发，OpenClaw runtime 默认从 `~/.openclaw/workspace/skills/` 读取 skills。同步命令：

```bash
./sync_to_openclaw_workspace.sh
```

同步后路径为：`~/.openclaw/workspace/skills/obsidian-clipper`。

## 抽取质量与边界

- `scripts/clip_url.py` 自带非常轻量的 HTML -> 文本抽取，适合“尽快落盘”和“可回看”场景。
- 页面动态加载、反爬或需要登录时，建议按 `references/extraction-notes.md` 的策略处理（必要时询问用户是否允许使用浏览器类 skill）。
