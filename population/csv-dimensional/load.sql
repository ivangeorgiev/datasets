COPY country_dim FROM 'csv-dimensional/country_dim.csv' (FORMAT 'csv', quote '"', delimiter ',', header 1);
COPY inflation_gdp_fact FROM 'csv-dimensional/inflation_gdp_fact.csv' (FORMAT 'csv', quote '"', delimiter ',', header 1);
COPY population_fact FROM 'csv-dimensional/population_fact.csv' (FORMAT 'csv', quote '"', delimiter ',', header 1);
COPY year_dim FROM 'csv-dimensional/year_dim.csv' (FORMAT 'csv', quote '"', delimiter ',', header 1);
