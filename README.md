# E-commerce Clickstream Analytics with Google BigQuery

A personal analytics project using GoogleSQL and the public GA4 e-commerce sample dataset for the Google Merchandise Store.

## Project goals

- Standardize and sessionize clickstream events.
- Analyze the journey from product views to cart additions, checkout, and purchases.
- Explore sessions and revenue by date and traffic source.

## Data source

Google's obfuscated GA4 e-commerce sample dataset, covering November 1, 2020 to January 31, 2021:

`bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

Dataset information: https://developers.google.com/analytics/bigquery/web-ecommerce-demo-dataset

## BigQuery workflow

1. `clickstream_landing.raw_events` — selected source events.
2. `clickstream_standardized.events_clean` — standardized event fields.
3. `clickstream_sessionized.session_events` — events grouped and ordered by user session.
4. `clickstream_analytics` — session funnel, daily funnel, and product performance views.

## Reporting

The daily sessions and revenue results were exported from BigQuery to CSV and charted in Google Sheets.

## Tools

- Google BigQuery Sandbox
- GoogleSQL
- Google Sheets

The dataset is obfuscated sample data for learning and portfolio use.
