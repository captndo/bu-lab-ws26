#!/usr/bin/env python3
"""Generate exactly one report plot from recorded CSV data."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from common import *

fig,ax=setup('Raw ADC characteristic','Distance (cm)','ADC count')
good=False
for s in SENSORS:
    x,y=xy(3,'adc_timeseries.csv',s,'distance_cm','adc_raw')
    if not len(x): x,y=xy(3,'adc_raw.csv',s,'distance_cm','adc_raw')
    good=line(ax,x,y,NAMES[s]) or good
finish(fig,ax,__file__,good)
