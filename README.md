# Telco Database Project

## Project Overview

This project was developed as part of the i2i Systems database assignment.  
The aim of the project is to create and manage a telecom database system using Oracle XE, Docker, and SQL operations.

The project includes:
- Oracle XE database setup using Docker
- Database connection using DBeaver
- Table creation scripts
- CSV data import operations
- SQL queries for telecom data analysis
- Query result screenshots

---

# Technologies Used

- Oracle XE
- Docker Desktop
- DBeaver
- Python
- Pandas
- SQLAlchemy
- VS Code

---

# Project Structure

```text
telco-project/
│
├── TABLE_CREATION_SCRIPTS.sql
├── SOLUTIONS.sql
├── load_data.py
├── CUSTOMERS.csv
├── TARIFFS.csv
├── MONTHLY_STATS.csv
├── screenshots/
│   ├── 1.1.png
│   ├── 1.2.png
│   ├── 2.1.png
│   └── ...
└── README.md
```

---

# Oracle XE Setup

Oracle XE database was created using Docker.

## Docker Command

```bash
docker run -d --name oracle-xe \
-p 1521:1521 \
-e ORACLE_PASSWORD=oracle \
gvenzl/oracle-xe
```

The Oracle database runs locally on port `1521`.

---

# DBeaver Connection

The database connection was established using DBeaver with the following settings:

| Setting | Value |
|---|---|
| Host | localhost |
| Port | 1521 |
| SID | XE |
| Username | SYSTEM |
| Password | your_password |

---

# Database Schema

The database contains the following tables:

- customers
- tariffs
- monthly_stats

Primary keys, foreign keys, and indexes were created to improve database integrity and performance.

---

# Data Import Process

CSV files were imported into Oracle XE using a Python automation script.

## Python Libraries

```bash
py -m pip install pandas sqlalchemy oracledb openpyxl
```

## Data Loading Script

```bash
py load_data.py
```

The script automatically:
- reads CSV files
- connects to Oracle XE
- inserts telecom data into database tables

---

# Functional SQL Queries

The project includes SQL solutions for:

- Tariff based customer analysis
- Tariff distribution
- Earliest customer analysis
- Missing monthly records
- Usage analysis
- Payment analysis

All SQL solutions are available in:

```text
SOLUTIONS.sql
```

Each query includes detailed explanations as requested in the assignment instructions.

---

# Query Result Screenshots

The following screenshots demonstrate the successful execution of SQL queries in Oracle XE using DBeaver.

## 1.1 - Customers Subscribed to "Kobiye Destek" Tariff

![1.1](screenshots/1.1.png)

## 1.2 - Newest Customer Subscribed to "Kobiye Destek"

![1.2](screenshots/1.2.png)

## 2.1 - Tariff Distribution Among Customers

![2.1](screenshots/2.1.png)

## 3.1 - Oldest Registered Customers

![3.1](screenshots/3.1.png)

## 3.2 - City Distribution of Oldest Customers

![3.2](screenshots/3.2.png)

## 4.1 - Customers Missing Monthly Records

![4.1](screenshots/4.1.png)

## 4.2 - City Distribution of Missing Customers

![4.2](screenshots/4.2.png)

## 5.1 - Customers Using At Least 75% of Their Data Limit

![5.1](screenshots/5.1.png)

## 5.2 - Customers Consuming Package Limits

![5.2](screenshots/5.2.png)

## 6.1 - Customers With Unpaid or Late Payments

![6.1](screenshots/6.1.png)

## 6.2 - Distribution of Payment Statuses Across Tariffs

![6.2](screenshots/6.2.png)

---

# Notes

- Oracle XE was successfully configured and tested locally.
- Docker was used for reproducible database setup.
- SQL queries were tested using real telecom dataset records.
- The project structure was organized according to assignment requirements.

---

# Author

Edanur Aysan