# CLAUDE CODE INSTRUCTIONS
# How to Use This GEO Citation Guide with Claude Code

## Overview

This folder contains a complete research-backed playbook for optimizing a website to be cited by AI chatbots (ChatGPT, Gemini, Perplexity, Copilot, Claude). When working on a site, Claude Code should reference these files as the source of truth for GEO optimization.

## How to Use This Guide as a Claude Code Agent

### When Starting a New GEO Project

1. **Read the README.md first** — understand the full scope
2. **Read `01-foundations/`** — understand how AI citations work before making changes
3. **Run the technical audit** using `07-checklists/technical-audit-checklist.md`
4. **Implement fixes** in priority order (see Priority Implementation Order below)

### Priority Implementation Order

When optimizing a site, work through these in order:

#### Phase 1: Technical Foundation (Do First — Immediate Impact)

**1. Fix robots.txt**
- Reference: `02-technical/robots-txt-setup.md`
- Template: `06-templates/robots-txt-template.txt`
- Action: Ensure all AI crawlers are allowed
- How: Edit or create `robots.txt` at site root

**2. Add Schema Markup**
- Reference: `02-technical/schema-markup-guide.md`
- Templates: `06-templates/schema-templates.json`
- Action: Add Organization, Article, FAQPage schema to key pages
- How: Add `<script type="application/ld+json">` blocks to page `<head>`
- Critical: Fill ALL properties, not just required ones

**3. Add llms.txt**
- Reference: `02-technical/llms-txt-setup.md`
- Action: Create llms.txt at site root to guide AI discovery
- How: List 10-30 most important pages with descriptions in Markdown format

**4. Configure AI Crawler Strategy**
- Reference: `02-technical/ai-crawler-strategy.md`
- Action: Review and optimize which AI bots are allowed/blocked
- How: Implement split strategy (allow retrieval bots, decide on training bots)

**5. Submit to Search Engines**
- Reference: `02-technical/sitemap-and-crawling.md`
- Action: Ensure XML sitemap exists, submit to Google + Bing
- How: Generate/update sitemap, submit via webmaster tools

**6. Fix Site Architecture Issues**
- Reference: `02-technical/site-architecture.md`
- Action: Ensure SSR, HTTPS, semantic HTML, fast loading
- How: Audit and fix rendering, performance, HTML structure

#### Phase 2: Content Optimization (Week 2-4)

**7. Restructure Top Pages for AI Extraction**
- Reference: `03-content-strategy/answer-first-writing.md`
- Action: Rewrite top 5-10 pages using answer-first structure
- How: Move answers to first 40-60 words of each section, add tables, add FAQ sections
- Template: `06-templates/content-brief-template.md`

**8. Create Original Research Content**
- Reference: `03-content-strategy/original-research.md`
- Action: Publish at least one data-driven piece
- How: Analyze internal data, create survey, or produce benchmarks

**9. Optimize Content Formats**
- Reference: `03-content-strategy/content-formats-ranked.md`
- Action: Ensure you have comparison articles, FAQ pages, how-to guides
- How: Create new content in high-citation formats

#### Phase 3: Entity & Authority (Ongoing)

**10. Build Entity Signals**
- Reference: `03-content-strategy/entity-and-authority.md`
- Action: Claim profiles, build reviews, earn mentions
- How: Create/update profiles on all platforms listed

**11. Platform-Specific Optimization**
- Reference: `04-platform-specific/` (all files)
- Action: Optimize for each AI platform's specific requirements
- How: Follow platform-specific checklists

#### Phase 4: Monitor & Iterate (Monthly)

**12. Set Up Monitoring**
- Reference: `05-monitoring/tracking-and-audit.md`
- Action: Run initial audit, set up monthly cadence
- Template: `06-templates/audit-spreadsheet.md`
- Checklist: `07-checklists/monthly-review-checklist.md`

**13. Set Up AI Traffic Analytics**
- Reference: `05-monitoring/ai-traffic-analytics.md`
- Action: Configure GA4, Bing AI dashboard, UTM tracking for AI referrals
- How: Add regex filters for AI referral sources, set up custom dimensions

#### Phase 5: Advanced Optimization (When Ready)

**14. Build Content Knowledge Graph**
- Reference: `08-advanced/content-knowledge-graph.md`
- Action: Create interconnected entity relationships across site using @id cross-referencing
- How: Map entities, add sameAs links, build internal topic clusters

**15. Optimize for AI Agents**
- Reference: `08-advanced/agent-mode-optimization.md`
- Action: Prepare site for AI agents that browse, transact, and take actions
- How: Add action-oriented schema, clear CTAs, machine-readable forms

**16. E-commerce Product Optimization**
- Reference: `08-advanced/ecommerce-geo.md`
- Action: Optimize product pages for AI shopping recommendations
- How: Add Product schema with full attributes, comparison tables, review markup

**17. Scale with Programmatic GEO**
- Reference: `08-advanced/programmatic-geo.md`
- Action: Apply GEO techniques across 50+ pages using automation
- How: Use Python scripts for bulk schema injection, content templating, sitemap generation

**18. Implement Emerging Standards**
- Reference: `08-advanced/emerging-standards.md`
- Action: Stay ahead with TDMRep, ai.txt, IAB CoMP, WebMCP
- How: Add machine-readable rights declarations and AI interaction protocols

---

## Quick Reference: Common Claude Code Tasks

### "Add schema markup to my site"
1. Read `02-technical/schema-markup-guide.md`
2. Copy templates from `06-templates/schema-templates.json`
3. Customize with site-specific data
4. Add to page `<head>` as `<script type="application/ld+json">`
5. Validate with Google Rich Results Test

### "Fix my robots.txt for AI"
1. Read `02-technical/robots-txt-setup.md`
2. Copy from `06-templates/robots-txt-template.txt`
3. Replace YOURDOMAIN.com with actual domain
4. Deploy to site root
5. Verify with `curl https://domain.com/robots.txt`

### "Optimize this page for AI citations"
1. Read `03-content-strategy/answer-first-writing.md`
2. Use `07-checklists/pre-publish-checklist.md`
3. Restructure content: answer-first, add tables, add FAQ
4. Add Article + FAQPage schema
5. Ensure visible author bio and dates

### "Audit my AI visibility"
1. Read `05-monitoring/tracking-and-audit.md`
2. Set up tracker from `06-templates/audit-spreadsheet.md`
3. Run 25 queries across 5 platforms
4. Document results and calculate metrics
5. Identify gaps using content gap analysis

### "Create a new article optimized for AI"
1. Use `06-templates/content-brief-template.md` as starting brief
2. Follow `03-content-strategy/answer-first-writing.md` for structure
3. Check `03-content-strategy/content-formats-ranked.md` for best format
4. Run `07-checklists/pre-publish-checklist.md` before publishing
5. Add schema, submit to search engines, distribute

### "Set up llms.txt for my site"
1. Read `02-technical/llms-txt-setup.md`
2. Identify top 10-30 pages to include
3. Write Markdown-formatted llms.txt with page descriptions
4. Deploy to site root at `/llms.txt`
5. Optionally create `/llms-full.txt` with expanded content

### "Track AI traffic in analytics"
1. Read `05-monitoring/ai-traffic-analytics.md`
2. Set up GA4 regex filters for AI referral sources
3. Configure Bing Webmaster AI Performance dashboard
4. Add UTM parameters for AI-specific campaigns
5. Set up monthly reporting on AI traffic KPIs

### "Optimize for AI agents and browsing"
1. Read `08-advanced/agent-mode-optimization.md`
2. Add action-oriented schema (OrderAction, ReserveAction)
3. Ensure forms are machine-readable with proper labels
4. Add clear CTAs and structured navigation
5. Test with AI browsing tools (ChatGPT browse, Operator)

### "Optimize e-commerce pages for AI"
1. Read `08-advanced/ecommerce-geo.md`
2. Add Product schema with full attributes (price, availability, reviews)
3. Create comparison tables for product categories
4. Add FAQ sections addressing common purchase questions
5. Implement AggregateRating and Review schema

### "Scale GEO across many pages"
1. Read `08-advanced/programmatic-geo.md`
2. Audit which pages need GEO optimization
3. Write Python scripts for bulk schema injection
4. Apply answer-first content templates at scale
5. Validate with batch schema testing

---

## Key Numbers to Remember

- 40-60 words: optimal answer block length for AI extraction
- ~250 tokens: optimal chunk size for RAG retrieval
- 2,000+ words: target length for pillar content (3x more citations)
- 3-5 FAQ items per page with FAQPage schema
- 41% citation rate with FAQ schema vs 15% without
- 61.7% citation rate with rich schema vs 41.6% generic (Growth Marshal, n=730)
- 2.5x citation boost from HTML tables vs paragraph text
- +22-41% visibility from including statistics (Princeton GEO study)
- 4.4x better conversion: AI traffic vs organic Google traffic
- 527% YoY growth in AI referral traffic (Jan-May 2025)
- 87.4% of AI referral traffic comes from ChatGPT
- 13.8% citation rate for Perplexity (highest of all platforms)
- 86% of AI citations come from brand-managed (first-party) sources
- 0.334 correlation: brand search volume is strongest predictor of LLM citations
- 15+ recognized entities per page: 4.8x higher selection probability
- 844K+ sites have adopted llms.txt standard
- 40-60% of cited sources change month to month — freshness matters
- 4-7x more AI citations for podcasts with transcripts
- 4-8 weeks for foundation work to show initial results
- 3-6 months for meaningful citation improvements
- Review and update content at least quarterly

---

## File Map for Quick Reference

| Need | File |
|------|------|
| What is GEO? | `01-foundations/what-is-geo.md` |
| How AI finds sources | `01-foundations/how-ai-citations-work.md` |
| Platform differences | `01-foundations/platform-algorithms.md` |
| Robots.txt config | `02-technical/robots-txt-setup.md` |
| Schema implementation | `02-technical/schema-markup-guide.md` |
| Site architecture | `02-technical/site-architecture.md` |
| Sitemaps & crawling | `02-technical/sitemap-and-crawling.md` |
| llms.txt setup | `02-technical/llms-txt-setup.md` |
| AI crawler strategy | `02-technical/ai-crawler-strategy.md` |
| Writing for AI | `03-content-strategy/answer-first-writing.md` |
| Original research | `03-content-strategy/original-research.md` |
| Best content formats | `03-content-strategy/content-formats-ranked.md` |
| Brand/entity building | `03-content-strategy/entity-and-authority.md` |
| Multimodal optimization | `03-content-strategy/multimodal-optimization.md` |
| RAG content optimization | `03-content-strategy/rag-content-optimization.md` |
| ChatGPT tactics | `04-platform-specific/chatgpt-optimization.md` |
| Google AI tactics | `04-platform-specific/google-gemini-aio.md` |
| Perplexity tactics | `04-platform-specific/perplexity-optimization.md` |
| Copilot tactics | `04-platform-specific/copilot-optimization.md` |
| Claude tactics | `04-platform-specific/claude-optimization.md` |
| Emerging AI platforms | `04-platform-specific/emerging-platforms.md` |
| Monitoring & tools | `05-monitoring/tracking-and-audit.md` |
| Manual audit process | `05-monitoring/manual-audit-process.md` |
| KPIs & metrics | `05-monitoring/kpis-and-metrics.md` |
| AI traffic analytics | `05-monitoring/ai-traffic-analytics.md` |
| Robots.txt template | `06-templates/robots-txt-template.txt` |
| Schema templates | `06-templates/schema-templates.json` |
| Content brief | `06-templates/content-brief-template.md` |
| Audit tracker | `06-templates/audit-spreadsheet.md` |
| Pre-publish checklist | `07-checklists/pre-publish-checklist.md` |
| Technical audit | `07-checklists/technical-audit-checklist.md` |
| Monthly routine | `07-checklists/monthly-review-checklist.md` |
| AI agent optimization | `08-advanced/agent-mode-optimization.md` |
| E-commerce GEO | `08-advanced/ecommerce-geo.md` |
| Content knowledge graph | `08-advanced/content-knowledge-graph.md` |
| Programmatic GEO | `08-advanced/programmatic-geo.md` |
| Emerging standards | `08-advanced/emerging-standards.md` |
