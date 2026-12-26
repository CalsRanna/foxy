# AGENTS.md

## Foxy 项目约定

- 产品方向、视觉规范和交互例外由项目负责人决定。保留需求范围外的行为。
- 动手前先读 [CONVENTIONS.md](CONVENTIONS.md) 的相关章节。游戏数据模块按[模块清单](doc/module-workflow.md)选择入口，说明对照的同类实现和必要差异。
- 沿用现有主题令牌、组件、目录、命名和生成方式。约定与样例冲突时指出具体位置，涉及产品取舍时先确认。禁止为通过检查放宽规则或添加无依据的 `ignore`。
- 新增公共参数、抽象或生成选项前，说明当前调用方、真实差异及现有实现的局限。固定行为优先放进已有组件，单次业务例外留在所属模块。
- 禁止手改生成文件。修改生成输入后重新生成并核对差异。改动详情页 Tab 或选择器时，检查功能目录、路由回退和字段语义有无意外变化。
- 按模块清单执行适用检查，交付时列出对照实现、必要差异、实际验证和未验证项。

Behavioral guidelines to reduce common LLM coding mistakes. Merge with project-specific instructions as needed.

**Tradeoff:** These guidelines bias toward caution over speed. For trivial tasks, use judgment.

## 1. Think Before Coding

**Don't assume. Don't hide confusion. Surface tradeoffs.**

Before implementing:

- State your assumptions explicitly. If uncertain, ask.
- If multiple interpretations exist, present them - don't pick silently.
- If a simpler approach exists, say so. Push back when warranted.
- If something is unclear, stop. Name what's confusing. Ask.

## 2. Simplicity First

**Minimum code that solves the problem. Nothing speculative.**

- No features beyond what was asked.
- No abstractions for single-use code.
- No "flexibility" or "configurability" that wasn't requested.
- No error handling for impossible scenarios.
- If you write 200 lines and it could be 50, rewrite it.

Ask yourself: "Would a senior engineer say this is overcomplicated?" If yes, simplify.

## 3. Surgical Changes

**Touch only what you must. Clean up only your own mess.**

When editing existing code:

- Don't "improve" adjacent code, comments, or formatting.
- Don't refactor things that aren't broken.
- Match existing style, even if you'd do it differently.
- If you notice unrelated dead code, mention it - don't delete it.

When your changes create orphans:

- Remove imports/variables/functions that YOUR changes made unused.
- Don't remove pre-existing dead code unless asked.

The test: Every changed line should trace directly to the user's request.

## 4. Goal-Driven Execution

**Define success criteria. Loop until verified.**

Transform tasks into verifiable goals:

- "Add validation" → "Write tests for invalid inputs, then make them pass"
- "Fix the bug" → "Write a test that reproduces it, then make it pass"
- "Refactor X" → "Ensure tests pass before and after"

For multi-step tasks, state a brief plan:
```
1. [Step] → verify: [check]
2. [Step] → verify: [check]
3. [Step] → verify: [check]
```

Strong success criteria let you loop independently. Weak criteria ("make it work") require constant clarification.

---

**These guidelines are working if:** fewer unnecessary changes in diffs, fewer rewrites due to overcomplication, and clarifying questions come before implementation rather than after mistakes.
