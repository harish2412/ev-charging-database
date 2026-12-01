# EV Charging Database

A database design for an e-bike charging service at metro stations. The same model is built twice, once as a MySQL schema and once as MongoDB collections. The repo has the ER diagram, ten SQL queries, and two notebooks that query both databases from Python.

## Data model

![ER diagram](docs/er_diagram.png)

The schema has 11 tables.

- `users` own e-bikes (`ebike`) and make bookings.
- A `booking` reserves a `charger`, and each charger belongs to a `metrostation`.
- Each booking can have charging sessions (`chargingsession`) with a total cost, and payments (`payment`).
- Users subscribe to service plans through `subscription`. Each `serviceplan` has a type, a price, and an energy limit.
- Technicians (`technician`) are linked to the stations they maintain through the `maintained` table.

`sql/schema.sql` was exported from MySQL Workbench and creates the tables in a database called `ev_charging_db`. The editable model is `docs/er_diagram.mwb`.

## Queries

`sql/queries.sql` has ten queries. Each one uses a different SQL feature.

| # | Feature | What it finds |
|---|---|---|
| 1 | Simple select | Every user's name and contact number |
| 2 | Aggregate | Total charging revenue per station |
| 3 | Joins | Average and total charging cost per user |
| 4 | Nested query | Users on a plan priced above the average plan |
| 5 | Correlated query | Users on the most common plan type |
| 6 | ALL | Users with the most bookings |
| 7 | EXISTS | Users who booked at a station kept by a technician skilled in Mechanical |
| 8 | UNION | Chargers at maintained stations or used in bookings |
| 9 | Subquery in SELECT | Each user's booking count |
| 10 | Subquery with DATEDIFF | Users whose subscription is longer than average |

## MongoDB

`nosql/` holds one Extended JSON export per collection, 11 in all. Each collection has 50 documents except `serviceplan`, which has 3. The MySQL schema ships empty, so only the MongoDB side comes with data.

## Notebooks

`notebooks/mysql_connection.ipynb` connects to MySQL with SQLAlchemy and PyMySQL. It runs queries 2, 3, and 9 and plots the results with pandas and matplotlib.

`notebooks/mongodb_implementation.ipynb` connects to MongoDB with PyMongo. It finds one user's bookings, available technicians with a given skill, and subscriptions that end after 2020.

The notebooks use the database names `dmaProjectFinal` for MySQL and `dmaProject` for MongoDB. If you built the databases with the steps below, change both to `ev_charging_db` in the first cell.

## How to run

You need MySQL and MongoDB running locally.

Create the MySQL schema and run the queries from the MySQL shell.

```sql
SOURCE sql/schema.sql;
SOURCE sql/queries.sql;
```

Import the MongoDB collections.

```bash
for f in nosql/*.json; do
  mongoimport --db ev_charging_db --collection "$(basename "$f" .json)" --file "$f" --jsonArray
done
```

On Windows PowerShell use this instead.

```powershell
Get-ChildItem nosql/*.json | ForEach-Object {
  mongoimport --db ev_charging_db --collection $_.BaseName --file $_.FullName --jsonArray
}
```

Set up Python and the MySQL password.

```bash
pip install -r requirements.txt
cp .env.example .env
```

Put your MySQL root password in `MYSQL_PASSWORD` in `.env`. The MySQL notebook connects as `root` on `127.0.0.1`. Then open the notebooks in Jupyter.

## Project structure

```
sql/
  schema.sql                     MySQL schema exported from Workbench
  queries.sql                    The ten queries
nosql/                           One JSON export per MongoDB collection
notebooks/
  mysql_connection.ipynb         Runs and plots three SQL queries
  mongodb_implementation.ipynb   Runs three MongoDB queries
docs/
  er_diagram.mwb                 MySQL Workbench model
  er_diagram.png                 Exported ER diagram
.env.example                     Template for .env
requirements.txt
LICENSE                          MIT
```
