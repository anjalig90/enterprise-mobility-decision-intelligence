from src.finance import scenario
def test_baseline():
    s=scenario(50000,25,17,100000,0,-1.2)
    assert s['modeled_operating_result']==300000
    assert s['break_even_trips']==12500
def test_nonpositive_margin():
    assert scenario(100,10,11,100,0,-1)['break_even_trips'] is None
