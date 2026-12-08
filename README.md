# Data Labs: Team 28

## Proposed Research Question
**Can explainable machine learning identify environmental conditions associated with respiratory-infection related emergency department attendance surges?**

OR


 **To what extent can syndromic surveillance, pathogen surveillance and historical attendance data predict acute respiratory infection (ARI) emergency department attendances?**

OR


 **How accurately can we estimate daily A&E attendances for acute respiratory infections in England using recent attendance patterns, NHS 111 calls and respiratory virus surveillance data?**

## Datasets

1. Health
Emergency Department (ED) API: 

Includes:
- Acute respiratory infections (ARI)
- Acute bronchiolitis or bronchitis
- Influenza-like illness
- COVID-19-like


2. Air pollution
DEFRA AURN official: https://uk-air.defra.gov.uk

Retrieved on Nov 2026 as R data (updated and link doesn't work anymore as of Dec 2026):
- meta_data_url = "https://uk-air.defra.gov.uk/openair/R_data/AURN_metadata.RData"
- data_url = "https://uk-air.defra.gov.uk/openair/R_data/"

The 3- to 4-character is Station ID (Site Code) from meta data:
e.g.
• MY1 = London Marylebone Road
• KC1 = London N. Kensington
• MAN3 = Manchester Piccadilly


3. Weather
Open-Meteo API:
- https://open-meteo.com/en/docs/historical-weather-api


