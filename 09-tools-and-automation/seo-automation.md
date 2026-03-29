# SEO Automation

> Automated workflows, scripts, and efficiency tools.


---

# SEO Automation for SaaS: The Complete Implementation Guide

## Table of Contents

1. [Why Automate SEO for SaaS](#why-automate-seo-for-saas)
2. [Automating Technical SEO Audits](#automating-technical-seo-audits)
3. [Automated SEO Reporting](#automated-seo-reporting)
4. [Content Optimization Automation](#content-optimization-automation)
5. [Automated Internal Linking](#automated-internal-linking)
6. [Programmatic Content Generation](#programmatic-content-generation)
7. [Automated Rank Tracking Alerts](#automated-rank-tracking-alerts)
8. [Broken Link Monitoring Automation](#broken-link-monitoring-automation)
9. [Schema Markup Automation](#schema-markup-automation)
10. [Redirect Management Automation](#redirect-management-automation)
11. [SEO Testing Automation (A/B & Split)](#seo-testing-automation)
12. [AI-Powered SEO Workflows](#ai-powered-seo-workflows)
13. [Google Apps Script for SEO](#google-apps-script-for-seo)
14. [Python Scripts for SEO Automation](#python-scripts-for-seo-automation)
15. [n8n / Zapier SEO Workflows](#n8n--zapier-seo-workflows)
16. [Building Your SaaS SEO Automation Stack](#building-your-saas-seo-automation-stack)

---

## Why Automate SEO for SaaS

SaaS companies operate at scale -- hundreds or thousands of pages across documentation, blog posts, feature pages, comparison pages, and integrations directories. Manual SEO management at this scale is neither sustainable nor competitive. Automation solves three critical problems:

- **Velocity**: Ship SEO improvements in hours instead of weeks.
- **Consistency**: Enforce SEO standards across every page without human oversight drift.
- **Detection**: Surface issues (broken links, ranking drops, indexing problems) the moment they happen, not during a quarterly audit.

The automation stack for SaaS SEO typically spans three layers:

| Layer | Purpose | Tools |
|-------|---------|-------|
| **Monitoring** | Detect issues and changes | Python crawlers, Screaming Frog API, Google Search Console API |
| **Processing** | Analyze data and make decisions | Python/Node scripts, AI models, Google Sheets |
| **Action** | Implement fixes and optimizations | CMS APIs, GitHub Actions, n8n/Zapier, Google Apps Script |

---

## Automating Technical SEO Audits

Technical audits should run continuously, not quarterly. The goal is a pipeline that crawls your site, flags issues, and routes them to the right team.

### Python: Automated Crawl + Issue Detection

```python
"""
automated_technical_audit.py
Crawls a SaaS site, checks for common technical SEO issues,
and sends a Slack alert with findings.
"""

import requests
from bs4 import BeautifulSoup
from urllib.parse import urljoin, urlparse
import time
import json

class SEOAuditor:
    def __init__(self, base_url, max_pages=500):
        self.base_url = base_url
        self.max_pages = max_pages
        self.visited = set()
        self.issues = {
            "missing_title": [],
            "duplicate_titles": {},
            "missing_meta_description": [],
            "missing_h1": [],
            "multiple_h1": [],
            "missing_alt_text": [],
            "slow_pages": [],
            "large_pages": [],
            "broken_internal_links": [],
            "missing_canonical": [],
            "noindex_pages": [],
            "thin_content": [],
        }
        self.titles_seen = {}

    def crawl(self):
        queue = [self.base_url]
        while queue and len(self.visited) < self.max_pages:
            url = queue.pop(0)
            if url in self.visited:
                continue
            self.visited.add(url)

            try:
                start = time.time()
                resp = requests.get(url, timeout=15,
                    headers={"User-Agent": "SaaSBot/SEOAudit 1.0"})
                load_time = time.time() - start

                if resp.status_code != 200:
                    self.issues["broken_internal_links"].append(
                        {"url": url, "status": resp.status_code})
                    continue

                self.audit_page(url, resp.text, load_time,
                                len(resp.content))

                # Extract internal links for crawling
                soup = BeautifulSoup(resp.text, "html.parser")
                for link in soup.find_all("a", href=True):
                    href = urljoin(url, link["href"])
                    if urlparse(href).netloc == urlparse(self.base_url).netloc:
                        if href not in self.visited:
                            queue.append(href.split("#")[0])

            except requests.RequestException as e:
                self.issues["broken_internal_links"].append(
                    {"url": url, "error": str(e)})

            time.sleep(0.5)  # Polite crawling delay

    def audit_page(self, url, html, load_time, page_size):
        soup = BeautifulSoup(html, "html.parser")

        # Title check
        title_tag = soup.find("title")
        title = title_tag.get_text(strip=True) if title_tag else None
        if not title:
            self.issues["missing_title"].append(url)
        else:
            if title in self.titles_seen:
                self.issues["duplicate_titles"].setdefault(
                    title, [self.titles_seen[title]]).append(url)
            self.titles_seen[title] = url

        # Meta description
        meta_desc = soup.find("meta", attrs={"name": "description"})
        if not meta_desc or not meta_desc.get("content", "").strip():
            self.issues["missing_meta_description"].append(url)

        # H1 checks
        h1_tags = soup.find_all("h1")
        if len(h1_tags) == 0:
            self.issues["missing_h1"].append(url)
        elif len(h1_tags) > 1:
            self.issues["multiple_h1"].append(url)

        # Alt text for images
        images = soup.find_all("img")
        for img in images:
            if not img.get("alt", "").strip():
                self.issues["missing_alt_text"].append(
                    {"url": url, "src": img.get("src", "unknown")})

        # Page speed
        if load_time > 3.0:
            self.issues["slow_pages"].append(
                {"url": url, "load_time": round(load_time, 2)})

        # Page size (> 3MB is problematic)
        if page_size > 3_000_000:
            self.issues["large_pages"].append(
                {"url": url, "size_mb": round(page_size / 1_000_000, 2)})

        # Canonical tag
        canonical = soup.find("link", attrs={"rel": "canonical"})
        if not canonical:
            self.issues["missing_canonical"].append(url)

        # Noindex check
        robots_meta = soup.find("meta", attrs={"name": "robots"})
        if robots_meta and "noindex" in robots_meta.get("content", ""):
            self.issues["noindex_pages"].append(url)

        # Thin content (< 300 words)
        text = soup.get_text(separator=" ", strip=True)
        word_count = len(text.split())
        if word_count < 300:
            self.issues["thin_content"].append(
                {"url": url, "word_count": word_count})

    def generate_report(self):
        report = {"total_pages_crawled": len(self.visited), "issues": {}}
        for issue_type, items in self.issues.items():
            if items:
                count = len(items) if isinstance(items, list) else len(items.keys())
                report["issues"][issue_type] = {
                    "count": count,
                    "details": items if isinstance(items, list) else items
                }
        return report

    def send_slack_alert(self, webhook_url, report):
        summary_lines = [
            f"*SEO Audit Complete* - {report['total_pages_crawled']} pages crawled\n"
        ]
        for issue_type, data in report["issues"].items():
            emoji = ":red_circle:" if data["count"] > 10 else ":warning:"
            summary_lines.append(
                f"{emoji} {issue_type.replace('_', ' ').title()}: "
                f"*{data['count']}* issues"
            )
        payload = {"text": "\n".join(summary_lines)}
        requests.post(webhook_url, json=payload)


# Usage -- schedule via cron or GitHub Actions
if __name__ == "__main__":
    auditor = SEOAuditor("https://your-saas-app.com", max_pages=1000)
    auditor.crawl()
    report = auditor.generate_report()

    with open("seo_audit_report.json", "w") as f:
        json.dump(report, f, indent=2)

    # Optional: alert team
    auditor.send_slack_alert(
        "https://hooks.slack.com/services/YOUR/WEBHOOK/URL", report)
```

### Scheduling with GitHub Actions

```yaml
# .github/workflows/seo-audit.yml
name: Weekly SEO Audit
on:
  schedule:
    - cron: '0 6 * * 1'  # Every Monday at 6 AM UTC
  workflow_dispatch:

jobs:
  audit:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: '3.12'
      - run: pip install requests beautifulsoup4
      - run: python scripts/automated_technical_audit.py
        env:
          SLACK_WEBHOOK: ${{ secrets.SLACK_WEBHOOK }}
      - uses: actions/upload-artifact@v4
        with:
          name: seo-audit-report
          path: seo_audit_report.json
```

---

## Automated SEO Reporting

Build dashboards that pull data from Google Search Console, Google Analytics, and third-party SEO tools automatically.

### Google Search Console API: Automated Performance Reports

```python
"""
gsc_automated_report.py
Pulls GSC data weekly and generates a performance report.
"""

from google.oauth2.credentials import Credentials
from googleapiclient.discovery import build
import pandas as pd
from datetime import datetime, timedelta

def get_gsc_data(site_url, credentials_path, days=28):
    """Pull search performance data from GSC API."""
    creds = Credentials.from_authorized_user_file(credentials_path)
    service = build("searchconsole", "v1", credentials=creds)

    end_date = datetime.now() - timedelta(days=3)  # GSC data lag
    start_date = end_date - timedelta(days=days)

    request_body = {
        "startDate": start_date.strftime("%Y-%m-%d"),
        "endDate": end_date.strftime("%Y-%m-%d"),
        "dimensions": ["query", "page"],
        "rowLimit": 5000,
        "dimensionFilterGroups": [{
            "filters": [{
                "dimension": "country",
                "operator": "equals",
                "expression": "usa"
            }]
        }]
    }

    response = service.searchanalytics().query(
        siteUrl=site_url, body=request_body).execute()

    rows = response.get("rows", [])
    data = []
    for row in rows:
        data.append({
            "query": row["keys"][0],
            "page": row["keys"][1],
            "clicks": row["clicks"],
            "impressions": row["impressions"],
            "ctr": round(row["ctr"] * 100, 2),
            "position": round(row["position"], 1)
        })

    return pd.DataFrame(data)


def find_quick_wins(df):
    """Identify queries ranking 4-20 with high impressions (quick wins)."""
    quick_wins = df[
        (df["position"] >= 4) &
        (df["position"] <= 20) &
        (df["impressions"] >= 100)
    ].sort_values("impressions", ascending=False)
    return quick_wins.head(25)


def find_declining_pages(current_df, previous_df):
    """Compare two periods to detect ranking declines."""
    merged = current_df.merge(
        previous_df, on=["query", "page"],
        suffixes=("_current", "_previous"))
    merged["position_change"] = (
        merged["position_current"] - merged["position_previous"])
    declining = merged[merged["position_change"] > 3].sort_values(
        "position_change", ascending=False)
    return declining


def generate_weekly_report(site_url, creds_path):
    """Generate a full weekly SEO report."""
    current = get_gsc_data(site_url, creds_path, days=7)
    previous = get_gsc_data(site_url, creds_path, days=14)

    report = {
        "period": "Last 7 days",
        "total_clicks": int(current["clicks"].sum()),
        "total_impressions": int(current["impressions"].sum()),
        "avg_position": round(current["position"].mean(), 1),
        "avg_ctr": round(current["ctr"].mean(), 2),
        "quick_wins": find_quick_wins(current).to_dict("records"),
        "top_pages": current.groupby("page")["clicks"]
            .sum().sort_values(ascending=False).head(10).to_dict(),
    }
    return report
```

### Google Apps Script: Auto-Email Weekly Reports

```javascript
/**
 * Google Apps Script that emails a weekly SEO summary
 * from a Google Sheet connected to GSC data.
 * Set up a weekly time-based trigger in Apps Script.
 */

function sendWeeklySEOReport() {
  const sheet = SpreadsheetApp.getActiveSpreadsheet()
    .getSheetByName("GSC Data");
  const data = sheet.getDataRange().getValues();
  const headers = data[0];

  // Calculate summary metrics
  let totalClicks = 0, totalImpressions = 0, positionSum = 0;
  const pagePerformance = {};

  for (let i = 1; i < data.length; i++) {
    const row = data[i];
    const clicks = row[headers.indexOf("Clicks")];
    const impressions = row[headers.indexOf("Impressions")];
    const position = row[headers.indexOf("Position")];
    const page = row[headers.indexOf("Page")];

    totalClicks += clicks;
    totalImpressions += impressions;
    positionSum += position;

    if (!pagePerformance[page]) {
      pagePerformance[page] = { clicks: 0, impressions: 0 };
    }
    pagePerformance[page].clicks += clicks;
    pagePerformance[page].impressions += impressions;
  }

  // Build top pages list
  const topPages = Object.entries(pagePerformance)
    .sort((a, b) => b[1].clicks - a[1].clicks)
    .slice(0, 10);

  // Compose email
  let body = `<h2>Weekly SEO Report</h2>
    <p><strong>Total Clicks:</strong> ${totalClicks.toLocaleString()}</p>
    <p><strong>Total Impressions:</strong> ${totalImpressions.toLocaleString()}</p>
    <p><strong>Avg Position:</strong> ${(positionSum / (data.length - 1)).toFixed(1)}</p>
    <h3>Top 10 Pages by Clicks</h3>
    <table border="1" cellpadding="5">
      <tr><th>Page</th><th>Clicks</th><th>Impressions</th></tr>`;

  topPages.forEach(([page, stats]) => {
    body += `<tr>
      <td>${page}</td>
      <td>${stats.clicks}</td>
      <td>${stats.impressions}</td>
    </tr>`;
  });
  body += "</table>";

  MailApp.sendEmail({
    to: "seo-team@your-saas.com",
    subject: `Weekly SEO Report - ${new Date().toLocaleDateString()}`,
    htmlBody: body
  });
}
```

---

## Content Optimization Automation

Automate the process of auditing existing content against target keywords, checking readability, and suggesting improvements.

### Python: Content Optimization Scorer

```python
"""
content_optimizer.py
Scores a page against a target keyword and returns
actionable optimization suggestions.
"""

import requests
from bs4 import BeautifulSoup
from collections import Counter
import re
import math

class ContentOptimizer:
    def __init__(self, url, target_keyword):
        self.url = url
        self.keyword = target_keyword.lower()
        self.keyword_parts = self.keyword.split()
        resp = requests.get(url, timeout=15)
        self.soup = BeautifulSoup(resp.text, "html.parser")
        self.body_text = self.soup.get_text(separator=" ", strip=True).lower()
        self.word_count = len(self.body_text.split())

    def score(self):
        results = {
            "url": self.url,
            "target_keyword": self.keyword,
            "word_count": self.word_count,
            "checks": [],
            "total_score": 0,
            "max_score": 0,
        }

        checks = [
            self._check_title(),
            self._check_meta_description(),
            self._check_h1(),
            self._check_subheadings(),
            self._check_keyword_density(),
            self._check_first_paragraph(),
            self._check_url_keyword(),
            self._check_image_alt(),
            self._check_content_length(),
            self._check_internal_links(),
            self._check_readability(),
        ]

        for check in checks:
            results["checks"].append(check)
            results["total_score"] += check["score"]
            results["max_score"] += check["max_score"]

        results["percentage"] = round(
            results["total_score"] / results["max_score"] * 100, 1)
        return results

    def _check_title(self):
        title = self.soup.find("title")
        title_text = title.get_text(strip=True).lower() if title else ""
        has_keyword = self.keyword in title_text
        length_ok = 30 <= len(title_text) <= 60
        score = (5 if has_keyword else 0) + (3 if length_ok else 0)
        return {
            "name": "Title Tag",
            "score": score, "max_score": 8,
            "details": f"Title: '{title_text}' | "
                       f"Keyword present: {has_keyword} | "
                       f"Length OK: {length_ok} ({len(title_text)} chars)"
        }

    def _check_meta_description(self):
        meta = self.soup.find("meta", attrs={"name": "description"})
        desc = meta.get("content", "").lower() if meta else ""
        has_keyword = self.keyword in desc
        length_ok = 120 <= len(desc) <= 160
        score = (3 if has_keyword else 0) + (2 if length_ok else 0)
        return {
            "name": "Meta Description",
            "score": score, "max_score": 5,
            "details": f"Keyword present: {has_keyword} | "
                       f"Length: {len(desc)} chars"
        }

    def _check_h1(self):
        h1s = self.soup.find_all("h1")
        h1_text = h1s[0].get_text(strip=True).lower() if h1s else ""
        has_keyword = self.keyword in h1_text
        single_h1 = len(h1s) == 1
        score = (5 if has_keyword else 0) + (2 if single_h1 else 0)
        return {
            "name": "H1 Tag",
            "score": score, "max_score": 7,
            "details": f"H1: '{h1_text}' | Keyword: {has_keyword} | "
                       f"Single H1: {single_h1}"
        }

    def _check_subheadings(self):
        subheadings = self.soup.find_all(["h2", "h3"])
        keyword_in_sub = sum(
            1 for h in subheadings
            if self.keyword in h.get_text(strip=True).lower()
            or any(p in h.get_text(strip=True).lower()
                   for p in self.keyword_parts)
        )
        score = min(keyword_in_sub * 2, 6)
        return {
            "name": "Subheadings",
            "score": score, "max_score": 6,
            "details": f"{len(subheadings)} subheadings found, "
                       f"{keyword_in_sub} contain keyword/variants"
        }

    def _check_keyword_density(self):
        count = self.body_text.count(self.keyword)
        density = (count / self.word_count * 100) if self.word_count else 0
        optimal = 0.5 <= density <= 2.5
        score = 5 if optimal else (2 if density > 0 else 0)
        return {
            "name": "Keyword Density",
            "score": score, "max_score": 5,
            "details": f"Density: {density:.2f}% "
                       f"({count} occurrences in {self.word_count} words) | "
                       f"Optimal range: {optimal}"
        }

    def _check_first_paragraph(self):
        paragraphs = self.soup.find_all("p")
        first_p = paragraphs[0].get_text(strip=True).lower() if paragraphs else ""
        has_keyword = self.keyword in first_p
        return {
            "name": "First Paragraph",
            "score": 4 if has_keyword else 0, "max_score": 4,
            "details": f"Keyword in first paragraph: {has_keyword}"
        }

    def _check_url_keyword(self):
        url_lower = self.url.lower()
        slug_parts = any(p in url_lower for p in self.keyword_parts)
        return {
            "name": "URL Keyword",
            "score": 3 if slug_parts else 0, "max_score": 3,
            "details": f"Keyword parts in URL: {slug_parts}"
        }

    def _check_image_alt(self):
        images = self.soup.find_all("img")
        total = len(images)
        with_alt = sum(1 for img in images if img.get("alt", "").strip())
        keyword_alt = sum(
            1 for img in images
            if self.keyword in img.get("alt", "").lower()
        )
        score = min(2 + keyword_alt, 4) if with_alt == total and total > 0 else 1
        return {
            "name": "Image Alt Text",
            "score": score, "max_score": 4,
            "details": f"{with_alt}/{total} images have alt text, "
                       f"{keyword_alt} mention keyword"
        }

    def _check_content_length(self):
        if self.word_count >= 2000:
            score = 5
        elif self.word_count >= 1200:
            score = 4
        elif self.word_count >= 800:
            score = 3
        elif self.word_count >= 300:
            score = 1
        else:
            score = 0
        return {
            "name": "Content Length",
            "score": score, "max_score": 5,
            "details": f"{self.word_count} words"
        }

    def _check_internal_links(self):
        from urllib.parse import urlparse
        domain = urlparse(self.url).netloc
        links = self.soup.find_all("a", href=True)
        internal = [l for l in links
                    if urlparse(l["href"]).netloc in ("", domain)]
        score = min(len(internal), 5)
        return {
            "name": "Internal Links",
            "score": score, "max_score": 5,
            "details": f"{len(internal)} internal links found"
        }

    def _check_readability(self):
        """Simplified Flesch-Kincaid approximation."""
        sentences = re.split(r'[.!?]+', self.body_text)
        sentence_count = max(len([s for s in sentences if s.strip()]), 1)
        avg_sentence_len = self.word_count / sentence_count
        score = 5 if avg_sentence_len <= 20 else (3 if avg_sentence_len <= 25 else 1)
        return {
            "name": "Readability",
            "score": score, "max_score": 5,
            "details": f"Avg sentence length: {avg_sentence_len:.1f} words"
        }
```

---

## Automated Internal Linking

Internal linking is one of the highest-leverage SEO activities for SaaS sites. Automate it by maintaining a keyword-to-URL map and injecting links during content publishing.

### Python: Internal Link Injector

```python
"""
internal_linker.py
Automatically suggests and inserts internal links in content
based on a keyword-URL mapping.
"""

import re
from typing import Dict, List, Tuple

class InternalLinker:
    def __init__(self, link_map: Dict[str, str], max_links_per_page: int = 10):
        """
        link_map: { "keyword phrase": "/target-url", ... }
        Sorted by keyword length (longest first) to match
        the most specific phrases first.
        """
        self.link_map = dict(sorted(
            link_map.items(), key=lambda x: len(x[0]), reverse=True))
        self.max_links = max_links_per_page

    def add_links(self, html_content: str, current_url: str) -> str:
        """Insert internal links into HTML content."""
        from bs4 import BeautifulSoup

        soup = BeautifulSoup(html_content, "html.parser")
        existing_hrefs = {
            a.get("href") for a in soup.find_all("a", href=True)
        }

        links_added = 0
        linked_urls = set()

        # Only process text inside <p>, <li>, <td> tags (body content)
        content_tags = soup.find_all(["p", "li", "td"])

        for keyword, target_url in self.link_map.items():
            if links_added >= self.max_links:
                break
            if target_url == current_url:
                continue  # Never self-link
            if target_url in existing_hrefs or target_url in linked_urls:
                continue  # Already linked

            pattern = re.compile(
                r'\b(' + re.escape(keyword) + r')\b', re.IGNORECASE)

            for tag in content_tags:
                if links_added >= self.max_links:
                    break
                # Skip if tag already contains a link
                if tag.find("a"):
                    continue

                text = tag.get_text()
                if pattern.search(text):
                    # Replace first occurrence only
                    new_html = pattern.sub(
                        f'<a href="{target_url}">\\1</a>',
                        str(tag), count=1)
                    tag.replace_with(
                        BeautifulSoup(new_html, "html.parser"))
                    links_added += 1
                    linked_urls.add(target_url)
                    break  # One link per keyword

        return str(soup)


# Example: Build link map from a CMS or spreadsheet
LINK_MAP = {
    "project management software": "/features/project-management",
    "team collaboration": "/features/collaboration",
    "time tracking": "/features/time-tracking",
    "agile methodology": "/blog/agile-guide",
    "kanban board": "/features/kanban",
    "sprint planning": "/blog/sprint-planning-guide",
    "resource allocation": "/features/resource-management",
    "API documentation": "/docs/api-reference",
}

linker = InternalLinker(LINK_MAP, max_links_per_page=8)

# Hook into CMS publish pipeline
def on_content_publish(page_html, page_url):
    return linker.add_links(page_html, page_url)
```

### CMS Integration Pattern (Headless CMS Webhook)

```python
"""
Webhook handler that auto-adds internal links when
content is published in a headless CMS (e.g., Contentful, Sanity).
"""

from flask import Flask, request, jsonify

app = Flask(__name__)

@app.route("/webhook/content-published", methods=["POST"])
def handle_publish():
    payload = request.json
    content_html = payload["fields"]["body"]
    page_slug = payload["fields"]["slug"]

    # Add internal links
    updated_html = linker.add_links(content_html, f"/{page_slug}")

    # Push updated content back to CMS via API
    update_cms_content(payload["sys"]["id"], updated_html)

    return jsonify({"status": "links_added", "slug": page_slug})
```

---

## Programmatic Content Generation

SaaS companies can generate hundreds of SEO pages programmatically -- comparisons, integrations, templates, use-case pages, and location-based landing pages.

### Python: Template-Based Page Generator

```python
"""
programmatic_pages.py
Generates SEO pages at scale from data + templates.
Use cases: comparison pages, integration pages, template galleries.
"""

import json
from jinja2 import Template

COMPARISON_TEMPLATE = Template("""---
title: "{{ our_product }} vs {{ competitor }} ({{ year }} Comparison)"
description: "Compare {{ our_product }} and {{ competitor }} side by side. See features, pricing, and which {{ category }} tool is right for your team."
slug: "compare/{{ competitor_slug }}"
schema_type: "FAQPage"
---

# {{ our_product }} vs {{ competitor }}: {{ year }} Comparison

Looking for the right **{{ category }}** solution? Here is how
{{ our_product }} compares to {{ competitor }} across key dimensions
that matter for {{ target_audience }}.

## Feature Comparison

| Feature | {{ our_product }} | {{ competitor }} |
|---------|{{ '-' * (len_our + 2) }}|{{ '-' * (len_comp + 2) }}|
{% for feature in features -%}
| {{ feature.name }} | {{ feature.us }} | {{ feature.them }} |
{% endfor %}

## Pricing

{{ our_product }} starts at **{{ our_pricing }}** while {{ competitor }}
starts at **{{ their_pricing }}**.

## Why Teams Choose {{ our_product }} Over {{ competitor }}

{% for reason in switch_reasons -%}
- **{{ reason.title }}**: {{ reason.description }}
{% endfor %}

## Frequently Asked Questions

{% for faq in faqs -%}
### {{ faq.question }}

{{ faq.answer }}

{% endfor %}
""")

def generate_comparison_pages(data_file, output_dir):
    """Generate comparison pages from a JSON data file."""
    with open(data_file) as f:
        competitors = json.load(f)

    for comp in competitors:
        content = COMPARISON_TEMPLATE.render(
            our_product=comp["our_product"],
            competitor=comp["competitor"],
            competitor_slug=comp["slug"],
            year=comp.get("year", "2026"),
            category=comp["category"],
            target_audience=comp.get("audience", "teams"),
            features=comp["features"],
            our_pricing=comp["our_pricing"],
            their_pricing=comp["their_pricing"],
            switch_reasons=comp["switch_reasons"],
            faqs=comp["faqs"],
            len_our=len(comp["our_product"]),
            len_comp=len(comp["competitor"]),
        )

        output_path = f"{output_dir}/{comp['slug']}.md"
        with open(output_path, "w") as f:
            f.write(content)
        print(f"Generated: {output_path}")


# Sample data structure (competitors.json)
SAMPLE_DATA = [{
    "our_product": "ProjectFlow",
    "competitor": "Monday.com",
    "slug": "monday-com",
    "category": "project management",
    "audience": "growing teams",
    "year": "2026",
    "our_pricing": "$8/user/month",
    "their_pricing": "$12/user/month",
    "features": [
        {"name": "Kanban Boards", "us": "Included", "them": "Included"},
        {"name": "Time Tracking", "us": "Built-in", "them": "Add-on"},
        {"name": "API Access", "us": "All plans", "them": "Pro+ only"},
    ],
    "switch_reasons": [
        {"title": "Built-in Time Tracking",
         "description": "No need for third-party integrations."},
    ],
    "faqs": [
        {"question": "Can I migrate from Monday.com?",
         "answer": "Yes, we offer a free migration tool."},
    ]
}]
```

---

## Automated Rank Tracking Alerts

Build a system that monitors keyword positions daily and alerts you when rankings change significantly.

### Python: Rank Change Alert System

```python
"""
rank_tracker_alerts.py
Monitors ranking changes using GSC data and sends alerts
when significant movements are detected.
"""

import json
import os
from datetime import datetime

class RankTracker:
    def __init__(self, history_file="rank_history.json"):
        self.history_file = history_file
        self.history = self._load_history()

    def _load_history(self):
        if os.path.exists(self.history_file):
            with open(self.history_file) as f:
                return json.load(f)
        return {}

    def _save_history(self):
        with open(self.history_file, "w") as f:
            json.dump(self.history, f, indent=2)

    def update_and_detect(self, current_data: list) -> dict:
        """
        current_data: list of {"query": str, "position": float,
                                "page": str, "clicks": int}
        Returns alert-worthy changes.
        """
        alerts = {
            "big_gains": [],      # Moved up 5+ positions
            "big_losses": [],     # Dropped 5+ positions
            "entered_top3": [],   # Now ranking 1-3
            "left_top10": [],     # Was top 10, now > 10
            "new_rankings": [],   # Not previously tracked
        }

        today = datetime.now().strftime("%Y-%m-%d")

        for item in current_data:
            query = item["query"]
            current_pos = item["position"]
            page = item["page"]

            if query in self.history:
                prev = self.history[query]
                prev_pos = prev["position"]
                change = prev_pos - current_pos  # positive = improvement

                if change >= 5:
                    alerts["big_gains"].append({
                        "query": query, "page": page,
                        "from": prev_pos, "to": current_pos,
                        "change": round(change, 1)
                    })
                elif change <= -5:
                    alerts["big_losses"].append({
                        "query": query, "page": page,
                        "from": prev_pos, "to": current_pos,
                        "change": round(change, 1)
                    })

                if current_pos <= 3 and prev_pos > 3:
                    alerts["entered_top3"].append({
                        "query": query, "page": page,
                        "from": prev_pos, "to": current_pos
                    })

                if current_pos > 10 and prev_pos <= 10:
                    alerts["left_top10"].append({
                        "query": query, "page": page,
                        "from": prev_pos, "to": current_pos
                    })
            else:
                alerts["new_rankings"].append({
                    "query": query, "page": page,
                    "position": current_pos
                })

            # Update history
            self.history[query] = {
                "position": current_pos,
                "page": page,
                "last_updated": today
            }

        self._save_history()

        # Filter to only non-empty alert categories
        return {k: v for k, v in alerts.items() if v}

    def format_slack_message(self, alerts: dict) -> str:
        """Format alerts as a Slack message."""
        if not alerts:
            return ":white_check_mark: No significant ranking changes today."

        lines = [":bar_chart: *Daily Rank Tracking Alert*\n"]

        if "big_gains" in alerts:
            lines.append(":rocket: *Big Gains (5+ positions)*")
            for a in alerts["big_gains"][:10]:
                lines.append(
                    f"  `{a['query']}` moved from "
                    f"#{a['from']:.0f} to #{a['to']:.0f} "
                    f"(+{a['change']:.0f})")

        if "big_losses" in alerts:
            lines.append("\n:rotating_light: *Big Losses (5+ positions)*")
            for a in alerts["big_losses"][:10]:
                lines.append(
                    f"  `{a['query']}` dropped from "
                    f"#{a['from']:.0f} to #{a['to']:.0f} "
                    f"({a['change']:.0f})")

        if "entered_top3" in alerts:
            lines.append("\n:trophy: *Entered Top 3*")
            for a in alerts["entered_top3"]:
                lines.append(
                    f"  `{a['query']}` now at #{a['to']:.0f}")

        if "left_top10" in alerts:
            lines.append("\n:warning: *Left Top 10*")
            for a in alerts["left_top10"]:
                lines.append(
                    f"  `{a['query']}` dropped to #{a['to']:.0f}")

        return "\n".join(lines)
```

---

## Broken Link Monitoring Automation

Broken links damage both user experience and SEO equity. Run automated checks on every deployment and on a nightly schedule.

### Python: Broken Link Checker with CI Integration

```python
"""
broken_link_checker.py
Fast concurrent broken link checker for CI/CD pipelines.
"""

import asyncio
import aiohttp
from bs4 import BeautifulSoup
from urllib.parse import urljoin, urlparse
from collections import defaultdict

class BrokenLinkChecker:
    def __init__(self, base_url, concurrency=20, timeout=10):
        self.base_url = base_url
        self.domain = urlparse(base_url).netloc
        self.concurrency = concurrency
        self.timeout = aiohttp.ClientTimeout(total=timeout)
        self.checked = {}
        self.broken = []
        self.link_sources = defaultdict(list)  # url -> [pages that link to it]

    async def check_url(self, session, url, source_page):
        """Check a single URL and record if broken."""
        if url in self.checked:
            if self.checked[url] >= 400:
                self.link_sources[url].append(source_page)
            return

        try:
            async with session.head(
                url, allow_redirects=True, timeout=self.timeout
            ) as resp:
                self.checked[url] = resp.status
                if resp.status >= 400:
                    self.broken.append({
                        "url": url,
                        "status": resp.status,
                        "found_on": source_page
                    })
                    self.link_sources[url].append(source_page)
        except Exception as e:
            self.checked[url] = 0
            self.broken.append({
                "url": url,
                "status": "error",
                "error": str(e),
                "found_on": source_page
            })

    async def crawl_page(self, session, url):
        """Crawl a page and extract all links to check."""
        try:
            async with session.get(url, timeout=self.timeout) as resp:
                if resp.status != 200:
                    return []
                html = await resp.text()
        except Exception:
            return []

        soup = BeautifulSoup(html, "html.parser")
        links = []
        for a in soup.find_all("a", href=True):
            href = urljoin(url, a["href"])
            if href.startswith(("http://", "https://")):
                links.append(href)
        return links

    async def run(self, pages_to_check=None):
        """Run the broken link checker."""
        connector = aiohttp.TCPConnector(limit=self.concurrency)
        async with aiohttp.ClientSession(connector=connector) as session:
            if pages_to_check is None:
                pages_to_check = [self.base_url]

            sem = asyncio.Semaphore(self.concurrency)

            for page_url in pages_to_check:
                links = await self.crawl_page(session, page_url)

                async def check_with_sem(url, source):
                    async with sem:
                        await self.check_url(session, url, source)

                tasks = [
                    check_with_sem(link, page_url)
                    for link in links
                ]
                await asyncio.gather(*tasks)

        return self.broken

    def get_report(self):
        """Generate a report of all broken links."""
        internal = [b for b in self.broken
                    if urlparse(b["url"]).netloc == self.domain]
        external = [b for b in self.broken
                    if urlparse(b["url"]).netloc != self.domain]
        return {
            "total_checked": len(self.checked),
            "total_broken": len(self.broken),
            "internal_broken": internal,
            "external_broken": external,
        }


# Usage in CI/CD
async def main():
    checker = BrokenLinkChecker("https://your-saas.com")
    sitemap_urls = fetch_sitemap_urls("https://your-saas.com/sitemap.xml")
    await checker.run(sitemap_urls)
    report = checker.get_report()

    if report["internal_broken"]:
        print(f"FAIL: {len(report['internal_broken'])} broken internal links")
        for link in report["internal_broken"]:
            print(f"  {link['status']} - {link['url']} (on {link['found_on']})")
        exit(1)  # Fail the CI build
    else:
        print("PASS: No broken internal links found")

if __name__ == "__main__":
    asyncio.run(main())
```

---

## Schema Markup Automation

Automate the generation and validation of structured data across your SaaS site.

### Python: Schema Generator for SaaS Pages

```python
"""
schema_generator.py
Auto-generates JSON-LD schema markup based on page type.
"""

import json
from datetime import datetime

class SchemaGenerator:
    def __init__(self, org_name, org_url, org_logo):
        self.org = {
            "@type": "Organization",
            "name": org_name,
            "url": org_url,
            "logo": org_logo
        }

    def software_application(self, name, description, category,
                              price, currency="USD", rating=None):
        schema = {
            "@context": "https://schema.org",
            "@type": "SoftwareApplication",
            "name": name,
            "description": description,
            "applicationCategory": category,
            "operatingSystem": "Web",
            "offers": {
                "@type": "Offer",
                "price": price,
                "priceCurrency": currency
            },
            "publisher": self.org
        }
        if rating:
            schema["aggregateRating"] = {
                "@type": "AggregateRating",
                "ratingValue": rating["value"],
                "reviewCount": rating["count"]
            }
        return self._wrap(schema)

    def faq_page(self, faqs: list):
        schema = {
            "@context": "https://schema.org",
            "@type": "FAQPage",
            "mainEntity": [{
                "@type": "Question",
                "name": faq["question"],
                "acceptedAnswer": {
                    "@type": "Answer",
                    "text": faq["answer"]
                }
            } for faq in faqs]
        }
        return self._wrap(schema)

    def how_to(self, name, description, steps: list,
               total_time=None, image=None):
        schema = {
            "@context": "https://schema.org",
            "@type": "HowTo",
            "name": name,
            "description": description,
            "step": [{
                "@type": "HowToStep",
                "position": i + 1,
                "name": step["name"],
                "text": step["text"],
                **({"image": step["image"]} if "image" in step else {})
            } for i, step in enumerate(steps)]
        }
        if total_time:
            schema["totalTime"] = total_time
        if image:
            schema["image"] = image
        return self._wrap(schema)

    def article(self, title, description, author, date_published,
                date_modified=None, image=None):
        schema = {
            "@context": "https://schema.org",
            "@type": "Article",
            "headline": title,
            "description": description,
            "author": {"@type": "Person", "name": author},
            "publisher": self.org,
            "datePublished": date_published,
            "dateModified": date_modified or date_published,
        }
        if image:
            schema["image"] = image
        return self._wrap(schema)

    def breadcrumb(self, items: list):
        """items: [{"name": "Home", "url": "/"}, ...]"""
        schema = {
            "@context": "https://schema.org",
            "@type": "BreadcrumbList",
            "itemListElement": [{
                "@type": "ListItem",
                "position": i + 1,
                "name": item["name"],
                "item": item["url"]
            } for i, item in enumerate(items)]
        }
        return self._wrap(schema)

    def _wrap(self, schema):
        return (f'<script type="application/ld+json">\n'
                f'{json.dumps(schema, indent=2)}\n'
                f'</script>')


# Auto-inject into pages during build
gen = SchemaGenerator(
    "ProjectFlow", "https://projectflow.io",
    "https://projectflow.io/logo.png")

# For a pricing page
pricing_schema = gen.software_application(
    name="ProjectFlow",
    description="Project management for modern teams",
    category="BusinessApplication",
    price="8.00",
    rating={"value": 4.7, "count": 1250}
)

# For a blog post
article_schema = gen.article(
    title="The Complete Guide to Sprint Planning",
    description="Learn how to run effective sprint planning sessions.",
    author="Sarah Chen",
    date_published="2026-01-15",
    image="https://projectflow.io/blog/sprint-planning/hero.jpg"
)
```

---

## Redirect Management Automation

Manage redirects programmatically to prevent redirect chains, loops, and orphaned redirects.

### Python: Redirect Manager and Validator

```python
"""
redirect_manager.py
Manages redirects, detects chains/loops, and validates health.
"""

import requests
from urllib.parse import urlparse

class RedirectManager:
    def __init__(self, redirects: dict):
        """redirects: {"/old-path": "/new-path", ...}"""
        self.redirects = redirects

    def detect_chains(self) -> list:
        """Find redirect chains (A -> B -> C)."""
        chains = []
        for source, target in self.redirects.items():
            chain = [source]
            current = target
            while current in self.redirects:
                if current in chain:
                    chain.append(current)
                    chains.append({
                        "type": "loop", "path": chain})
                    break
                chain.append(current)
                current = self.redirects[current]
            else:
                if len(chain) > 1:
                    chain.append(current)
                    chains.append({
                        "type": "chain", "path": chain,
                        "fix": {source: current}  # Skip intermediaries
                    })
        return chains

    def flatten_chains(self) -> dict:
        """Resolve all chains to point directly to final destination."""
        flattened = {}
        for source in self.redirects:
            visited = set()
            current = source
            while current in self.redirects:
                if current in visited:
                    break  # Loop detected; skip
                visited.add(current)
                current = self.redirects[current]
            flattened[source] = current
        return flattened

    def validate_destinations(self, base_url) -> list:
        """Check that all redirect destinations return 200."""
        broken = []
        destinations = set(self.redirects.values())
        for dest in destinations:
            full_url = f"{base_url}{dest}" if dest.startswith("/") else dest
            try:
                resp = requests.head(full_url, allow_redirects=False, timeout=10)
                if resp.status_code >= 400:
                    broken.append({
                        "destination": dest,
                        "status": resp.status_code,
                        "sources": [s for s, d in self.redirects.items()
                                    if d == dest]
                    })
            except requests.RequestException as e:
                broken.append({"destination": dest, "error": str(e)})
        return broken

    def generate_nginx_config(self) -> str:
        """Export as nginx redirect rules."""
        lines = ["# Auto-generated redirect rules", ""]
        for source, target in sorted(self.redirects.items()):
            lines.append(
                f"rewrite ^{source}$ {target} permanent;")
        return "\n".join(lines)

    def generate_next_config(self) -> str:
        """Export as Next.js redirects config."""
        redirects = []
        for source, target in self.redirects.items():
            redirects.append(
                f"    {{ source: '{source}', "
                f"destination: '{target}', permanent: true }},")
        return ("async redirects() {\n"
                "  return [\n" +
                "\n".join(redirects) +
                "\n  ];\n}")

    def generate_vercel_config(self) -> str:
        """Export as vercel.json redirects."""
        import json
        rules = [{"source": s, "destination": d, "permanent": True}
                 for s, d in self.redirects.items()]
        return json.dumps({"redirects": rules}, indent=2)


# Usage
redirects = {
    "/old-pricing": "/pricing",
    "/blog/old-post": "/blog/new-post",
    "/features/legacy": "/features/updated",
    "/pricing": "/plans",  # Creates a chain with line 1
}

manager = RedirectManager(redirects)
chains = manager.detect_chains()
print(f"Chains/loops detected: {len(chains)}")
for c in chains:
    print(f"  {c['type']}: {' -> '.join(c['path'])}")

# Fix chains
clean = manager.flatten_chains()
print(f"\nFlattened redirects: {clean}")
```

---

## SEO Testing Automation

Run controlled SEO experiments (title tag tests, meta description tests, content changes) and measure impact statistically.

### Python: SEO Split Test Framework

```python
"""
seo_split_test.py
Framework for running and analyzing SEO A/B tests
using GSC data as the measurement source.
"""

import random
import hashlib
from datetime import datetime, timedelta
from scipy import stats
import numpy as np

class SEOSplitTest:
    def __init__(self, test_name, test_pages, control_pages):
        """
        test_pages: URLs that received the SEO change
        control_pages: similar URLs that did NOT change
        """
        self.test_name = test_name
        self.test_pages = set(test_pages)
        self.control_pages = set(control_pages)
        self.start_date = None
        self.results = []

    def start(self):
        self.start_date = datetime.now()
        print(f"Test '{self.test_name}' started on {self.start_date}")
        print(f"  Test group: {len(self.test_pages)} pages")
        print(f"  Control group: {len(self.control_pages)} pages")

    def analyze(self, gsc_data_before: list, gsc_data_after: list):
        """
        Compare before/after GSC metrics for test vs control groups.
        Each data item: {"page": str, "clicks": int,
                         "impressions": int, "ctr": float, "position": float}
        """
        def group_metrics(data, pages):
            filtered = [d for d in data if d["page"] in pages]
            if not filtered:
                return {"clicks": 0, "impressions": 0,
                        "ctr": 0, "position": 0}
            return {
                "clicks": sum(d["clicks"] for d in filtered),
                "impressions": sum(d["impressions"] for d in filtered),
                "ctr": np.mean([d["ctr"] for d in filtered]),
                "position": np.mean([d["position"] for d in filtered]),
            }

        test_before = group_metrics(gsc_data_before, self.test_pages)
        test_after = group_metrics(gsc_data_after, self.test_pages)
        ctrl_before = group_metrics(gsc_data_before, self.control_pages)
        ctrl_after = group_metrics(gsc_data_after, self.control_pages)

        # Calculate relative change (difference-in-differences)
        results = {}
        for metric in ["clicks", "impressions", "ctr", "position"]:
            test_change = (
                (test_after[metric] - test_before[metric])
                / max(test_before[metric], 1) * 100)
            ctrl_change = (
                (ctrl_after[metric] - ctrl_before[metric])
                / max(ctrl_before[metric], 1) * 100)

            results[metric] = {
                "test_before": test_before[metric],
                "test_after": test_after[metric],
                "test_change_pct": round(test_change, 2),
                "control_before": ctrl_before[metric],
                "control_after": ctrl_after[metric],
                "control_change_pct": round(ctrl_change, 2),
                "net_impact_pct": round(test_change - ctrl_change, 2),
            }

        return results

    def statistical_significance(self, test_values, control_values):
        """Run a t-test to check if the difference is significant."""
        t_stat, p_value = stats.ttest_ind(test_values, control_values)
        return {
            "t_statistic": round(t_stat, 4),
            "p_value": round(p_value, 4),
            "significant": p_value < 0.05,
            "confidence": round((1 - p_value) * 100, 1)
        }


# Example: Title tag test
title_test = SEOSplitTest(
    test_name="Adding year to title tags",
    test_pages=[
        "/blog/project-management-tips",
        "/blog/agile-best-practices",
        "/blog/remote-team-management",
    ],
    control_pages=[
        "/blog/kanban-guide",
        "/blog/scrum-framework",
        "/blog/team-productivity",
    ]
)
```

---

## AI-Powered SEO Workflows

Use LLMs to automate content briefs, meta tag generation, content gap analysis, and topical clustering.

### Python: AI-Powered Meta Tag Generator

```python
"""
ai_seo_workflows.py
Use OpenAI/Anthropic APIs to automate SEO content tasks.
"""

import anthropic  # or openai

client = anthropic.Anthropic()

def generate_meta_tags(page_content, target_keyword):
    """Auto-generate optimized title and meta description."""
    prompt = f"""Analyze this page content and generate an SEO-optimized
title tag and meta description.

Target keyword: {target_keyword}

Requirements:
- Title: 50-60 characters, keyword near the front, compelling
- Meta description: 150-160 characters, includes keyword, has a CTA
- Return JSON format only

Page content (first 2000 chars):
{page_content[:2000]}"""

    response = client.messages.create(
        model="claude-sonnet-4-20250514",
        max_tokens=300,
        messages=[{"role": "user", "content": prompt}]
    )
    return response.content[0].text


def generate_content_brief(keyword, serp_data, word_count_target=2000):
    """Generate a detailed content brief from SERP analysis."""
    prompt = f"""Create a detailed SEO content brief for the
keyword: "{keyword}"

Based on this SERP analysis:
{serp_data}

Include:
1. Recommended title (with keyword placement)
2. Target word count: {word_count_target}
3. H2/H3 outline (8-12 sections)
4. Key questions to answer (from People Also Ask)
5. Internal linking opportunities
6. Recommended schema markup type
7. Content angle that differentiates from existing results

Return as structured markdown."""

    response = client.messages.create(
        model="claude-sonnet-4-20250514",
        max_tokens=2000,
        messages=[{"role": "user", "content": prompt}]
    )
    return response.content[0].text


def bulk_generate_alt_text(image_urls_and_context):
    """Generate descriptive alt text for images at scale."""
    results = []
    for item in image_urls_and_context:
        prompt = f"""Generate concise, descriptive alt text for an image.
Context: This image appears on a page about "{item['page_topic']}"
near the heading "{item['nearby_heading']}".
Image filename: {item['filename']}

Requirements:
- Descriptive and specific (not "image of...")
- Under 125 characters
- Naturally include relevant keywords if appropriate
- Return only the alt text, nothing else."""

        response = client.messages.create(
            model="claude-sonnet-4-20250514",
            max_tokens=100,
            messages=[{"role": "user", "content": prompt}]
        )
        results.append({
            "image": item["filename"],
            "alt_text": response.content[0].text.strip()
        })
    return results


def cluster_keywords(keywords: list):
    """Group keywords into topical clusters for content planning."""
    prompt = f"""Group these keywords into topical clusters.
Each cluster should represent a single content hub topic.

Keywords:
{chr(10).join(f'- {kw}' for kw in keywords)}

Return a JSON object where keys are cluster names and values are
arrays of keywords belonging to that cluster. Also include a
"pillar_keyword" for each cluster (the broadest, highest-volume term).

Format:
{{
  "cluster_name": {{
    "pillar_keyword": "main keyword",
    "keywords": ["kw1", "kw2", ...]
  }}
}}"""

    response = client.messages.create(
        model="claude-sonnet-4-20250514",
        max_tokens=2000,
        messages=[{"role": "user", "content": prompt}]
    )
    return response.content[0].text
```

---

## Google Apps Script for SEO

Google Apps Script is ideal for automating SEO workflows that live in Google Sheets -- keyword tracking, content calendars, and reporting.

### GSC Data Importer

```javascript
/**
 * Pulls Google Search Console data into a Google Sheet.
 * Configure via Script Properties: GSC_SITE_URL
 * Trigger: Daily time-based trigger
 */

function importGSCData() {
  const siteUrl = PropertiesService.getScriptProperties()
    .getProperty("GSC_SITE_URL");
  const sheet = SpreadsheetApp.getActiveSpreadsheet()
    .getSheetByName("GSC Import") ||
    SpreadsheetApp.getActiveSpreadsheet()
      .insertSheet("GSC Import");

  const endDate = new Date();
  endDate.setDate(endDate.getDate() - 3); // GSC data delay
  const startDate = new Date(endDate);
  startDate.setDate(startDate.getDate() - 7);

  const request = {
    startDate: Utilities.formatDate(startDate, "UTC", "yyyy-MM-dd"),
    endDate: Utilities.formatDate(endDate, "UTC", "yyyy-MM-dd"),
    dimensions: ["query", "page", "date"],
    rowLimit: 10000,
  };

  const response = SearchConsole.Searchanalytics
    .query(request, siteUrl);

  if (!response.rows) {
    Logger.log("No data returned from GSC");
    return;
  }

  // Clear and write headers
  sheet.clear();
  sheet.appendRow([
    "Date", "Query", "Page", "Clicks",
    "Impressions", "CTR", "Position"
  ]);

  // Write data
  const rows = response.rows.map(row => [
    row.keys[2],          // date
    row.keys[0],          // query
    row.keys[1],          // page
    row.clicks,
    row.impressions,
    (row.ctr * 100).toFixed(2) + "%",
    row.position.toFixed(1)
  ]);

  if (rows.length > 0) {
    sheet.getRange(2, 1, rows.length, 7).setValues(rows);
  }

  Logger.log(`Imported ${rows.length} rows from GSC`);
}


/**
 * Sitemap status checker -- verifies all sitemap URLs
 * return 200 status codes.
 */
function checkSitemapUrls() {
  const sheet = SpreadsheetApp.getActiveSpreadsheet()
    .getSheetByName("Sitemap Check");
  const sitemapUrl = sheet.getRange("B1").getValue();

  // Fetch and parse sitemap XML
  const response = UrlFetchApp.fetch(sitemapUrl);
  const xml = XmlService.parse(response.getContentText());
  const root = xml.getRootElement();
  const ns = root.getNamespace();
  const urls = root.getChildren("url", ns);

  // Clear previous results
  sheet.getRange("A3:C").clearContent();
  sheet.getRange("A3").setValue("URL");
  sheet.getRange("B3").setValue("Status");
  sheet.getRange("C3").setValue("Checked");

  let row = 4;
  for (const urlElement of urls) {
    const loc = urlElement.getChildText("loc", ns);
    try {
      const checkResp = UrlFetchApp.fetch(loc, {
        muteHttpExceptions: true,
        followRedirects: false
      });
      const status = checkResp.getResponseCode();
      sheet.getRange(row, 1).setValue(loc);
      sheet.getRange(row, 2).setValue(status);
      sheet.getRange(row, 3).setValue(new Date());

      if (status !== 200) {
        sheet.getRange(row, 2).setBackground("#ffcccc");
      }
    } catch (e) {
      sheet.getRange(row, 1).setValue(loc);
      sheet.getRange(row, 2).setValue("ERROR: " + e.message);
    }
    row++;
    Utilities.sleep(200); // Rate limiting
  }
}


/**
 * Keyword cannibalization detector.
 * Finds queries ranking for multiple pages.
 */
function detectCannibalization() {
  const source = SpreadsheetApp.getActiveSpreadsheet()
    .getSheetByName("GSC Import");
  const output = SpreadsheetApp.getActiveSpreadsheet()
    .getSheetByName("Cannibalization") ||
    SpreadsheetApp.getActiveSpreadsheet()
      .insertSheet("Cannibalization");

  const data = source.getDataRange().getValues();
  const headers = data[0];
  const queryIdx = headers.indexOf("Query");
  const pageIdx = headers.indexOf("Page");
  const clicksIdx = headers.indexOf("Clicks");

  // Group pages by query
  const queryPages = {};
  for (let i = 1; i < data.length; i++) {
    const query = data[i][queryIdx];
    const page = data[i][pageIdx];
    const clicks = data[i][clicksIdx];

    if (!queryPages[query]) queryPages[query] = {};
    if (!queryPages[query][page]) queryPages[query][page] = 0;
    queryPages[query][page] += clicks;
  }

  // Find cannibalized queries (ranking for 2+ pages)
  output.clear();
  output.appendRow(["Query", "Page 1", "Page 1 Clicks",
                     "Page 2", "Page 2 Clicks", "Action Needed"]);
  let outRow = 2;

  for (const [query, pages] of Object.entries(queryPages)) {
    const pageList = Object.entries(pages)
      .sort((a, b) => b[1] - a[1]);

    if (pageList.length >= 2) {
      output.getRange(outRow, 1).setValue(query);
      output.getRange(outRow, 2).setValue(pageList[0][0]);
      output.getRange(outRow, 3).setValue(pageList[0][1]);
      output.getRange(outRow, 4).setValue(pageList[1][0]);
      output.getRange(outRow, 5).setValue(pageList[1][1]);
      output.getRange(outRow, 6).setValue(
        pageList[0][1] > pageList[1][1] * 3
          ? "Redirect or canonical"
          : "Review content overlap"
      );
      outRow++;
    }
  }

  Logger.log(`Found ${outRow - 2} cannibalized queries`);
}
```

---

## Python Scripts for SEO Automation

Additional Python automation recipes that every SaaS SEO team should have in their toolkit.

### Sitemap Generator and Validator

```python
"""
sitemap_tools.py
Generate and validate XML sitemaps programmatically.
"""

import xml.etree.ElementTree as ET
from datetime import datetime
import requests

def generate_sitemap(pages: list, output_path: str):
    """
    Generate an XML sitemap.
    pages: [{"url": str, "lastmod": str, "priority": float,
             "changefreq": str}, ...]
    """
    urlset = ET.Element("urlset")
    urlset.set("xmlns", "http://www.sitemaps.org/schemas/sitemap/0.9")

    for page in pages:
        url_elem = ET.SubElement(urlset, "url")
        ET.SubElement(url_elem, "loc").text = page["url"]
        if "lastmod" in page:
            ET.SubElement(url_elem, "lastmod").text = page["lastmod"]
        if "changefreq" in page:
            ET.SubElement(url_elem, "changefreq").text = page["changefreq"]
        if "priority" in page:
            ET.SubElement(url_elem, "priority").text = str(page["priority"])

    tree = ET.ElementTree(urlset)
    ET.indent(tree, space="  ")
    tree.write(output_path, xml_declaration=True,
               encoding="UTF-8")
    print(f"Sitemap generated: {output_path} ({len(pages)} URLs)")


def validate_sitemap(sitemap_url: str) -> dict:
    """Validate a sitemap: check URL count, status codes, format."""
    resp = requests.get(sitemap_url)
    root = ET.fromstring(resp.content)
    ns = {"sm": "http://www.sitemaps.org/schemas/sitemap/0.9"}

    urls = root.findall(".//sm:loc", ns)
    report = {
        "total_urls": len(urls),
        "status": "valid" if len(urls) <= 50000 else "too_large",
        "checked_urls": [],
        "errors": []
    }

    # Spot-check 10 random URLs
    import random
    sample = random.sample(urls, min(10, len(urls)))
    for url_elem in sample:
        url = url_elem.text
        try:
            check = requests.head(url, timeout=10, allow_redirects=True)
            report["checked_urls"].append({
                "url": url, "status": check.status_code
            })
            if check.status_code != 200:
                report["errors"].append({
                    "url": url, "status": check.status_code})
        except Exception as e:
            report["errors"].append({"url": url, "error": str(e)})

    return report
```

### Log File Analyzer for Crawl Budget

```python
"""
log_analyzer.py
Analyze server access logs to understand how search engine
bots crawl your SaaS site (crawl budget optimization).
"""

import re
from collections import Counter, defaultdict
from datetime import datetime

BOT_PATTERNS = {
    "Googlebot": r"Googlebot",
    "Googlebot-Mobile": r"Googlebot-Mobile",
    "Bingbot": r"bingbot",
    "Google-AdsBot": r"AdsBot-Google",
    "GPTBot": r"GPTBot",
    "ClaudeBot": r"ClaudeBot",
}

LOG_PATTERN = re.compile(
    r'(\S+) \S+ \S+ \[(.+?)\] "(\S+) (\S+) \S+" (\d+) (\d+) ".*?" "(.*?)"'
)

def analyze_crawl_logs(log_file: str) -> dict:
    """Analyze access logs for bot crawl patterns."""
    bot_hits = defaultdict(lambda: {
        "total_requests": 0,
        "urls_crawled": Counter(),
        "status_codes": Counter(),
        "hourly_distribution": Counter(),
        "response_sizes": [],
    })

    with open(log_file) as f:
        for line in f:
            match = LOG_PATTERN.match(line)
            if not match:
                continue

            ip, timestamp, method, url, status, size, ua = match.groups()

            for bot_name, pattern in BOT_PATTERNS.items():
                if re.search(pattern, ua):
                    data = bot_hits[bot_name]
                    data["total_requests"] += 1
                    data["urls_crawled"][url] += 1
                    data["status_codes"][status] += 1
                    data["response_sizes"].append(int(size))

                    # Parse hour from timestamp
                    try:
                        dt = datetime.strptime(
                            timestamp.split()[0],
                            "%d/%b/%Y:%H:%M:%S")
                        data["hourly_distribution"][dt.hour] += 1
                    except ValueError:
                        pass
                    break

    # Build report
    report = {}
    for bot, data in bot_hits.items():
        report[bot] = {
            "total_requests": data["total_requests"],
            "unique_urls": len(data["urls_crawled"]),
            "top_crawled_urls": data["urls_crawled"].most_common(20),
            "status_distribution": dict(data["status_codes"]),
            "avg_response_size": (
                sum(data["response_sizes"]) / len(data["response_sizes"])
                if data["response_sizes"] else 0
            ),
            "peak_hour": (
                data["hourly_distribution"].most_common(1)[0]
                if data["hourly_distribution"] else None
            ),
            "wasted_crawl_budget": sum(
                count for status, count in data["status_codes"].items()
                if status in ("301", "302", "404", "410", "500")
            ),
        }

    return report
```

---

## n8n / Zapier SEO Workflows

Orchestrate multi-tool SEO workflows without writing code using n8n (self-hosted) or Zapier.

### n8n Workflow: Content Publication SEO Pipeline

```json
{
  "name": "SEO Content Publication Pipeline",
  "nodes": [
    {
      "name": "Webhook Trigger",
      "type": "n8n-nodes-base.webhook",
      "parameters": {
        "path": "content-published",
        "httpMethod": "POST"
      },
      "notes": "Triggered when CMS publishes new content"
    },
    {
      "name": "Fetch Page HTML",
      "type": "n8n-nodes-base.httpRequest",
      "parameters": {
        "url": "={{ $json.body.url }}",
        "method": "GET"
      }
    },
    {
      "name": "Check SEO Elements",
      "type": "n8n-nodes-base.code",
      "parameters": {
        "jsCode": "const html = $input.first().json.data;\nconst issues = [];\nif (!html.includes('<title>')) issues.push('Missing title tag');\nif (!html.includes('meta name=\"description\"')) issues.push('Missing meta description');\nif (!html.includes('<h1')) issues.push('Missing H1');\nif (!html.includes('canonical')) issues.push('Missing canonical');\nreturn [{ json: { issues, url: $input.first().json.url, hasIssues: issues.length > 0 } }];"
      }
    },
    {
      "name": "If Issues Found",
      "type": "n8n-nodes-base.if",
      "parameters": {
        "conditions": {
          "boolean": [
            { "value1": "={{ $json.hasIssues }}", "value2": true }
          ]
        }
      }
    },
    {
      "name": "Alert Slack",
      "type": "n8n-nodes-base.slack",
      "parameters": {
        "channel": "#seo-alerts",
        "text": "SEO issues found on new page {{ $json.url }}:\n{{ $json.issues.join('\\n- ') }}"
      }
    },
    {
      "name": "Submit to Google Indexing API",
      "type": "n8n-nodes-base.httpRequest",
      "parameters": {
        "url": "https://indexing.googleapis.com/v3/urlNotifications:publish",
        "method": "POST",
        "body": {
          "url": "={{ $json.url }}",
          "type": "URL_UPDATED"
        },
        "authentication": "oAuth2",
        "notes": "Requests immediate indexing via Google Indexing API"
      }
    },
    {
      "name": "Log to Google Sheet",
      "type": "n8n-nodes-base.googleSheets",
      "parameters": {
        "operation": "append",
        "sheetId": "YOUR_SHEET_ID",
        "range": "Published Pages!A:E",
        "values": {
          "URL": "={{ $json.url }}",
          "Published": "={{ new Date().toISOString() }}",
          "Issues": "={{ $json.issues.join(', ') }}",
          "Indexing Requested": "Yes"
        }
      }
    }
  ]
}
```

### Zapier Workflow Recipes

**Recipe 1: Rank Drop Alert Pipeline**
```
Trigger: Schedule (Daily at 9 AM)
Step 1: Webhooks by Zapier -> GET rank tracking API endpoint
Step 2: Code by Zapier -> Compare today vs yesterday positions
Step 3: Filter -> Only continue if any keyword dropped 5+ positions
Step 4: Slack -> Post alert with dropped keywords and pages
Step 5: Google Sheets -> Log the ranking change event
Step 6: Trello/Linear -> Create a card for the SEO team to investigate
```

**Recipe 2: New Backlink Notification**
```
Trigger: Schedule (Every 6 hours)
Step 1: Webhooks -> GET Ahrefs/Moz API for new backlinks
Step 2: Filter -> Only high-authority domains (DR 40+)
Step 3: Slack -> Notify team of new high-quality backlink
Step 4: Google Sheets -> Add to backlink tracking sheet
Step 5: Email -> Send weekly digest of new backlinks
```

**Recipe 3: Content Decay Detection**
```
Trigger: Schedule (Weekly on Monday)
Step 1: Google Search Console API -> Pull last 28 days data
Step 2: Google Sheets -> Compare with previous 28-day data
Step 3: Code -> Identify pages with 20%+ traffic decline
Step 4: Filter -> Only pages that were previously top performers
Step 5: Notion/Linear -> Create content refresh tasks
Step 6: Slack -> Post summary of decaying content
```

**Recipe 4: Automated Competitor Monitoring**
```
Trigger: Schedule (Weekly)
Step 1: Webhooks -> GET competitor sitemap.xml
Step 2: Code -> Parse sitemap, compare with previous version
Step 3: Filter -> Identify new pages added by competitor
Step 4: Google Sheets -> Log new competitor pages
Step 5: Slack -> Alert team with new competitor content topics
Step 6: ChatGPT/Claude -> Generate content brief for gaps
```

---

## Building Your SaaS SEO Automation Stack

### Recommended Implementation Order

| Phase | Automation | Impact | Effort |
|-------|-----------|--------|--------|
| **1 - Foundation** | Broken link checker (CI/CD) | High | Low |
| **1 - Foundation** | Automated GSC reporting | High | Low |
| **1 - Foundation** | Rank tracking alerts | High | Low |
| **2 - Optimization** | Content optimization scoring | High | Medium |
| **2 - Optimization** | Internal link automation | High | Medium |
| **2 - Optimization** | Schema markup generation | Medium | Low |
| **3 - Scale** | Programmatic page generation | Very High | Medium |
| **3 - Scale** | AI-powered content briefs | High | Medium |
| **3 - Scale** | Redirect management | Medium | Low |
| **4 - Advanced** | SEO split testing | Very High | High |
| **4 - Advanced** | Crawl budget analysis | Medium | Medium |
| **4 - Advanced** | Full technical audit pipeline | High | High |

### Architecture Pattern for SaaS SEO Automation

```
+------------------+     +-------------------+     +----------------+
|   Data Sources   |     |   Processing      |     |   Actions      |
|                  |     |                   |     |                |
| - GSC API        |---->| - Python scripts  |---->| - CMS API      |
| - GA4 API        |     | - n8n workflows   |     | - Slack alerts |
| - Crawl data     |     | - AI models       |     | - GitHub PRs   |
| - Server logs    |     | - Google Sheets   |     | - Linear tasks |
| - Rank tracker   |     |                   |     | - Auto-deploys |
+------------------+     +-------------------+     +----------------+
         |                        |                        |
         +------------------------+------------------------+
                                  |
                    +----------------------------+
                    |   Scheduling & Triggers    |
                    |                            |
                    | - GitHub Actions (cron)    |
                    | - n8n scheduled triggers   |
                    | - CMS webhooks             |
                    | - Google Apps Script timers |
                    +----------------------------+
```

### Key Principles for SEO Automation

1. **Start with monitoring before action.** Automate detection (broken links, rank drops, missing tags) before automating fixes. You need visibility into what is broken before you can fix it automatically.

2. **Always have a human review loop for content.** Automate content generation and optimization suggestions, but have a human approve before publishing. AI-generated content that is published without review creates quality risk.

3. **Version control your SEO configurations.** Store redirect maps, internal link maps, schema templates, and keyword targets in Git. This gives you history, rollback capability, and code review for SEO changes.

4. **Test automations on staging first.** An automation bug that removes all your canonical tags or creates redirect loops can cause significant damage. Always test in a non-production environment.

5. **Log everything.** Every automated action should be logged with timestamps, inputs, and outputs. When something goes wrong (and it will), you need to know exactly what changed and when.

6. **Set failure alerts.** If your automated audit stops running, you want to know immediately. Use dead man's switch patterns -- alert if the automation has not run in X hours.

7. **Measure the impact.** Track time saved and SEO improvements driven by each automation. This justifies investment and helps prioritize which automations to build next.

---

## Tool Reference Quick List

| Category | Tool | Use Case |
|----------|------|----------|
| Crawling | Screaming Frog CLI / Sitebulb | Full site technical audits |
| API Data | Google Search Console API | Rankings, clicks, impressions |
| API Data | Google Analytics Data API | Traffic and conversion data |
| Scripting | Python + BeautifulSoup | Custom crawlers and analyzers |
| Scripting | Google Apps Script | Sheet-based automation |
| Orchestration | n8n (self-hosted) | Multi-step workflows, free |
| Orchestration | Zapier | No-code multi-tool automation |
| AI | Anthropic Claude API | Content briefs, meta tags, clustering |
| AI | OpenAI API | Content generation and analysis |
| CI/CD | GitHub Actions | Scheduled audits, deploy checks |
| Alerting | Slack Webhooks | Real-time SEO alerts |
| Storage | Google Sheets | Reporting dashboards, data logs |
| CMS | Contentful/Sanity APIs | Programmatic content updates |
| Monitoring | Sentry / Datadog | Automation health monitoring |

---

*This guide provides production-ready code and workflows. Adapt the examples to your specific SaaS stack, CMS, and team structure. Start with Phase 1 automations and build incrementally.*
