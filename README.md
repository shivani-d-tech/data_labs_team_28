# Data Labs Team 28: Predicting Acute Respiratory Emergency Department Attendances in England

## Research Question
How accurately can we estimate daily A&E attendances for acute respiratory infections (ARI) in England using recent attendance patterns, NHS 111 calls and respiratory virus surveillance data?

## Overview

Respiratory infections place significant pressure on NHS emergency departments, particularly during seasonal surges. This project develops and evaluates machine learning models to estimate daily ARI emergency department attendances using a combination of:

* Historical ARI attendance patterns
* NHS 111 syndromic surveillance data
* Respiratory virus surveillance data
* Environmental and meteorological variables

## Data Sources

### UKHSA APIs

UKHSA surveillance data was used to provide both the target variable and key respiratory disease indicators.

**Emergency Department Syndromic Surveillance System (EDSSS)**
* Acute Respiratory Infections (ARI) emergency department attendances (target variable)
* Influenza-like Illness (ILI) emergency department attendances
* Acute Bronchiolitis or Bronchitis emergency department attendances
* COVID-19-like emergency department attendances

**Respiratory Virus Surveillance**
* Respiratory Syncytial Virus (RSV) positivity
* Influenza positivity
* Rhinovirus positivity
* COVID-19 activity

**Syndromic Surveillance**
* NHS 111 Acute Respiratory Infection call volumes

**Source:**
https://ukhsa-dashboard.data.gov.uk/access-our-data

### DEFRA Automatic Urban and Rural Network AURN

Air quality monitoring data:
* NO2
* PM2.5
* O3

**Source:**
DEFRA AURN official: https://uk-air.defra.gov.uk

Retrieved on Nov 2026 as R data (updated and link doesn't work anymore as of Dec 2026):
- meta_data_url = "https://uk-air.defra.gov.uk/openair/R_data/AURN_metadata.RData"
- data_url = "https://uk-air.defra.gov.uk/openair/R_data/"

### Open-Meteo Historical Weather API

Meteorological data:
* Temperature
* Precipitation

**Source:**
https://open-meteo.com/en/docs/historical-weather-api

### UK Government Bank Holiday

Calendar data used to identify public holidays.
* Bank holiday dates
* Derived bank holiday indicator

**Source:**
https://www.api.gov.uk/gds/bank-holidays/

## Feature Engineering
Features included:
* Attendance lag variables (1, 7, 14 and 28 days)
* Rolling averages of attendances
* NHS 111 lag variables
* Respiratory virus surveillance indicators
* Calendar effects (day of week, bank holidays)

## Results
The final Ridge Regression model achieved the strongest overall performance.

Key findings:
* Yesterday's attendances and the 7-day average were the 2 strongest predictors of next-day demand.
* Adding NHS 111 calls, virus positivity, weather, pollution or bank holidays did not improve errors
* Ridge Regression (MAE 19.4) outperformed Random Forest (21.3) and Gradient Boosting (21.0), with same inputs.

## AI Declaration

AI tools (ChatGPT, CoPilot, and Claude) were used throughout this project to support coding, analysis, interpretation, and documentation. All outputs were reviewed and validated by the authors.

## Disclaimer

This project was conducted for research and educational purposes. Results should not be interpreted as operational NHS forecasting outputs without further validation and deployment considerations.
