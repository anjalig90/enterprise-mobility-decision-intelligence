import json
from pathlib import Path
import streamlit as st
import pandas as pd
st.set_page_config(page_title='Mobility Decision Intelligence',layout='wide')
st.title('Enterprise Mobility Decision Intelligence')
st.caption('Independent NYC TLC public-data case study | Q1 2024 | No company affiliation')
root=Path('historical')
if not (root/'finance.json').exists():
    st.info('Generate historical aggregates and finance reports before launching.'); st.stop()
f=json.loads((root/'finance.json').read_text())
d=pd.DataFrame(f['actual_and_labeled_budget']).set_index('month')
raw=pd.read_csv(root/'daily_bi.csv',dtype={'source_month':str,'date':str,'provider':str}) if (root/'daily_bi.csv').exists() else pd.DataFrame([dict(source_month=p.stem,**x) for p in sorted(root.glob('2024-*.json')) for x in json.loads(p.read_text())['daily']])
if raw.empty: st.error('Daily aggregates unavailable'); st.stop()
months=st.sidebar.multiselect('Source month',sorted(raw.source_month.unique()),default=sorted(raw.source_month.unique()))
providers=st.sidebar.multiselect('Provider license',sorted(raw.provider.unique()),default=sorted(raw.provider.unique()))
v=raw[raw.source_month.isin(months)&raw.provider.isin(providers)].copy()
v['base_fare']=v.base_fare_cents/100; v['driver_pay']=v.driver_pay_cents/100
page=st.sidebar.radio('Dashboard',['Executive','Financial performance','Provider comparison','Daily operations','Budget variance','Pricing simulator','Forecast evaluation','Experiment design','Data quality','Methodology'])
st.caption('Filters apply to executive, financial, provider, operations and quality pages. Budget, forecast and experiment pages retain their documented full-quarter scope.')
if page=='Executive':
    a,b,c=st.columns(3); a.metric('Recorded trips',f'{v.trips.sum():,}'); b.metric('Passenger base fares',f'${v.base_fare.sum():,.0f}'); c.metric('Driver payments',f'${v.driver_pay.sum():,.0f}')
    st.bar_chart(v.groupby('source_month').trips.sum())
elif page=='Financial performance':
    st.line_chart(v.groupby('date')[['base_fare','driver_pay']].sum())
    st.dataframe(v.groupby('source_month')[['trips','base_fare','driver_pay']].sum())
    st.caption('Passenger fares less driver payments is not corporate profit.')
elif page=='Provider comparison':
    g=v.groupby('provider')[['trips','base_fare','driver_pay','fare_count']].sum()
    g['average_known_fare']=g.base_fare/g.fare_count.replace(0,float('nan'))
    st.bar_chart(g.trips); st.dataframe(g)
elif page=='Daily operations':
    st.line_chart(v.groupby('date').trips.sum())
    st.dataframe(v.groupby('date').trips.sum().rename('recorded_trips'))
    st.caption('Recorded trips are not total demand, capacity or driver utilization.')
elif page=='Budget variance':
    st.caption('Illustrative flexible budget: $25 per recorded trip; not a company budget.')
    st.dataframe(d); st.bar_chart(d[['illustrative_budget_variance']])
elif page=='Pricing simulator':
    st.caption('Hypothetical costs and elasticity; not an actual pricing recommendation.')
    price=st.slider('Price change (%)',-30,30,0)/100
    elasticity=st.slider('Assumed elasticity',-3.0,0.0,-1.2)
    cost=st.number_input('Assumed variable cost',min_value=0.0,value=17.0)
    fixed=st.number_input('Assumed fixed cost',min_value=0.0,value=100000.0)
    trips=50000*(1+price)**elasticity; fare=25*(1+price); margin=fare-cost
    a,b,c=st.columns(3); a.metric('Modeled trips',f'{trips:,.0f}'); b.metric('Modeled operating result',f'${trips*margin-fixed:,.0f}'); c.metric('Break-even trips',f'{fixed/margin:,.0f}' if margin>0 else 'Not achievable')
    st.dataframe(f['scenarios'])
elif page in ('Forecast evaluation','Experiment design'):
    if not (root/'decision.json').exists(): st.info('Decision report unavailable')
    else:
        a=json.loads((root/'decision.json').read_text())
        if page=='Forecast evaluation':
            st.line_chart(pd.DataFrame({'actual':a['forecast']['actual'],**a['forecast']['predictions']},index=a['forecast']['dates']))
            st.dataframe(pd.DataFrame(a['forecast']['scores']).T)
            if (root/'ml.json').exists(): st.dataframe(pd.DataFrame(json.loads((root/'ml.json').read_text())['scores']).T)
            st.caption('Retrospective one-step holdout; not a future guarantee.')
        else: st.json(a['experiment_design']); st.caption('Proposed experiment only; no observed treatment effects.')
elif page=='Data quality':
    st.metric('Missing fare values',int((v.trips-v.fare_count).sum()))
    st.metric('Missing payment values',int((v.trips-v.pay_count).sum()))
    st.dataframe(v.groupby('source_month')[['trips','fare_count','pay_count']].sum())
else:
    st.markdown('Source: [NYC TLC](https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page). Aggregated records only. No reidentification, actual corporate profit, retention or causal elasticity claims.')
st.download_button('Download filtered aggregate CSV',v.to_csv(index=False),'filtered_aggregate.csv','text/csv')
