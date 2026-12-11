# ✈️ Airline Delay Analytics Using Big Data Technologies

## 📌 Project Overview

Airline Delay Analytics is a Big Data project that analyzes historical US airline flight data to identify flight delay patterns, understand the major causes of delays, and evaluate airline operational performance.

The project uses **Apache Hadoop and Apache Hive** to store and process large-scale flight datasets and **R with ggplot2** to generate meaningful visualizations.

The main goal is to transform raw flight data into useful insights that help understand airline delays and operational efficiency.

---

## 🎯 Project Objectives

- Analyze historical airline flight data using Big Data technologies.
- Identify the major causes of flight delays.
- Analyze monthly and yearly flight performance.
- Understand airline delay patterns and trends.
- Examine the contribution of different delay categories.
- Generate graphical representations of analytical results.

---

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Apache Hadoop | Distributed data storage and processing |
| HDFS | Store large-scale flight datasets |
| Apache Hive | Query and analyze data using HiveQL |
| Hortonworks Sandbox | Hadoop environment |
| R Programming | Data analysis and visualization |
| RStudio | Execute R scripts |
| ggplot2 | Create analytical visualizations |
| VirtualBox | Run Hortonworks Sandbox |
| PowerShell | Manage project files |

---

## 🏗️ Project Architecture

The project follows a data processing and visualization workflow:

```text
        Raw Airline Dataset
                 |
                 v
          Hadoop HDFS
                 |
                 v
          Apache Hive
                 |
                 v
          HiveQL Queries
                 |
                 v
       Aggregated Results
                 |
                 v
          CSV / TXT Files
                 |
                 v
          R Programming
                 |
                 v
          ggplot2 Library
                 |
                 v
       Data Visualizations
                 |
                 v
       Analytical Insights
```

---

## 📊 Analysis Performed

The project focuses on the following analytical areas:

1. **Airline Delay Analysis** – Analyze flight delay information and operational performance.
2. **Monthly Delay Analysis** – Examine flight delay patterns across different months.
3. **Yearly Flight Analysis** – Analyze flight activity across years.
4. **Delay Cause Analysis** – Identify the contribution of different delay categories.
5. **Flight Performance Visualization** – Present analytical findings through graphical representations.

Additional visualizations are organized in the `results/` directory.

---

## 📈 Key Results: Flight Delay Cause Analysis

One of the major analyses was performed using Apache Hive by aggregating total delay minutes across four delay categories. The query excluded cancelled and diverted flights.

| Delay Cause | Total Delay Minutes |
|---|---:|
| Carrier | 72,143,742 |
| NAS (National Airspace System) | 44,111,666 |
| Weather | 13,304,587 |
| Security | 332,730 |

### Key Findings

- Carrier-related delays contribute the highest number of delay minutes.
- NAS delays are the second-largest contributor.
- Weather-related delays account for a smaller proportion.
- Security-related delays contribute the least.

> **Major Insight:** Carrier and NAS delays together account for approximately **89.5%** of the total delay minutes in this analysis.

---

## 📊 Visualizations

The R script (`R_Scripts/airline_analysis_v1.R`) generates seven charts from the Hive query results:

| Chart | Type | Description |
|---|---|---|
| 01_year_wise_flight_volume | Bar chart | Total flights per year (2024 vs 2025) |
| 02_monthly_flight_trends | Line chart | Monthly flight volume comparison across years |
| 03_airline_delay_percentage | Horizontal bar | Delay percentage per airline, sorted ascending |
| 04_average_arrival_delay | Horizontal bar | Average arrival delay in minutes per airline |
| 05_monthly_delay_percentage | Line chart | Monthly delay percentage trend across years |
| 06_flight_delay_causes | Horizontal bar | Total delay minutes by cause |
| 07_overall_delay_distribution | Pie chart | Share of delayed vs on-time flights |

All charts are saved as high-resolution PNG files (300 DPI) in the `results/` directory.

---

## 📁 Project Structure

```text
Airline_BigData_Project/
│
├── Dataset/
│   └── Raw airline dataset (24 monthly CSV files, 2024–2025)
│
├── R_Scripts/
│   └── airline_analysis_v1.R        ← Visualization script (7 charts)
│
├── results/
│   ├── 01_year_wise_flight_volume.png
│   ├── 02_monthly_flight_trends.png
│   ├── 03_airline_delay_percentage.png
│   ├── 04_average_arrival_delay.png
│   ├── 05_monthly_delay_percentage.png
│   ├── 06_flight_delay_causes.png
│   └── 07_overall_delay_distribution.png
│
├── SQL_Queries/
│   ├── yearly_flights.sql           ← Year-wise flight count
│   ├── monthly_flights.sql          ← Month-wise flight count
│   ├── airline_delay.sql            ← Per-airline delay percentage
│   ├── monthly_delay.sql            ← Monthly delay trend
│   └── delay_causes.sql             ← Delay minutes by cause
│
├── Airline_Big_Data_Project_Step_by_Step.docx
├── Airline_Hive_Analysis_Commands_Only.docx
└── README.md
```

---

## ⚙️ How to Run the Project

### Prerequisites

- Oracle VirtualBox
- Hortonworks Sandbox
- Apache Hadoop and HDFS
- Apache Hive
- R (v4.0+) and RStudio
- Required R packages: `ggplot2`, `dplyr`, `readr`, `tidyr`, `scales`

### Execution Steps

**Step 1: Start Hadoop Environment**  
Launch Hortonworks Sandbox through VirtualBox.

#### VirtualBox Setup Commands

Start the Hortonworks Sandbox VM headlessly from the command line:

```bash
# Start the Sandbox VM (headless mode)
VBoxManage startvm "Hortonworks Sandbox" --type headless

# Check the VM status
VBoxManage showvminfo "Hortonworks Sandbox" | grep -i state

# List all registered VMs
VBoxManage list vms

# List currently running VMs
VBoxManage list runningvms

# Pause the VM
VBoxManage controlvm "Hortonworks Sandbox" pause

# Resume a paused VM
VBoxManage controlvm "Hortonworks Sandbox" resume

# Save the VM state (hibernate)
VBoxManage controlvm "Hortonworks Sandbox" savestate

# Power off the VM gracefully
VBoxManage controlvm "Hortonworks Sandbox" acpipowerbutton

# Force power off
VBoxManage controlvm "Hortonworks Sandbox" poweroff

# Take a snapshot before making changes
VBoxManage snapshot "Hortonworks Sandbox" take "clean-state" --description "Before airline project"

# Restore to a snapshot
VBoxManage snapshot "Hortonworks Sandbox" restore "clean-state"

# List snapshots
VBoxManage snapshot "Hortonworks Sandbox" list

# Configure port forwarding (host 2222 → guest 22 for SSH)
VBoxManage modifyvm "Hortonworks Sandbox" --natpf1 "ssh,tcp,,2222,,22"

# Configure port forwarding for Ambari web UI (host 8080 → guest 8080)
VBoxManage modifyvm "Hortonworks Sandbox" --natpf1 "ambari,tcp,,8080,,8080"

# SSH into the sandbox once running
ssh root@127.0.0.1 -p 2222
```

> **Note:** Replace `"Hortonworks Sandbox"` with the exact VM name shown in `VBoxManage list vms` on your machine. Default Hortonworks Sandbox credentials are `root` / `hadoop`.

**Step 2: Load Dataset**  
Upload the airline dataset into Hadoop Distributed File System (HDFS).

```bash
hdfs dfs -mkdir -p /user/hive/warehouse/airline_db
hdfs dfs -put *.csv /user/hive/warehouse/airline_db/
```

**Step 3: Create Hive Database**  
Create the database and external table required for airline data analysis.

```sql
CREATE DATABASE IF NOT EXISTS airline_db;
USE airline_db;
```

**Step 4: Execute HiveQL Queries**  
Run the SQL scripts available in the `SQL_Queries/` directory to perform analytical operations.

```bash
hive -f SQL_Queries/yearly_flights.sql
hive -f SQL_Queries/monthly_flights.sql
hive -f SQL_Queries/airline_delay.sql
hive -f SQL_Queries/monthly_delay.sql
hive -f SQL_Queries/delay_causes.sql
```

**Step 5: Export Results**  
Export the aggregated Hive query results into CSV or TSV files and save them in the `Results/` directory.

**Step 6: Generate Visualizations**  
Open `R_Scripts/airline_analysis_v1.R` in RStudio, update the `results_path` variable to point to your local Results directory, and run the script.

```r
results_path <- "path/to/your/Results"
```

**Step 7: Analyze Findings**  
Review the generated charts in the `results/` directory and interpret the airline delay patterns.

---

## 🖼️ Output — Visualizations

The following charts were generated by the R script using ggplot2 from Hive query results.

---

### Chart 1 — Year-wise US Airline Flight Volume

![Year-wise Flight Volume](results/01_year_wise_flight_volume.png)

> Bar chart comparing the total number of flights operated in 2024 and 2025. Provides a high-level view of year-over-year flight activity.

---

### Chart 2 — Monthly Flight Trends

![Monthly Flight Trends](results/02_monthly_flight_trends.png)

> Line chart showing month-by-month flight volume for 2024 and 2025. Reveals seasonal peaks and troughs in airline operations across the year.

---

### Chart 3 — Airline-wise Arrival Delay Percentage

![Airline Delay Percentage](results/03_airline_delay_percentage.png)

> Horizontal bar chart ranking each airline by the percentage of flights delayed 15 minutes or more on arrival. Sorted ascending to highlight the worst performers.

---

### Chart 4 — Average Arrival Delay by Airline

![Average Arrival Delay](results/04_average_arrival_delay.png)

> Horizontal bar chart showing the average arrival delay in minutes per airline. Complements Chart 3 by measuring delay severity, not just frequency.

---

### Chart 5 — Monthly Arrival Delay Percentage

![Monthly Delay Percentage](results/05_monthly_delay_percentage.png)

> Line chart tracking the percentage of delayed flights month-by-month for 2024 and 2025. Identifies which months are most delay-prone.

---

### Chart 6 — Major Causes of Flight Delays

![Flight Delay Causes](results/06_flight_delay_causes.png)

> Horizontal bar chart showing total recorded delay minutes broken down by cause: Carrier, National Airspace System (NAS), Weather, and Security.

| Delay Cause | Total Delay Minutes | Share |
|---|---:|---:|
| Carrier | 72,143,742 | ~55.5% |
| NAS | 44,111,666 | ~34.0% |
| Weather | 13,304,587 | ~10.2% |
| Security | 332,730 | ~0.3% |

---

### Chart 7 — Overall Arrival Delay Distribution

![Overall Delay Distribution](results/07_overall_delay_distribution.png)

> Pie chart showing the proportion of all flights that were delayed by 15 or more minutes versus those that arrived on time across the full 2024–2025 dataset.

---

## 📚 Data Source

The project uses historical US domestic airline on-time performance data covering **2024 and 2025** (24 monthly CSV files, ~14 million rows, 33 columns).

- **Source:** [Bureau of Transportation Statistics (BTS)](https://www.transtats.bts.gov/)
- **Dataset size:** ~2,456 MB
- **Total rows:** 14,080,700
- **Key columns used:** `ARR_DEL15`, `ARR_DELAY_NEW`, `CARRIER_DELAY`, `WEATHER_DELAY`, `NAS_DELAY`, `SECURITY_DELAY`, `CANCELLED`, `DIVERTED`

---

## 🚀 Future Enhancements

- Develop an interactive airline analytics dashboard.
- Incorporate predictive models for flight delay forecasting.
- Compare airline operational performance across carriers.
- Analyze airport-specific delay patterns.
- Provide scheduling insights to support airline planning.

---

## 👩‍💻 Author

**Priyanka Jakkampudi**  
Big Data Analytics Project

---

*This project demonstrates the application of distributed data storage, large-scale data processing, SQL-based analytics, and data visualization using Big Data technologies.*
