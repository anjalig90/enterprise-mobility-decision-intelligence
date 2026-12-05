import json
from pathlib import Path
from fastapi import FastAPI, HTTPException
app=FastAPI(title='Mobility Decision Intelligence')
@app.get('/health')
def health(): return {'status':'ok'}
@app.get('/reports/{name}')
def report(name:str):
    if name not in {'finance','decision'}: raise HTTPException(404)
    p=Path('historical')/(name+'.json')
    if not p.exists(): raise HTTPException(503,'Generate historical reports first')
    return json.loads(p.read_text())
