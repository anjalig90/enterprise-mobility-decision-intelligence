"""Actual historical aggregates and explicitly hypothetical financial scenarios."""
import json,argparse
from pathlib import Path
def scenario(trips,fare,variable,fixed,price_change,elasticity):
    if trips<0 or fare<=0 or variable<0 or fixed<0 or price_change<=-1: raise ValueError('Invalid assumptions')
    new_fare=fare*(1+price_change)
    demand=trips*(1+price_change)**elasticity
    margin=new_fare-variable
    return dict(modeled_trips=demand,modeled_fare=new_fare,modeled_revenue=demand*new_fare,modeled_contribution=demand*margin,modeled_operating_result=demand*margin-fixed,break_even_trips=fixed/margin if margin>0 else None)
def report(root):
    results=[]
    for p in sorted(Path(root).glob('2024-*.json')):
        d=json.loads(p.read_text()); rows=d['daily']; n=sum(x['trips'] for x in rows); assert n==d['source_rows']
        fare=sum(x['base_fare_cents'] for x in rows)/100; pay=sum(x['driver_pay_cents'] for x in rows)/100
        results.append(dict(month=d['month'],trips=n,base_fare=fare,driver_pay=pay,fare_less_pay=round(fare-pay,2),average_fare=fare/sum(x['fare_count'] for x in rows),average_pay=pay/sum(x['pay_count'] for x in rows)))
    if not results: raise ValueError('No historical aggregates')
    for i,x in enumerate(results):
        if i:
            prev=results[i-1]; x['fare_change']=x['base_fare']-prev['base_fare']; x['volume_effect']=(x['trips']-prev['trips'])*prev['base_fare']/prev['trips']; x['rate_mix_effect']=x['fare_change']-x['volume_effect']
        budget=x['trips']*25
        x['illustrative_flexible_fare_budget']=budget; x['illustrative_budget_variance']=x['base_fare']-budget
    return {'actual_and_labeled_budget':results,'scenario_assumptions':{'trips':50000,'fare':25,'variable':17,'fixed':100000,'elasticity':-1.2},'scenarios':[dict(price_change=p,**scenario(50000,25,17,100000,p,-1.2)) for p in [-.1,-.05,0,.05,.1]]}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--root',default='historical');a=p.parse_args()
    result=report(a.root);Path(a.root,'finance.json').write_text(json.dumps(result,indent=2));print(json.dumps(result,indent=2))
