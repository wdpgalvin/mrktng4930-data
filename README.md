# MRKTNG 4930 course data

Practice data for MRKTNG 4930, Databases for Marketing Decisions (University of Missouri).

## About this data

- **For teaching only.** Do not use it to draw conclusions about any real company, product, or person.
- **Project2_MarketingMix is simulated.** REI, e.l.f. Cosmetics, HelloFresh, and Lululemon are real brand names, but the numbers are made up. They are not those companies' actual spending, sales, or customers.
- **Old_Project_Data** comes from the [Amazon Cell Phones Reviews](https://www.kaggle.com/datasets/grikomsn/amazon-cell-phones-reviews) dataset (CC0, public domain).

## Folders

| Folder | Database name used in class SQL |
|---|---|
| Concert | Concert |
| MinorLeagueTickets | MinorLeagueTickets |
| MultiTableDemo | MultiTableDemo |
| Old_Project_Data | FirstProject |
| Project2_MarketingMix | MarketingMix |
| RevShareDemo | RevShareDemo |
| StreamDemo | StreamDemo |

Inside each folder:

- `data/` one CSV file per table
- `<folder>_schema.csv` every column and its SQL Server data type
- `<folder>_create_tables.sql` CREATE TABLE statements (T-SQL)
- `<folder>_views_procs.sql` saved views, where the database has any

`manifest.csv` lists every table with its row and column counts.

## Getting the files

Click the green **Code** button, then **Download ZIP**. No GitHub account is needed.

## Loading notes

- CSV files are UTF-8, comma separated, with a header row. An empty unquoted value means NULL.
- **SQL Server:** create an empty database, run the folder's `_create_tables.sql`, import the CSV files, then run `_views_procs.sql`.
- **Concert:** the `album` column name has a trailing space in `music` and `sales`.
