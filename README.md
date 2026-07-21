# Property Ledger — Home Loan, EMI & SWP Planner

An interactive, single-page dashboard for planning a property purchase against your own capital. Split your funds across a mutual-fund lumpsum, an EMI-funding corpus (SWP or a bank account), and a down payment, then see — live — the EMI, actual payoff time, total interest, prepayment savings, corpus depletion, and tax impact.

**Live site:** https://USERNAME.github.io/property-planner/

## Features

- **Capital stack** view showing how the property price is funded (down payment · MF lumpsum · corpus · home loan).
- **Live EMI, payoff time, and interest** as you adjust any amount, rate, or tenure.
- **SWP vs. bank account** toggle for funding the EMI, with correct tax treatment for each (capital-gains on SWP withdrawals vs. slab-rate on bank interest).
- **Extra monthly prepayment** with an optional **annual step-up %** to model salary hikes.
- **Loan tax benefits** (Sec 24(b) interest + 80C principal) netted into an effective interest cost.
- **Corpus sustainability gauge** that warns when the EMI drains the corpus faster than it grows.
- **Light and dark themes.**

## Tech

Plain HTML, CSS, and JavaScript in a single `index.html` file. The only external dependency is [Chart.js](https://www.chartjs.org/), loaded from a CDN at runtime. No build step, no framework, no backend.

## Running locally

Just open `index.html` in any modern browser, or serve the folder:

```bash
python3 -m http.server 8000
# then visit http://localhost:8000
```

## Disclaimer

This is an illustrative model. It assumes constant returns and a fixed-rate loan; real markets and loan resets will vary. It is **not financial advice.**

## License

MIT — see [LICENSE](LICENSE).
