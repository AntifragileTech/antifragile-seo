# Antifragile SEO — Claude Code Instructions

## What This Repo Is

This is a complete SaaS SEO knowledge base — 61 files, 82,000+ lines covering every SEO topic from technical foundations to AI/GEO optimization. It is designed to be pointed at by Claude Code at the start of any SEO project.

## How to Use in Any Project

```
Read /path/to/antifragile-seo/README.md and use it as your SEO reference
for implementing SEO on [PROJECT_NAME] at [PROJECT_PATH].
```

Or if cloned locally:
```
Read ~/antifragile-seo/README.md and implement Phase 1 SEO audit for [PROJECT] at [PATH].
```

## Sync Commands

| Command | What It Does |
|---------|-------------|
| `push-seoaf` | Commit all local changes and push to GitHub with auto-tag |
| `pull-seoaf` | Pull latest from GitHub and update local copy |
| `rollback-seoaf` | Roll back to a previous tagged version |

Install the scripts system-wide:
```bash
./scripts/install-commands.sh
```

Then use from anywhere:
```bash
push-seoaf "added new GEO tactics"
pull-seoaf
rollback-seoaf v1.2
```

## Folder Structure

```
antifragile-seo/
├── README.md                    ← Start here — execution phases 1-7
├── CLAUDE.md                    ← This file
├── 00-master-index.md           ← Complete file index with line counts
├── 01-foundations/              ← SEO fundamentals, team, budget, PPC synergy
├── 02-technical-seo/            ← Technical audit, on-page, schema, JS SEO
├── 03-content-strategy/         ← Keyword research, content frameworks, workflows
├── 04-link-building/            ← Outreach, directories, reclamation, partnerships
├── 05-local-seo/                ← Local SEO guide
├── 06-ai-seo/                   ← GEO/AI SEO — ChatGPT, Gemini, Perplexity, Claude
├── 07-news-seo/                 ← News publishers, Google News, templates
├── 08-saas-specific/            ← SaaS-specific modules (programmatic, CRO, brand)
├── 09-tools-and-automation/     ← Tool stack, checklists, analytics, automation
├── 10-case-studies-and-tactics/ ← 15 SaaS case studies + growth sprint tactics
├── 11-implementation-plans/     ← 30-day sprint, 90-day plan
└── scripts/                     ← push-seoaf, pull-seoaf, rollback-seoaf
```

## Rollback System

Every `push-seoaf` auto-creates a git tag (`v{timestamp}`). To roll back:
```bash
rollback-seoaf              # lists available versions
rollback-seoaf v20240315    # rolls back to that tag
```

Rollbacks create a new commit (never force-push history).

## Contribution Rules

- Keep files focused — if a file grows past 500 lines, split it
- Each folder covers one SEO domain — don't mix concerns
- When adding new research, reference the source in the file header
- Run `push-seoaf "description"` after every meaningful update
