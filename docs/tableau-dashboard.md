# Tableau Public dashboard specification
Use daily_bi.csv and management.xlsx from the verified reporting artifact: https://github.com/anjalig90/enterprise-mobility-decision-intelligence/actions/runs/47462720751/artifacts/15907067798
Only aggregated data; no raw trips. Review public sharing terms before publishing.
## Calculated fields
- Recorded Trips: SUM([trips])
- Passenger Base Fare: SUM([base_fare_cents])/100
- Driver Payments: SUM([driver_pay_cents])/100
- Average Known Fare: IF SUM([fare_count]) > 0 THEN SUM([base_fare_cents])/100/SUM([fare_count]) END
- Fare Less Driver Pay: (SUM([base_fare_cents])-SUM([driver_pay_cents]))/100 (not profit)
## Dashboard layouts
1. Executive: KPI cards, daily trip trend, provider comparison, date and provider filters.
2. Financial: fare and pay trend, monthly variance bridge using Monthly sheet, hypothetical flexible budget separately labeled.
3. Demand: Forecast sheet, actual versus three baseline predictions; fixed holdout dates.
4. Pricing: Scenarios sheet, price change versus modeled operating result and modeled trips. Clearly hypothetical.
5. Quality: fare_count and pay_count versus trips, missing counts, source month versus service date.
Use separate data sources for different grains; do not physically join monthly, daily and scenario tables. Apply filters only to relevant sheets. Use provider codes until official mapping verified. No geographic maps without zone-level extract. No customer profiling.
## Acceptance
Reconcile full quarter trips to 60,303,866; verify weighted fare and date filters; check scenario labels; publish only aggregated extracts. Native workbook creation and publication not yet performed.
