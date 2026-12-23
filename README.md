# Startup funding data

Startup funding rounds as CSV and JSON: amount, valuation, investors, founders, date and a source link for every round.

The set starts with 731 rounds from 147 companies, checked on December 23, 2026. It includes Databricks, Ramp, Cyera, ClickHouse, Lovable, Perplexity and many smaller startups.

- [`data/startup-funding.csv`](data/startup-funding.csv)
- [`data/startup-funding.json`](data/startup-funding.json)
- Browse it with full company profiles: https://thecitingcompany.com/funding

## Example

| Company | Round | Amount | Valuation | Date |
|---|---|---|---|---|
| Databricks | Strategic round | $4 billion | $236 billion | December 16, 2026 |
| Ramp | Primary round | $3 billion | $78 billion | December 16, 2026 |
| Cyera | Series H | $1 billion | $20 billion | December 16, 2026 |
| ClickHouse | Series E | $500 million | $25 billion | December 14, 2026 |
| Halter | Series F | $255 million | $5.3 billion | December 15, 2026 |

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

## Good to know

The figures come from company announcements, filings and news reports, not from us. We have not audited the deals, and the list does not cover every startup. This is information, not investment advice.

Found a mistake or a missing round? Open an issue with a link to the source.

## License

[CC BY 4.0](LICENSE). Use it for anything, including commercial work. Credit "The Citing Company" with a link to https://thecitingcompany.com/funding.
