import json
from pathlib import Path
import streamlit as st
import pandas as pd
st.set_page_config(page_title='Mobility Decision Intelligence',layout='wide')
st.title('Enterprise Mobility Decision Intelligence')
root=Path('historical')
if not (root/'finance.json').exists():
    st.info('Generate historical aggregates and finance reports before launching.'); st.stop()
f=json.loads((root/'finance.json').read_text())
d=pd.DataFrame(f['actual_and_labeled_budget']).set_index('month')
st.metric('Recorded trips',f"{d.trips.sum():,.0f}")
st.metric('Passenger base fares',f"${d.base_fare.sum():,.0f}")
st.line_chart(d[['base_fare','driver_pay']])
st.dataframe(d)
st.caption('Base fares less driver payments is not profit. Budgets and scenarios are hypothetical.')
st.subheader('Pricing scenarios')
st.dataframe(f['scenarios'])
if (root/'decision.json').exists():
    a=json.loads((root/'decision.json').read_text())
    st.subheader('Chronological forecast evaluation')
    st.line_chart(pd.DataFrame({'actual':a['forecast']['actual'],**a['forecast']['predictions']},index=a['forecast']['dates']))
    st.json(a['forecast']['scores'])
