# Tableau Public dashboards

The published workbook uses NYC Taxi and Limousine Commission High Volume For-Hire Vehicle aggregates for January–March 2024. The historical daily data, retrospective forecast holdout and hypothetical pricing grid each use their own data source. The workbook contains derived aggregate data.

| Tableau Public dashboard | Coverage | Screenshot |
|---|---|---|
| [Executive Performance](https://public.tableau.com/app/profile/anjali.manju.gowda/viz/EnterpriseMobilityBusinessDecisionIntelligence/ExecutivePerformance#1) | Historical daily trips, full-quarter KPIs, provider and service-date filters | [Screenshot](tableau-screenshots/executive-performance.jpg) |
| [Financial Analytics & FP&A](https://public.tableau.com/app/profile/anjali.manju.gowda/viz/EnterpriseMobilityBusinessDecisionIntelligence/FinancialAnalyticsFPA?showOnboarding=true) | Historical base fares and driver payments, weighted fare, and illustrative budget context | [Screenshot](tableau-screenshots/financial-analytics.jpg) |
| [Demand Forecasting](https://public.tableau.com/app/profile/anjali.manju.gowda/viz/EnterpriseMobilityBusinessDecisionIntelligence/DemandForecasting?showOnboarding=true) | Observed holdout demand and three retrospective baseline predictions | [Screenshot](tableau-screenshots/demand-forecasting.jpg) |
| [Pricing & Decision Support](https://public.tableau.com/app/profile/anjali.manju.gowda/viz/EnterpriseMobilityBusinessDecisionIntelligence/PricingDecisionSupport?showOnboarding=true) | Hypothetical price grid, modeled operating result, modeled trips, and demand constraint | [Screenshot](tableau-screenshots/pricing-decision-support.jpg) |
| [Data Quality & Governance](https://public.tableau.com/app/profile/anjali.manju.gowda/viz/EnterpriseMobilityBusinessDecisionIntelligence/DataQualityGovernance?showOnboarding=true) | Historical completeness checks, source-month alignment check, and provider filter | [Screenshot](tableau-screenshots/data-quality-governance.jpg) |

## Reconciliation

- **Historical coverage** — 182 daily provider aggregates reconcile to 60,303,866 trips across 91 service days. Provider codes HV0003 and HV0005 account for 44,464,058 and 15,839,808 trips, respectively. Executive date and provider filters apply to the daily chart. Summary KPIs describe the entire quarter.
- **Historical finance** — Summed fare and pay cents, divided by 100, reconcile to $1,484,629,827.00 in passenger base fares and $1,144,623,680.70 in driver payments. Weighted known fare is total base fare divided by the number of known fares, or $24.62. Fare less driver pay is a recorded fare–payment difference of $340,006,146.30. The flexible budget uses an illustrative $25 per trip assumption. The monthly volume and rate/mix bridge is in the reporting artifact.
- **Retrospective demand** — Forecast errors were recomputed over March 13–31, 2024. MAE and RMSE were 68,189.42 and 81,737.97 for the prior-day baseline, 33,487.00 and 51,300.79 for the weekly baseline, and 59,006.06 and 76,814.84 for the rolling seven-day baseline. Weekly MAE was 50.9% lower than the prior-day baseline. Predictions use observed historical lags.
- **Hypothetical pricing** — The constrained optimum among the 21 price points from −10% to +10% requires at least 45,000 modeled trips. At +9%, the model yields 45,087.71 trips and a $362,149.06 operating result versus $300,000 at baseline. The model assumes −1.2 elasticity, a $25 base fare, $17 variable cost per trip and $100,000 fixed cost. Elasticity is an assumption and the experiment remains a proposal.
- **Historical data quality** — The differences between recorded trips and known fare and driver-pay counts are both zero. All 182 aggregate rows align to their source month. These checks cover counts and date alignment in the supplied aggregates.

## Sources

- [Verified reporting artifact](https://github.com/anjalig90/enterprise-mobility-decision-intelligence/actions/runs/47462720751/artifacts/15907067798)
- [Repository decision support validation](validation/decision-results.md)
- [NYC TLC trip records and data dictionaries](https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page)
