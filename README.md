# Istanbul event budget analysis

Would a 10% reserve cover exchange rate changes for an international policy forum in Istanbul?

**The budget fell short by TRY 15,877.14.** In this case study, five payments totaling €10,000 cost 14.36% more in Turkish lira (TRY) than planned. The euro amounts stayed fixed, so the entire difference came from exchange rate movements.

| Budget measure | Amount (TRY) |
|---|---:|
| Original budget at the 2 January 2025 exchange rate | 364,523.00 |
| Budget including a 10% reserve | 400,975.30 |
| Cost at payment-date exchange rates | 416,852.44 |
| Additional cost due to exchange rate changes | 52,329.44 |
| Shortfall after using the reserve | **15,877.14** |

## Which contract should the event coordinator review first?

Flights were the largest expense in euros, but the final hotel payment accounted for **44.4% of the total increase**. The exchange rate rose from TRY 38.1487 per euro when flights were paid in March to TRY 44.7505 when the hotel balance was due in June.

| Expense | Amount (EUR) | Payment date | Additional cost (TRY) |
|---|---:|---|---:|
| Flights | 3,200 | 3 Mar 2025 | 5,428.48 |
| Hotel deposit | 1,200 | 3 Mar 2025 | 2,035.68 |
| Simultaneous interpreting | 1,600 | 2 May 2025 | 11,672.48 |
| Hotel balance | 2,800 | 2 Jun 2025 | 23,234.96 |
| Speaker fees | 1,200 | 2 Jun 2025 | 9,957.84 |

For the next event, ask the hotel for a fixed price in Turkish lira. Compare the premium and cancellation terms with the euro contract before deciding how much to pay for budget certainty.

## Reproduce the analysis

**Excel** · [Download the workbook](./budget.xlsx?raw=true) and edit the blue input cells. Set the reserve in E13 to 15% to eliminate the shortfall or to 0% to see the full TRY 52,329.44 gap.

**SQL and Python** · [Review the SQLite queries](analysis.sql) or run the [Python script](run.py) from the project folder with Python 3. No additional packages are required.

```bash
python run.py
```

The script runs the original scenario independently of Excel and checks that the five payments total €10,000. The SQL query joins each payment to the exchange rates for the planning date and the payment date. It calculates the percentage increase by dividing the total additional cost by the original budget.

## Data and assumptions

The exchange rates come from the TRY column of the [European Central Bank’s daily reference rate archive](https://www.ecb.europa.eu/stats/eurofxref/eurofxref-hist.zip). Each rate represents Turkish lira per euro.

The event, invoices, payment schedule and 10% reserve are hypothetical. The analysis covers euro payments only and excludes bank spreads, transaction fees and local expenses. Historical rates illustrate the effect of payment timing and cannot predict future rates.
