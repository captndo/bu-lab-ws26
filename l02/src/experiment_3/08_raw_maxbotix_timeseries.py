#!/usr/bin/env python3
"""Generate exactly one report plot from recorded CSV data."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from common import *

fig,ax=setup('Maxbotix raw ADC time series at 40 cm','Time (s)','ADC count')
good=False
samples=sorted((p for p in rows(3,'adc_timeseries.csv','maxbotix',distance_cm=1,time_s=1,adc_raw=1) if p['distance_cm']==40),key=lambda p:p['time_s'])
if samples:
    ax.plot([p['time_s'] for p in samples],[p['adc_raw'] for p in samples],lw=.8,label=f'n={len(samples)}')
    good=True
finish(fig,ax,__file__,good)
