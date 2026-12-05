import json
from pathlib import Path
import pandas as pd
from pptx import Presentation
from pptx.util import Inches
def run():
    root=Path('historical'); f=json.loads((root/'finance.json').read_text()); d=json.loads((root/'decision.json').read_text())
    monthly=pd.DataFrame(f['actual_and_labeled_budget']); scenarios=pd.DataFrame(f['scenarios'])
    daily=pd.DataFrame([dict(source_month=p.stem,**x) for p in sorted(root.glob('2024-*.json')) for x in json.loads(p.read_text())['daily']]) if list(root.glob('2024-*.json')) else pd.read_csv(root/'daily_bi.csv')
    daily.to_csv(root/'daily_bi.csv',index=False)
    forecast=pd.DataFrame({'date':d['forecast']['dates'],'actual':d['forecast']['actual'],**d['forecast']['predictions']})
    with pd.ExcelWriter(root/'management.xlsx',engine='xlsxwriter') as w:
        for name,df in [('Monthly',monthly),('Daily',daily),('Scenarios',scenarios),('Forecast',forecast)]:
            df.to_excel(w,sheet_name=name,index=False)
            ws=w.sheets[name]; ws.freeze_panes(1,0); ws.autofilter(0,0,len(df),len(df.columns)-1); ws.set_column(0,len(df.columns)-1,23)
        ws=w.sheets['Monthly']; chart=w.book.add_chart({'type':'column'});chart.add_series({'name':'Recorded trips','categories':['Monthly',1,0,len(monthly),0],'values':['Monthly',1,1,len(monthly),1]});chart.set_y_axis({'min':0,'num_format':'0,,"M"'});ws.insert_chart('A8',chart)
        ws=w.book.add_worksheet('What-if'); w.sheets['What-if']=ws
        for i,(label,value) in enumerate([('Baseline trips',50000),('Fare',25),('Variable cost',17),('Fixed cost',100000),('Price change',0),('Assumed elasticity',-1.2)]): ws.write(i,0,label);ws.write(i,1,value)
        for i,(label,formula) in enumerate([('Modeled trips','=B1*(1+B5)^B6'),('New fare','=B2*(1+B5)'),('Modeled operating result','=B7*(B8-B3)-B4'),('Break-even trips','=IF(B8>B3,B4/(B8-B3),"N/A")')],6):ws.write(i,0,label);ws.write_formula(i,1,formula)
        ws.set_column('A:A',30);ws.set_column('B:B',20)
    prs=Presentation()
    slides=[('Enterprise Mobility Decision Intelligence','Independent NYC TLC public-data case study'),('Historical scale',f"{int(monthly.trips.sum()):,} recorded trips across three complete months"),('Financial performance',f"Passenger base fares: ${monthly.base_fare.sum():,.0f}\nDriver payments: ${monthly.driver_pay.sum():,.0f}\nDifference is not profit."),('Forecast evaluation','\n'.join(f"{name}: MAE {v['mae']:,.0f} | RMSE {v['rmse']:,.0f} trips" for name,v in d['forecast']['scores'].items())+'\n19 retrospective holdout days; not a future guarantee.'),('Pricing decision support','Hypothetical elasticity and costs; constrained scenario grid.'),('Recommendations and limitations','Validate demand assumptions with randomized experiments. Monitor service quality. No internal company financial data.')]
    for title,body in slides:
        slide=prs.slides.add_slide(prs.slide_layouts[1]);slide.shapes.title.text=title;slide.placeholders[1].text=body
    prs.save(root/'executive.pptx')
if __name__=='__main__':run()
