# AI citation baseline

This is the outcome check. It asks real buyer questions through an answer engine and reports whether Spatia is mentioned, whether `spatia.sg` is cited, and which competitors are cited instead.

It needs a provider key. Perplexity is the recommended provider because it returns the real source URLs. OpenAI, Anthropic and Groq only reveal what the model already knows, so they can show a mention but not a citation.

## Run

```bash
export PERPLEXITY_API_KEY=...
uvx --from geo-optimizer-skill geo citations \
  --brand "Spatia" \
  --domain spatia.sg \
  --provider perplexity \
  --runs 3 \
  --query "CAD-native robot perception" \
  --query "bin picking without training data" \
  --query "vision guided robotic inspection for manufacturing" \
  --query "Flexiv robot distributor India" \
  --query "how to evaluate a robotic bin picking cell" \
  --query "robot cell for high-mix low-volume assembly"
```

Use `--runs 3` for a cheaper first baseline. The default is 8 runs per query and gives a 95% confidence interval.

## What to record

- Brand mention rate.
- Domain citation rate.
- Competitors cited.
- The queries where Spatia is absent.
- The pages that were cited instead.

Run monthly. The answers are non-deterministic; track the trend, not a single yes/no.

## If there is no key

Use the free GeoReady web audit once a week for the readiness score, and check the same questions manually in ChatGPT and Perplexity. Do not pay for a provider key just to run this baseline before the on-site fixes are live.
