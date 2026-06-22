# Methodology

> How we measure x402 paid tools.

## Principles

1. **Reproducibility first.** Every script is in `scripts/`. Anyone can clone this repo and re-run measurements.
2. **No hidden data.** Raw measurements live in `data/raw/`. Human-readable summaries live in `reports/`. Both ship together.
3. **No claims without samples.** Every number is averaged over multiple samples. Single-sample data is never published.
4. **Honest scope.** We measure what is publicly testable. Paid call delivery requires a buyer wallet with USDC — we do those separately and document funded results, not synthetic ones.

## What we currently measure

### Paywall challenge benchmark (`scripts/bench-paywall.sh`)

Unauthenticated `GET` request to each tool's x402 endpoint. The server returns the standard HTTP 402 paywall challenge with the discovery JSON. This measures:

- **Response time** — how quickly the tool's discovery handshake completes
- **Response size** — payload weight of the 402 challenge
- **Status code correctness** — confirms the tool follows the x402 v2 spec

Methodology: 5 samples per tool, averaged. No payment header sent. Run from a single geographic location (Hetzner Falkenstein DC).

### Why paywall-challenge benchmarks matter

When an autonomous agent discovers an x402 tool via a directory (PayAI, allow402, x402scan, Awesome-x402, MCP registries), the first thing it does is hit the unauthenticated endpoint to read the price + schema. **A slow paywall handshake means slow discovery means lost agents.** Sub-100ms response is the threshold most agent runtimes treat as "instant."

## What we will add over time

- **Paid call delivery benchmark** — measures the actual data-return time after payment settlement (requires funded buyer wallet)
- **Sustained uptime** — week-over-week percentage of probes returning 2xx/4xx (not 5xx)
- **Cross-region latency** — measurements from multiple geographic locations
- **Comparative dataset** — same measurements for other public x402 tools (with consent)

## Geographic context

All measurements in `data/raw/` were collected from a single Hetzner Falkenstein (Germany) datacenter. Cross-region latency benchmarks are roadmap, not current.

## Contributing measurements

Pull requests welcome. Any contributed measurement must include:

1. The exact script used (committed to `scripts/`)
2. Raw JSON output (committed to `data/raw/`)
3. Geographic location of the measurement
4. Timestamp
5. Sample count

We do not accept anonymous measurements or numbers without raw data.

## Contact

contact@healingsunhaven.com
