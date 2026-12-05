"""Aggregate demand modeling with chronological evaluation."""
import json
from pathlib import Path
from collections import defaultdict
import numpy as np
from sklearn.linear_model import Ridge
from sklearn.ensemble import RandomForestRegressor
from sklearn.metrics import mean_absolute_error,mean_squared_error
def run(root='historical'):
    root=Path(root); daily=defaultdict(int)
    for p in root.glob('2024-*.json'):
        for row in json.loads(p.read_text())['daily']:
            if row['date'].startswith('2024-'): daily[row['date']]+=row['trips']
    dates=sorted(daily); y=np.array([daily[d] for d in dates])
    from datetime import date,timedelta
    assert all(date.fromisoformat(b)-date.fromisoformat(a)==timedelta(days=1) for a,b in zip(dates,dates[1:]))
    cut=int(len(y)*.8)
    X=np.array([[y[i-1],y[i-7],np.mean(y[i-7:i]),date.fromisoformat(dates[i]).weekday()] for i in range(7,len(y))])
    target=y[7:]; split=cut-7
    models={'ridge':Ridge(alpha=10),'random_forest':RandomForestRegressor(n_estimators=100,max_depth=4,random_state=42)}
    scores={}
    for name,m in models.items():
        m.fit(X[:split],target[:split]); pred=m.predict(X[split:])
        scores[name]={'mae':mean_absolute_error(target[split:],pred),'rmse':float(np.sqrt(mean_squared_error(target[split:],pred)))}
    scores['weekly_baseline']={'mae':mean_absolute_error(y[cut:],y[cut-7:-7]),'rmse':float(np.sqrt(mean_squared_error(y[cut:],y[cut-7:-7])))}
    result={'scores':scores,'train_rows':split,'test_rows':len(y)-cut,'protocol':'fixed training, rolling one-step observed lags; small quarterly history; no causal inference'}
    (root/'ml.json').write_text(json.dumps(result,indent=2)); print(json.dumps(result))
if __name__=='__main__':run()
