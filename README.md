# Multi-Transporter Shipment Patterns, Transit-Time & Operational Risk Analysis

## Project Overview

Hazardous waste does not always travel from its generator to its final destination through a single transportation company. Some shipments involve multiple transporters, with different companies handling the shipment at different stages of its journey.

This project explores that aspect of hazardous waste transportation using the US Environmental Protection Agency's (EPA) e-Manifest public dataset.

The main objective is to understand whether the number of transporters recorded against a shipment is associated with differences in transit time, rejection rates and shipment discrepancies.

Rather than treating every manifest as an isolated transaction, the analysis looks at transporter involvement as a part of the wider shipment journey.

## Business Problem

When a hazardous waste shipment involves multiple transporters, coordinating its movement can become more complex. However, having multiple transporters does not automatically mean that a shipment will take longer or encounter more problems.

This raises several operational questions:

- Do shipments involving multiple transporters take longer to reach their destination?
- How do rejection rates differ between shipments involving one transporter and those involving multiple transporters?
- Are quantity and waste-type discrepancies more common at particular transporter counts?
- Do these patterns vary across generators, states and waste categories?
- Can historical shipment patterns help forecast future multi-transporter shipment volumes?

The purpose is to identify meaningful relationships in the data and translate them into useful operational insights.

## Research Objectives

1. Measure how frequently hazardous waste manifests involve multiple recorded transporters.
2. Examine the distribution of transporter counts per manifest.
3. Calculate shipment transit time using shipped and received dates.
4. Compare transit-time patterns across different transporter counts.
5. Investigate rejection and discrepancy rates across single-transporter and multi-transporter shipments.
6. Identify variations across generators, geographical regions and waste categories.
7. Use statistical methods to investigate whether observed differences remain after accounting for available shipment characteristics.
8. Explore whether monthly multi-transporter shipment volumes can be forecast reliably.

## Dataset

**Source:** US EPA — e-Manifest Public Data Extract

Official resources:

- [EPA e-Manifest](https://www.epa.gov/e-manifest)
- [Public Data Export](https://rcrapublic.epa.gov/rcra-public-export/?outputType=CSV)
- [EPA e-Manifest Documentation](https://usepa.github.io/e-manifest/)

The project uses several related datasets, particularly:

| Dataset | Purpose |
|---|---|
| EM_MANIFEST | Shipment dates, generator details, designated facilities, status and rejection information |
| EM_TRANSPORTER | Transporter identification, transporter sequence and days in possession |
| EM_WASTE_LINE | Waste descriptions, quantities, waste codes and discrepancy information |
| EM_REJECTION | Rejection-related records and associated details |

The datasets are related through manifest tracking numbers. Their relationships must be handled carefully because one manifest can contain multiple transporter records and multiple waste-line records.

**Data scope:** The analysis will use the available public data extract. Record counts, date coverage, completeness and unique manifest counts will be validated before final results are reported.

## Technology Stack

| Technology | Purpose |
|---|---|
| SQL Server / T-SQL | Data staging, validation, multi-table joins, transporter-count calculations and analytical table creation |
| Python | Exploratory analysis and preparation of analytical datasets |
| Pandas & NumPy | Data manipulation and numerical analysis |
| SciPy | Statistical hypothesis testing |
| Statsmodels | Logistic regression and time-series analysis |
| Microsoft Excel | Operational reporting and analytical scorecards |
| Power Query | Importing and refreshing analytical outputs |
| Pivot Tables & Excel Formulas | Performance summaries, comparisons and exception indicators |
| VBA | Automating repetitive Excel reporting tasks |
| Power Automate | Optional automated notifications based on defined reporting thresholds |

## Analytical Methodology

### 1. Data Preparation and Validation

- Load the required EPA datasets into SQL Server.
- Validate manifest identifiers and duplicate records.
- Check missing values and date consistency.
- Examine the relationship between manifests, transporters and waste lines.
- Prevent record multiplication when combining one-to-many tables.
- Create separate analytical tables at the appropriate level of detail.

### 2. Multi-Transporter Analysis

Calculate the number of recorded transporter entries associated with each manifest.

Classify shipments into groups based on transporter count, such as:

- Single-transporter shipments
- Two-transporter shipments
- Three-transporter shipments
- Shipments involving four or more transporters

Examine how frequently each group occurs and how transporter involvement varies across shipment characteristics.

### 3. Transit-Time Analysis

Calculate overall shipment transit time:

**Transit Time = Received Date − Shipped Date**

Compare transit-time distributions across transporter-count groups.

Investigate differences by state, generator, waste category and shipment characteristics where the available data supports the comparison.

This measures the overall manifest journey, not the duration of each individual transporter leg.

### 4. Rejection and Discrepancy Analysis

Investigate the relationship between transporter count and:

- Manifest rejection rates.
- Quantity discrepancy rates.
- Waste-type discrepancy rates.

Compare single-transporter and multi-transporter shipments.

Use appropriate statistical tests to determine whether observed differences are statistically significant.

### 5. Statistical Analysis

Use statistical methods to move beyond simple comparisons.

Potential methods include:

- Descriptive statistics.
- Chi-square tests of independence.
- Comparison of transit-time distributions.
- Logistic regression for rejection and discrepancy outcomes.
- Multivariate analysis to account for available shipment characteristics.

The analysis will distinguish between statistical associations and causal relationships.

### 6. Time-Series Analysis and Forecasting

Aggregate historical shipment records into monthly time series.

Investigate:

- Changes in multi-transporter shipment volumes.
- Monthly and seasonal patterns.
- Changes in the proportion of multi-transporter shipments.
- Potential future shipment volumes.

Use seasonal decomposition and SARIMAX only if the historical data has sufficient coverage and a forecasting model performs better than an appropriate baseline.

### 7. Excel Reporting and Automation

Prepare an Excel-based reporting solution containing:

- Transporter-count summaries.
- Transit-time comparisons.
- Rejection and discrepancy scorecards.
- Generator and geographical breakdowns.
- Monthly shipment trends.
- Forecast outputs, if validated.
- Exception indicators for unusual changes in shipment patterns.

Power Query and VBA will support repeatable data refresh and report preparation. Power Automate may be used for notifications when defined operational thresholds are exceeded.

## Expected Business Value

The analysis aims to provide a clearer understanding of how transporter involvement relates to hazardous waste shipment performance.

Potential applications include:

- Identifying shipment categories with longer transit times.
- Understanding how multi-transporter shipments are distributed geographically.
- Comparing shipment outcomes across transporter-count groups.
- Highlighting unusual rejection or discrepancy patterns.
- Supporting workload planning through historical shipment-volume analysis.
- Providing repeatable operational reporting for shipment monitoring.

These are potential decision-support applications, not claims of proven cost savings or improved environmental compliance.

## Important Limitations

- Multiple transporter records indicate multiple recorded transporters, not necessarily independently verified physical handoffs.
- The available data does not establish the exact duration of every individual transporter leg.
- Rejection and discrepancy associations do not establish which party was responsible.
- Differences between transporter-count groups may be influenced by other factors, including waste category, shipment characteristics and geography.
- The public dataset does not provide actual transporter capacity or facility capacity.
- Forecasting performance will depend on historical data quality, time-series characteristics and out-of-sample validation.

## Project Status

**Status: In Progress**

The project will be developed in stages, beginning with data validation and SQL-based analytical modelling, followed by statistical investigation, forecasting feasibility assessment and Excel reporting automation.

Final findings and model performance will be documented after the analysis has been completed.

---

**Project Focus:** Operations Analytics | Supply Chain & Transportation | Environmental Services

**Primary Research Theme:** Understanding the relationship between transporter involvement, shipment transit time and operational quality in hazardous waste transportation.
