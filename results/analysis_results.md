# Analysis Results

All monetary values are in GBP (£). Positive-sales revenue is calculated only where the invoice does not start with `C`, quantity is positive, and price is positive. It is not net revenue after returns.

## Sales Overview
- Positive-sales revenue: **£10,666,702.54**
- Cancellation invoice rows: **9,288**
- Imported staging rows: **541,910**

## Revenue by Country – Top 10
| Country | Revenue (£) |
|---|---:|
| United Kingdom | 9,025,222.08 |
| Netherlands | 285,446.34 |
| EIRE | 283,453.96 |
| Germany | 228,867.14 |
| France | 209,733.11 |
| Australia | 138,521.31 |
| Spain | 61,577.11 |
| Switzerland | 57,089.90 |
| Belgium | 41,196.34 |
| Sweden | 38,378.33 |

United Kingdom contributed approximately **84.6%** of positive-sales revenue.

## Monthly Revenue
| Month | Revenue (£) | Orders |
|---|---:|---:|
| 2010-12 | 823,746.14 | 1,559 |
| 2011-01 | 691,364.56 | 1,086 |
| 2011-02 | 523,631.89 | 1,100 |
| 2011-03 | 717,639.36 | 1,454 |
| 2011-04 | 537,808.62 | 1,246 |
| 2011-05 | 770,536.02 | 1,681 |
| 2011-06 | 761,739.90 | 1,533 |
| 2011-07 | 719,221.19 | 1,475 |
| 2011-08 | 759,138.38 | 1,361 |
| 2011-09 | 1,058,590.17 | 1,837 |
| 2011-10 | 1,154,979.30 | 2,040 |
| 2011-11 | 1,509,496.33 | 2,769 |
| 2011-12 | 638,810.68 | 819 |

November 2011 was the strongest month. December 2011 is incomplete and should not be compared directly with full months.

## Top 10 Regular Products
Special/non-standard stock codes (`DOT`, `POST`, `M`, `m`, `AMAZONFEE`, `B`, `S`) were excluded from this ranking only.

| Rank | Product | Units | Revenue (£) | Avg. Price (£) |
|---:|---|---:|---:|---:|
| 1 | REGENCY CAKESTAND 3 TIER | 13,879 | 174,484.74 | 12.57 |
| 2 | PAPER CRAFT , LITTLE BIRDIE | 80,995 | 168,469.60 | 2.08 |
| 3 | WHITE HANGING HEART T-LIGHT HOLDER | 37,599 | 104,340.29 | 2.78 |
| 4 | PARTY BUNTING | 18,295 | 99,504.33 | 5.44 |
| 5 | JUMBO BAG RED RETROSPOT | 48,474 | 94,340.05 | 1.95 |
| 6 | MEDIUM CERAMIC TOP STORAGE JAR | 78,033 | 81,700.92 | 1.05 |
| 7 | RABBIT NIGHT LIGHT | 30,788 | 66,964.99 | 2.18 |
| 8 | PAPER CHAIN KIT 50'S CHRISTMAS | 19,355 | 64,952.29 | 3.36 |
| 9 | ASSORTED COLOUR BIRD ORNAMENT | 36,461 | 59,094.93 | 1.62 |
| 10 | CHILLI LIGHTS | 10,306 | 54,117.76 | 5.25 |

The highest-revenue product was REGENCY CAKESTAND 3 TIER. PAPER CRAFT , LITTLE BIRDIE had the highest unit volume among these products. Average selling price is not profit; cost data is unavailable.

## Customer Analysis
| Customer ID | Orders | Items | Revenue (£) |
|---:|---:|---:|---:|
| 14646 | 73 | 196,915 | 280,206.02 |
| 18102 | 60 | 64,124 | 259,657.30 |
| 17450 | 46 | 69,993 | 194,550.79 |
| 16446 | 2 | 80,997 | 168,472.50 |
| 14911 | 201 | 80,265 | 143,825.06 |

High-quantity transactions were inspected rather than automatically removed. They require business context before being treated as errors.

## RFM Customer Segmentation
Reference date: **2011-12-10**. Scores range from 1 to 5 for Recency, Frequency, and Monetary. RFM includes customers with a known Customer ID: **4,338**.

| Segment | Customers | Avg. Customer Revenue (£) | Segment Revenue (£) |
|---|---:|---:|---:|
| Champions | 965 | 6,027.76 | 5,816,792.28 |
| Loyal Customers | 477 | 1,992.94 | 950,631.87 |
| At Risk | 437 | 2,068.28 | 903,838.97 |
| Hibernating | 603 | 226.37 | 136,503.83 |
| Other Customers | 1,856 | 594.64 | 1,103,658.95 |

Champions were approximately 22.2% of RFM customers and generated approximately 65.3% of segment revenue. At Risk customers may warrant targeted win-back analysis.

## Reconciliation and Limitations
The RFM segment revenue totals sum to **£8,911,425.90**. This is lower than total positive-sales revenue because transactions without a Customer ID cannot be assigned to an individual customer. The difference is approximately **£1,755,276.64**.

Other limitations:
- The revenue metric is positive-sales revenue, not net revenue after returns.
- Missing Customer IDs are excluded only from customer-level analysis.
- Product-code exclusions are analytical choices.
- The dataset includes unusually large quantities and special stock codes; these were flagged for review, not deleted.
- RFM `NTILE(5)` boundaries can split customers with tied values across adjacent buckets.
- December 2011 is incomplete.
