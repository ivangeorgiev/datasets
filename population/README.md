

Source:

* https://datahub.io/core/population
* https://datahub.io/core/inflation

## Schema

| Field        | Type   |
| :----------- | :----- |
| Country Name | string |
| Country Code | string |
| Year         | year   |
| Value        | number |



## DuckDB Example

```sql
SELECT * FROM 'population.csv'
```

```
┌──────────────┬──────────────┬───────┬───────┐
│ Country Name │ Country Code │ Year  │ Value │
│   varchar    │   varchar    │ int64 │ int64 │
├──────────────┼──────────────┼───────┼───────┤
│ Aruba        │ ABW          │  1960 │ 54922 │
│ Aruba        │ ABW          │  1961 │ 55578 │
│ Aruba        │ ABW          │  1962 │ 56320 │
│ Aruba        │ ABW          │  1963 │ 57002 │
│ Aruba        │ ABW          │  1964 │ 57619 │
│ Aruba        │ ABW          │  1965 │ 58190 │
│ Aruba        │ ABW          │  1966 │ 58694 │
│ Aruba        │ ABW          │  1967 │ 58990 │
│ Aruba        │ ABW          │  1968 │ 59069 │
│ Aruba        │ ABW          │  1969 │ 59052 │
└──────────────┴──────────────┴───────┴───────┘
```



```sql
SELECT DISTINCT "Country Code" FROM 'population.csv' LIMIT 10;
```

Create dimensional (star) schema:

```sql
-- Create Country dimension
CREATE TABLE country_dim AS SELECT DISTINCT "Country Code" AS country_code, "Country Name" AS country_name FROM 'population.csv';

-- Create Year dimension
CREATE TABLE year_dim AS SELECT DISTINCT "Year" AS year FROM 'population.csv';

-- Create Population fact
CREATE TABLE population_fact AS SELECT "Country Code" AS country_code, "Year" AS year, "Value" AS population FROM 'population.csv';

-- Export to CSV files
EXPORT DATABASE 'csv-dimensional';

-- Export to PARQUET files:
EXPORT DATABASE 'parquet-dimensional' (FORMAT parquet);

-- Query dimensional model from CSV files
SELECT population FROM 'csv-dimensional/population_fact.csv' p
       JOIN 'csv-dimensional/country_dim.csv' c USING(country_code)
       WHERE c.country_name = 'Bulgaria'
             AND p.year >= 1990
       ORDER BY p.year;
       
-- Query dimensional model from PARQUET files
SELECT population FROM 'parquet-dimensional/population_fact.parquet' p
       JOIN 'parquet-dimensional/country_dim.parquet' c USING(country_code)
       WHERE c.country_name = 'Bulgaria'
             AND p.year >= 1990
       ORDER BY p.year;
```

Import inflation dimensional data

```sql
-- Update year dimension
MERGE INTO year_dim
USING (SELECT DISTINCT "Year" AS year FROM 'inflation-gdp.csv') AS src
ON year_dim.year = src.year
WHEN NOT MATCHED THEN INSERT (year) VALUES (src.year);

-- Update country dimension
MERGE INTO country_dim AS target
USING (SELECT DISTINCT "Country Code" AS country_code, "Country" AS country_name FROM 'inflation-gdp.csv') AS src
ON target.country_code = src.country_code
WHEN MATCHED AND target.country_name != src.country_name THEN
  UPDATE SET country_name = src.country_name
WHEN NOT MATCHED THEN
  INSERT (country_code, country_name) VALUES (src.country_code, src.country_name);

-- Create inflation_gdp fact
CREATE TABLE inflation_gdp_fact AS SELECT "Country Code" AS country_code, "Year" AS year, "Inflation" AS inflation FROM 'inflation-gdp.csv';

-- Query the inflation mart
SELECT i.year, i.inflation FROM inflation_gdp_fact i
       JOIN country_dim c USING(country_code)
       WHERE c.country_name = 'Bulgaria'
             AND i.year >= 1990
       ORDER BY i.year;
```





## License

This Data Package is licensed by its maintainers under the [Public Domain Dedication and License (PDDL)](http://opendatacommons.org/licenses/pddl/1.0/).



