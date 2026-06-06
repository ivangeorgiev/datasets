Monthly gold prices in USD per troy ounce from 1833 to present, with dates formatted as ISO 8601 full dates (YYYY-MM-DD). Rows from 1833 to 1959 carry the annual average price repeated for every month of the year, as no true monthly readings exist for that period.

Sources:

* https://datahub.io/core/gold-prices



### Convert from CSV to Parquet using DuckDB

```sql
COPY (SELECT * FROM 'monthly-gold-price.csv') TO 'monthly-gold-price.parquet' (FORMAT parquet);

COPY (SELECT * FROM 'monthly-gold-price.csv') TO 'monthly-gold-price.parquet' (FORMAT parquet, COMPRESSION 'zstd', ROW_GROUP_SIZE 100000);

```



