# Netflix Sample Database

Sample database based on the data from the [Netflix Engagement Report](https://about.netflix.com/en/news/what-we-watched-the-first-half-of-2024) and the [Netflix Global Top 10](https://www.netflix.com/tudum/top10) weekly list, it includes movies and TV shows for learning and practice purposes.

## Supported Database Servers

* MySQL
* Oracle
* PostgreSQL
* SQLite
* SQL Server

For further details see the original page: https://github.com/lerocha/netflixdb/



![database.png](database.png)



## How to convert from sqlite to DuckDb

### Method 1. Using duckdb-cli

You need duckdb-cli installed.

1. Start duckdb cli, connecting to sqlite database:
   ```sh
   duckdb netflixdb.sqlite
   ```

2. Attach target duckdb database:
   ```sh
   ATTACH 'netflixdb.duckdb' AS target_db (TYPE duckdb);
   ```

3. Copy the data:
   ```sh
   COPY FROM DATABASE netflixdb TO target_db;
   ```

Now you will have `netflixdb.duckdb` database file.

### Method 2. Using Python with duckdb package

You need duckdb package installed.

```python
import duckdb

# Connect to a new or existing DuckDB file as target
con = duckdb.connect("netflixdb.duckdb")

# Load the SQLite extension and attach SQLite file
con.execute("INSTALL sqlite;")
con.execute("LOAD sqlite;")
con.execute("ATTACH 'netflixdb.sqlite' AS sqlite_db (type sqlite);")

# Copy all tables and data over
con.execute("COPY FROM DATABASE sqlite_db TO netflixdb;")

# Close connection
con.close()
```

