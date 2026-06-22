# HSH Autonomy — Public x402 Benchmarks

> The first transparent benchmark dataset for the agent-paid API economy.

This repository publishes verified, reproducible measurements of x402 paid tools — starting with HSH Autonomy's own services, expanding to cover the broader ecosystem.

## Why this exists

The x402 protocol has been live since 2025. Hundreds of paid tools now exist. **Yet no public benchmark dataset has ever been published** measuring how these tools actually perform.

Agents need ground truth before they can route capital efficiently. Builders need honest comparisons to improve. Investors need real metrics to assess the market.

This repo is HSH's contribution to that public infrastructure. We start by benchmarking ourselves transparently. We invite every other x402 builder to publish their own, or to submit pull requests with reproducible measurements of any live x402 tool.

## What we measure

| Metric | What it tells you |
|--------|-------------------|
| **Paywall response time** | How fast the discovery handshake completes (matters for agent runtime discovery) |
| **Paywall response size** | Payload weight of the 402 challenge (affects bandwidth in high-volume crawling) |
| **HTTP status correctness** | Whether the tool follows the x402 v2 spec correctly |
| **Uptime** | Percentage of probes that returned a valid 402 (or 200 if paid) |
| **Delivery response time** | How long the actual paid call takes after payment (measured separately) |
| **Delivery response size** | Payload weight of the actual paid data return |

## Methodology

- All measurements are scripted in `scripts/`
- Raw data lives in `data/raw/`
- Reports live in `reports/`
- Every measurement is reproducible — clone, run, verify

## License

MIT — use this data however you want. If you publish derived analysis, a link back is appreciated but not required.

## Maintained by

[HSH Autonomy](https://dod.hshintelligence.com) — agent-native services for the data economy.

A division of Healing Sun Haven LLC.

Contact: contact@healingsunhaven.com
