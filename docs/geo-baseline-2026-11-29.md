# GEO baseline — 29 November 2026

Tool: [`geo-optimizer-skill`](https://github.com/Auriti-Labs/geo-optimizer-skill) v4.31.0, rubric v5.
Command: `uvx --from geo-optimizer-skill geo audit --url <url>`

The score measures technical readiness, not whether an AI engine cites the page.

## Scores (pre-change baseline)

These are the scores before the 29 November implementation pass. Re-run after deploy and update this table.

| Page | Score | Band |
|---|---:|---|
| Whitepaper | 86 | Excellent |
| Guide: picking cell | 83 | Good |
| Technology | 79 | Good |
| Home | 80 | Good |
| H2R — All essays | 74 | Good |

Their self-selected benchmark median is 65. The site is above the median; the remaining gap is mostly entity and author signal, not crawler access.

## Category breakdown

### Home

| Category | Score |
|---|---:|
| Robots.txt | 14/14 |
| Schema | 14/14 |
| Meta tags | 11/11 |
| Content | 12/14 |
| llms.txt | 5/6 |
| Google AI | 18/20 |
| Brand & entity | 4/12 |
| Signals | 3/6 |
| AI discovery | 0/3 |
| Penalty | -1 |

### Whitepaper

| Category | Score |
|---|---:|
| Robots.txt | 14/14 |
| Schema | 14/14 |
| Meta tags | 11/11 |
| Content | 12/14 |
| llms.txt | 5/6 |
| Google AI | 19/20 |
| Brand & entity | 6/12 |
| Signals | 5/6 |
| AI discovery | 0/3 |

## What this baseline covers

The 29 November pass implements:

- RSS feed at `/rss.xml` and a `<link rel="alternate">` in the page head.
- Whitepaper title, H1, byline and date made consistent; `VideoObject` and a transcript added.
- Header logo alt text restored.
- `/about/` page with `AboutPage` schema.
- `Person` / `ProfilePage` schema on perspective pages and leadership.
- AI discovery files: `/.well-known/ai.txt`, `/ai/summary.json`, `/ai/faq.json`, `/ai/service.json`.
- Guides index and three topic pillars.
- Gated PDF kept out of crawler indexes for every robots group.
- Weekly CI audit workflow.

## Production after deploy

Deployed `f1d5538` and `e3caa3a` (the second fixes hidden-file copying, so `/.well-known/ai.txt` is live).

| Page | Score | Band |
|---|---:|---|
| Whitepaper | 97 | Excellent |
| About | 92 | Excellent |
| Guides index | 92 | Excellent |
| Technology | 92 | Excellent |
| Home | 91 | Excellent |
| H2R — All essays | 91 | Excellent |

All pages: robots 14/14, llms 6/6, schema 14/14, meta 11/11, content 14/14, signals 6/6, Google AI 19–20/20.

Remaining shared gaps:

- `ai_discovery` 2/3: the four endpoint files are live, but the tool's markdown-negotiation check needs nginx to answer `Accept: text/markdown` with `content-type: text/markdown`.
- `brand_entity` 6–10/12: homepage title/H1 still say `Spatia Nexa` while Organization says `Spatia`; the other session owns that. Knowledge Graph links are still LinkedIn only.
- Home/about/H2R/guides/technology carry a low-severity `-1` negative signal. The whitepaper has no penalty.

## Post-change local verification

Built `dist/` and audited it through a temporary public tunnel (the tunnel adds a `noindex` header, which suppresses the Google AI category, so only the other categories are meaningful):

- Home: robots 14/14, llms 6/6, schema 14/14, meta 11/11, content 14/14, signals 6/6.
- Whitepaper: all of the above plus schema 14/14 with `VideoObject` and visible FAQ, brand 10/12.
- Guide pages: content 14/14 after adding H3 subheadings.
- Guides index: content 14/14, schema 14/14.
- `ai_discovery` stays at 2/3 because the tool's markdown-negotiation check needs the server to answer `Accept: text/markdown` with `content-type: text/markdown`. Static nginx does not do that today.

## Open items

- Add author names and URLs to the remaining blog posts (waiting on the author map).
- Add Crunchbase, Wikidata and Google Business Profile URLs to `sameAs` once they exist.
- Get listed on Flexiv and Universal Robotics partner pages.
- Run `scripts/geo-logs.sh` on a week of nginx logs.
- Run the citation baseline when a Perplexity API key is available.
- Re-run the audit after deploy and update this file.

## Re-run

```bash
uvx --from geo-optimizer-skill geo audit --url https://www.spatia.sg
uvx --from geo-optimizer-skill geo audit --url https://www.spatia.sg/whitepaper/vision-guided-robotic-quality-inspection/
uvx --from geo-optimizer-skill geo authority --sitemap https://www.spatia.sg/sitemap-index.xml --brand Spatia
```
