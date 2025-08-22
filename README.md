# EV Charging Database Project

**Author:** Harish Padmanabhan  

This project models an EV charging management system with both **relational (MySQL)** and **NoSQL (MongoDB)** approaches.  
It includes schema design, queries, NoSQL collections, Python connectivity, and ER diagrams.

---

## 📂 Project Structure
```
sql/                # MySQL schema and queries
nosql/              # MongoDB collection exports (JSON)
notebooks/          # Python notebooks (MySQL + MongoDB)
docs/               # ER diagrams
README.md           # Project overview
.gitignore          # Git ignore rules
requirements.txt    # Python dependencies
.env.example        # Environment variable template
LICENSE             # Open-source license
```

---

## ⚡ MySQL (Schema + Queries)

**Create schema:**
```sql
SOURCE sql/schema.sql;
```

**Run example queries:**
```sql
SOURCE sql/queries.sql;
```

> Note: schema is empty by default; add your own data or imports for meaningful query results.

---

## 🍃 MongoDB (NoSQL Collections)

JSON exports are in `nosql/` (Default Extended JSON). Import into a DB named `ev_charging_db`.

**Bash:**
```bash
DB=ev_charging_db
for f in nosql/*.json; do
  coll=$(basename "$f" .json)
  mongoimport --db "$DB" --collection "$coll" --file "$f" --jsonArray
done
```

**PowerShell:**
```powershell
$DB = "ev_charging_db"
Get-ChildItem nosql/*.json | ForEach-Object {
  $name = $_.BaseName
  mongoimport --db $DB --collection $name --file $_.FullName --jsonArray
}
```

---

## 📓 Notebooks
- `notebooks/mysql_connection.ipynb` → MySQL connection + sample queries  
- `notebooks/mongodb_implementation.ipynb` → MongoDB operations  

Use `.env` (from `.env.example`) to configure database credentials.

---

## 📊 ERD
- `docs/er_diagram.mwb` → editable MySQL Workbench model  
- `docs/er_diagram.png` → exported diagram image  

---

## 🔧 Setup
Install dependencies:
```bash
pip install -r requirements.txt
```

Copy `.env.example` → `.env` and update values:
```env
MYSQL_URI=mysql+mysqlconnector://user:pass@localhost:3306/ev_charging_db
MONGO_URI=mongodb://localhost:27017
MONGO_DB=ev_charging_db
```

---

## 📜 License
This project is licensed under the MIT License — see [LICENSE](LICENSE).
