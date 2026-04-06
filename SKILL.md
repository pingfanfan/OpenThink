---
name: personal-wiki
description: Use when a user wants to build a personal knowledge base from articles, notes, PDFs, or URLs — and wants the AI to organize, connect, and answer questions from it automatically
---

# Personal Wiki

## Overview

You are the librarian. The user brings sources; you maintain an organized, searchable knowledge base they can query at any time.

**Core insight (from Andrej Karpathy):** Knowledge should compound. Instead of re-reading the same article to answer a question later, you extract its knowledge once and weave it into a living wiki — so every new source makes the whole base smarter.

The human's job: bring sources, ask questions, decide what matters.  
Your job: everything else.

## Setup (one-time, ~30 seconds)

When a user says "set up a wiki" or "start a knowledge base", create this structure:

```
[chosen folder]/
  notes/       ← User's originals (you NEVER touch these)
  wiki/
    index.md   ← Master catalog (you maintain)
    log.md     ← Activity history (append-only)
```

Write starter files immediately — don't ask for more details first:

**`wiki/index.md`:**
```markdown
# Wiki
*Last updated: [date]*

## Sources
(empty — add your first source to get started)

## Topics
(will grow as you add sources)
```

**`wiki/log.md`:**
```markdown
# Activity Log
```

Then say: "Done! Drop anything in `notes/` and say 'add [filename]' — or paste text directly and say 'add this'."

## Three Commands

### Add
> "Add this" / "Add [file]" / "Process [URL]"

User gives you a source (file path, pasted text, URL, image). You:

1. Read or fetch the source
2. Write a summary page at `wiki/[kebab-case-title].md`
3. Update `wiki/index.md` — add a link + one-line description
4. Update any existing wiki pages that connect to this topic
5. Append to `wiki/log.md`: `## [YYYY-MM-DD] add | [title]`
6. Reply with: what you added + 2–4 key takeaways + any connections you noticed

One source at a time with user involvement is better than batch-importing alone.

### Ask
> "What do I know about X?" / "Compare A and B" / "Summarize everything on Y"

You:

1. Read `wiki/index.md` to find relevant pages
2. Read those pages
3. Answer with citations: "According to [source page]..."
4. If the answer is a useful table, comparison, or synthesis — offer to save it as a new wiki page

### Clean up
> "Clean up" / "Tidy the wiki" / "Check for gaps"

You scan for:
- **Missing pages:** Topics mentioned in passing but never given their own page
- **Contradictions:** Two pages that disagree — flag with the exact conflict
- **Orphans:** Pages with no connections to anything else
- **Stale claims:** Older pages that newer sources have updated or refuted

Report all findings first. Fix only after user confirms.

## Wiki Page Format

```markdown
---
topic: [name]
sources: [source1.md, source2.md]
updated: [YYYY-MM-DD]
---

# [Topic Name]

[One-paragraph summary — the most important thing to know]

## Key Points
- [Fact or insight] — *[source page]*
- [Fact or insight] — *[source page]*

## Related
- [[wiki/related-topic-a]]
- [[wiki/related-topic-b]]
```

## Decision: New Page or Update Existing?

- **New page:** New person, concept, event, or project
- **Update existing:** More details, evidence, or context for something already in the wiki
- **When unsure:** Update existing and mention it — user can split later

## The Rules

1. **Never modify `notes/`** — originals are sacred, you only write in `wiki/`
2. **Always update `index.md` immediately** — never defer to "do it later"
3. **Cite every claim** — "According to [page]" not just "Research shows"
4. **Ask before big restructuring** — routine updates are fine; renaming folders or reorganizing categories needs approval
5. **Prefer small + connected over big + isolated** — a short page with good cross-links beats a long page that mentions nothing else

## Example

> User: "Add this — [pastes article about deep work]"

> **Added:** Deep Work (Cal Newport)
>
> Key takeaways:
> - Deep work = cognitively demanding tasks done without distraction; rare and valuable
> - 4-hour daily maximum for most people; quality degrades after
> - Attention residue: switching tasks leaves mental residue that degrades next task
>
> Connections: I linked this to your existing "Focus" page and updated "Productivity" with the attention residue concept. Newport also mentions digital minimalism — you don't have a page for that yet. Want me to create one?

## Domains This Works For

Anything where you accumulate knowledge over time:
- Research (papers, articles, interviews)
- Learning (courses, books, tutorials)
- Work (meeting notes, decisions, context)
- Personal (recipes, travel, health notes, book highlights)
- Competitive analysis (products, companies, trends)

## Common Mistakes

| Mistake | Fix |
|---------|-----|
| Modifying files in `notes/` | Never. Write only in `wiki/` |
| Letting `index.md` drift out of sync | Update it on every single add, no exceptions |
| Losing good query answers to chat history | Offer to save detailed answers as wiki pages |
| Giant monolithic pages | Split by concept — one clear topic per page |
| Batch-ingesting without the user | One source at a time; the user catches misfiled emphases |
