# AI-Assisted Data Analytics — Companion Files

Notebooks, data files, lab files and prompt templates for the book *AI-Assisted Data Analytics — Manual First, AI Accelerated* by Khaled Tannir (KTA Publishing).

Online: https://github.com/KhaledTA/books/tree/main/AI-Assisted-Data-Analytics

## Contents

| Folder | Contents | Book |
|---|---|---|
| `setup/` | `environment_check.ipynb` (Getting Started checklist) and `docker-compose.yml` (PostgreSQL + pgAdmin, optional) | Appendix A |
| `chapter01/` | `ch01_messy_customers.csv`, `ch01_telco_sample20.csv` | Chapter 1 |
| `chapter02/` | `ch02_visualization.ipynb` (all the code of the chapter), `ch02_broken.ipynb` (Workshop 2.5) | Chapter 2 |
| `chapter03/` | `ch03_sql.ipynb` (every query of the chapter, on Chinook) | Chapter 3 |
| `chapter04/` | `ch04_ai.ipynb` (running and verifying the AI-generated code of the chapter) | Chapter 4 |
| `chapter05/` | `ch05_ai_eda.ipynb`, the expected output of Figure 5.9, and a copy of `Telco-Customer-Churn.csv` | Chapter 5 |
| `chapter06/` | `ch06_reference.ipynb` (workshop cells to complete) and copies of `housing.csv`, `Advertising.csv`, `taxis.csv` | Chapter 6 |
| `chapter07/` | `ch07a_classification.ipynb`, `ch07b_clustering.ipynb` (workshop cells to complete) | Chapter 7 |
| `chapter08/data/` | Input files of the Alteryx and KNIME workflows | Chapter 8 |
| `chapter09/trino-lab/` | The federation lab: Docker Compose, Trino catalogs, PostgreSQL (Chinook) and MySQL (support tickets) | Chapter 9 |
| `chapter10/` | `brightmart_setup.sql` (creates the 20-million-row BrightMart data in Databricks) and `ch10_brightmart.ipynb` | Chapter 10 |
| `chapter11/` | No files (see its README) | Chapter 11 |
| `appendixB/` | `appB_fragile_notebook.ipynb` | Appendix B |
| `datasets/` | Data dictionaries of every dataset, with sources and licences | Appendix D |
| `prompt-library/` | The 34 prompts of Appendix C, one text file each | Appendix C |

The notebooks load the public datasets (Telco, Chinook, California Housing, Advertising) from their original URL; copies of the small files are provided in the chapter folders in case a URL changes.

## Student version

The notebooks of Chapters 2, 3, 4, 6, 7 and 10 are **student versions**: the code of the chapter examples is complete, but the cells of the workshop exercises are left for you to write. Expected results are given in the *Student Workshops* guide and in the textbook.

## How to use

- **Google Colab (recommended):** in Colab, choose **File → Open notebook → GitHub**, type `KhaledTA/books`, open a notebook of the `AI-Assisted-Data-Analytics` folder, then **File → Save a copy in Drive** before editing. Or upload a notebook from this folder with **File → Upload notebook**.
- **Databricks (Chapter 10):** run `brightmart_setup.sql` once in the SQL Editor, then import `ch10_brightmart.ipynb` with **Workspace → Import**.
- **Docker (Appendix A and Chapter 9):** open a terminal in `setup/` or `chapter09/trino-lab/` and run `docker compose up -d`. Both use port 5432: run one at a time.

## Errors and questions

Found an error, cannot run a file, or need information? Write to **support@ktapublishing.com** (mention the chapter, section and file, and for code problems the error message). Confirmed corrections are listed in `ERRATA.md` in the online repository.

## Licences

The code is provided for learning with the book. Third-party datasets keep their own licences: see `datasets/data_dictionaries.md`. BrightMart, the HR files, the support tickets and the Chapter 1 files are synthetic data created for the book.
