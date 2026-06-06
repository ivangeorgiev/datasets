CREATE TABLE country_dim(country_code VARCHAR, country_name VARCHAR);;
CREATE TABLE inflation_gdp_fact(country_code VARCHAR, "year" BIGINT, inflation DOUBLE);;
CREATE TABLE population_fact(country_code VARCHAR, "year" BIGINT, population BIGINT);;
CREATE TABLE year_dim("year" BIGINT);;

