COPY country_dim FROM 'parquet-dimensional/country_dim.parquet' (FORMAT 'parquet');
COPY inflation_gdp_fact FROM 'parquet-dimensional/inflation_gdp_fact.parquet' (FORMAT 'parquet');
COPY population_fact FROM 'parquet-dimensional/population_fact.parquet' (FORMAT 'parquet');
COPY year_dim FROM 'parquet-dimensional/year_dim.parquet' (FORMAT 'parquet');
