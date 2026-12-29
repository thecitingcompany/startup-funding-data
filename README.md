# Startup funding dataset: rounds, valuations and investors (CSV and JSON)

This is a free, open dataset of startup funding rounds. Each row has the company, round, amount, valuation, lead and other investors, date and a link to the source. It has 843 rounds from 172 companies, checked on December 28, 2026, including OpenAI, Anthropic, Databricks, Stripe, Ramp, Perplexity and many smaller startups.

You can use it for anything, including commercial work, with credit (CC BY 4.0). [The Citing Company](https://thecitingcompany.com) keeps it.

- [`data/startup-funding.csv`](data/startup-funding.csv)
- [`data/startup-funding.json`](data/startup-funding.json)
- Browse it with full company profiles: https://thecitingcompany.com/funding
- What the numbers say: [startup funding statistics](https://thecitingcompany.com/data/startup-funding-statistics)

## Example

| Company | Round | Amount | Valuation | Date |
|---|---|---|---|---|
| Databricks | Strategic round | $4 billion | $236 billion | December 16, 2026 |
| Ramp | Primary round | $3 billion | $78 billion | December 16, 2026 |
| Cyera | Series H | $1 billion | $20 billion | December 16, 2026 |
| ClickHouse | Series E | $500 million | $25 billion | December 14, 2026 |
| Halter | Series F | $255 million | $5.3 billion | December 15, 2026 |

## Most valuable private startups in the data

Latest valuation we could trace for each company. Public companies are left out.

| Company | Valuation | As of | Status |
|---|---|---|---|
| OpenAI | $1.25 trillion | November 2026 | Reported |
| ByteDance | $400 billion | November 13, 2026 | Reported |
| Databricks | $236 billion | December 16, 2026 | Confirmed |
| Stripe | $159 billion | February 24, 2026 | Confirmed |
| Blue Origin | $140 billion | December 7, 2026 | Reported |

## Most active investors in the data

| Investor | Companies backed |
|---|---|
| Sequoia Capital | 37 |
| Nvidia | 37 |
| Andreessen Horowitz | 33 |
| Lightspeed Venture Partners | 31 |
| Coatue | 30 |

These counts cover only the 172 companies in this dataset.

## Columns

| Column | Meaning |
|---|---|
| `company`, `round`, `date` | Who raised, which round, and when it was announced (some older rounds have only a year and month) |
| `amount_usd_million` | Amount raised in millions of US dollars. Empty when it was not disclosed |
| `valuation_usd_billion` | Valuation in billions of US dollars. Empty when it was not disclosed |
| `lead_investors`, `other_investors` | Investors named in the source |
| `status` | `confirmed`: the company stated the amount itself. `reported`: it comes from the press |
| `source_name`, `source` | Where the figures come from |
| `note` | Anything you should know before using the number |
| `founders`, `founded`, `based_in`, `website`, `page` | Company details and its full profile |

## Get the newest version

```sh
sh update.sh
```

Or read it directly:

```python
import pandas as pd
df = pd.read_csv("https://thecitingcompany.com/data/files/startup-funding.csv")
print(df.sort_values("amount_usd_million", ascending=False).head(10))
```

## Use it from an AI agent

The same data is in our free MCP server, so Claude, ChatGPT, Cursor or Codex can answer questions such as "which rounds did Sequoia Capital join this year?" Setup is in [tech-news-mcp](https://github.com/thecitingcompany/tech-news-mcp).

```sh
claude mcp add --transport http citing https://thecitingcompany.com/api/mcp/news
```

## Questions

### Is this startup funding data free?

Yes. It is under CC BY 4.0, so you can use, change and sell work built on it as long as you credit The Citing Company with a link.

### Where do the figures come from?

From company announcements, filings and news reports. The `source` column links to the page each figure comes from.

### Does it cover every startup?

No. It only has companies we have researched, mostly in tech and AI.

### How do I get the latest rounds?

Run `sh update.sh`, or read the CSV from the address above. The files in this repo are a copy from the date at the top, and the files on our site may be newer.

## Good to know

We have not audited the deals, and figures can change. This is information, not investment advice.

Found a mistake or a missing round? Open an issue with a link to the source.

## License

[CC BY 4.0](LICENSE). Use it for anything, including commercial work. Credit "The Citing Company" with a link to https://thecitingcompany.com/funding.
