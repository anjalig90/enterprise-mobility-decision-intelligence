import json,math,statistics as s
from pathlib import Path
from collections import defaultdict
from src.finance import scenario
def run(root='historical'):
    daily=defaultdict(int)
    for p in Path(root).glob('2024-*.json'):
        for x in json.loads(p.read_text())['daily']:
            if x['date'].startswith('2024-'): daily[x['date']]+=x['trips']
    dates=sorted(daily); y=[daily[d] for d in dates]
    if len(y)<28: raise ValueError('Insufficient history')
    cut=int(len(y)*.8); actual=y[cut:]
    forecasts={'naive':[y[i-1] for i in range(cut,len(y))],'weekly':[y[i-7] for i in range(cut,len(y))],'rolling7':[s.mean(y[i-7:i]) for i in range(cut,len(y))]}
    scores={k:{'mae':s.mean(abs(a-b) for a,b in zip(actual,v)),'rmse':math.sqrt(s.mean((a-b)**2 for a,b in zip(actual,v)))} for k,v in forecasts.items()}
    candidates=[dict(price_change=i/100,**scenario(50000,25,17,100000,i/100,-1.2)) for i in range(-10,11)]
    feasible=[x for x in candidates if x['modeled_trips']>=45000]
    result={'forecast':{'protocol':'rolling one-step chronological holdout, observed prior days','dates':dates[cut:],'actual':actual,'predictions':forecasts,'scores':scores},'modeled_price_optimum':max(feasible,key=lambda x:x['modeled_operating_result']),'experiment_design':{'baseline':.1,'target':.12,'alpha':.05,'power':.8,'approx_n_per_arm':math.ceil((1.96*math.sqrt(2*.11*.89)+.842*math.sqrt(.1*.9+.12*.88))**2/.02**2),'status':'proposed, not executed'}}
    Path(root,'decision.json').write_text(json.dumps(result,indent=2)); print(json.dumps(result))
if __name__=='__main__': run()
