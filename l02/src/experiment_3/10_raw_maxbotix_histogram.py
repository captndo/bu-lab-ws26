#!/usr/bin/env python3
"""Generate exactly one report plot from recorded CSV data."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from common import *

fig,ax=setup('Maxbotix raw ADC distribution at 40 cm','ADC count','Frequency')
good=False
vals=np.array([p['adc_raw'] for p in rows(3,'adc_timeseries.csv','maxbotix',distance_cm=1,adc_raw=1) if p['distance_cm']==40])
if len(vals):
    bins=np.arange(vals.min()-.5,vals.max()+1.5) if vals.max()-vals.min()<=100 else min(60,max(10,int(np.sqrt(len(vals)))))
    ax.hist(vals,bins=bins,edgecolor='white',linewidth=.4,label=f'n={len(vals)}, mean={vals.mean():.2f}, σ={vals.std(ddof=1):.2f}' if len(vals)>1 else f'n={len(vals)}')
    good=True
finish(fig,ax,__file__,good)
