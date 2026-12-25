# Power BI REST API Connector Project

Self-study project: loading data from REST APIs into Power BI with Power Query (M).

## What it does
1. Public API (no authentication): National Bank of Poland exchange rates
   (https://api.nbp.pl) loaded with Web.Contents and Json.Document.
2. Token authentication: GitHub API called with a read-only fine-grained
   personal access token sent as a Bearer header, passed through a Power Query
   parameter. Only public repositories are kept in this published file.

## Skills practised
REST API, JSON parsing, Power Query (M), Web.Contents, API authentication
(bearer token), Power Query parameters, Power BI visualisation

## Files
- powerbi-rest-api-connector.pbix: the report
- nbp_exchange_rates.pq, github_repos.pq: the Power Query code
- screenshots/: the dashboard

## How to use
Open the .pbix in Power BI Desktop. For the GitHub query, create your own
read-only token and set it as the GitApiToken parameter value.
Never commit tokens.

## Data sources
National Bank of Poland public API; GitHub REST API
