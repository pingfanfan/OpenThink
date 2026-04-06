# personal-wiki

**让 AI 帮你维护一个永远不会过时的知识库。**  
**Let AI maintain a personal knowledge base that never goes stale.**

---

## 这是什么 / What is this

你扔进去文章、笔记、PDF、链接——AI 自动整理、建立连接、随时回答你的问题。

Drop in articles, notes, PDFs, or URLs — the AI organizes everything, connects the dots, and answers your questions on demand.

灵感来自 [Andrej Karpathy 的 LLM Wiki 构想](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f)。  
Inspired by [Andrej Karpathy's LLM Wiki proposal](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f).

---

## 安装 / Install

```bash
curl -fsSL https://raw.githubusercontent.com/pingfanfan/OpenThink/main/install.sh | sh
```

支持 Claude Code、OpenAgentKit 等兼容 `~/.agentskills` 标准的 agent。  
Works with Claude Code and any agent supporting the `~/.agentskills` standard.

---

## 使用 / Usage

安装完成后，打开你的 AI agent，直接说：

After installing, open your AI agent and say:

```
帮我建一个 wiki，用来记录我的读书笔记
```
```
Help me set up a wiki to track my research on machine learning
```

AI 会自动建好目录，之后你只需要三句话：

The AI sets up the structure. From then on, just three commands:

| 操作 | 说什么 |
|------|--------|
| 加入新内容 | "添加这篇文章 [粘贴内容]" / "Add this [paste]" |
| 提问 | "关于 X 我知道些什么？" / "What do I know about X?" |
| 整理 | "整理一下 wiki" / "Clean up the wiki" |

---

## 工作原理 / How it works

```
notes/       ← 你的原始资料（AI 绝不修改）
wiki/
  index.md   ← AI 维护的目录
  log.md     ← 操作历史
  *.md       ← 每个主题一个页面
```

每次你加入新内容，AI 会：提取要点 → 写入对应页面 → 更新目录 → 标注来源。

On every add, the AI extracts key points, updates relevant pages, maintains the index, and cites every claim.

---

## 适合什么场景 / Use cases

- 读书笔记 / Book highlights
- 论文研究 / Research papers  
- 工作记录 / Work decisions and context
- 学习某个领域 / Learning a new domain
- 竞品分析 / Competitive analysis

---

## 手动安装 / Manual install

```bash
# Claude Code
mkdir -p ~/.claude/skills/personal-wiki
curl -fsSL https://raw.githubusercontent.com/pingfanfan/OpenThink/main/SKILL.md \
  -o ~/.claude/skills/personal-wiki/SKILL.md
```

---

## License

MIT
