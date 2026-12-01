#!/usr/bin/env python3
"""Generate exactly one report plot from recorded CSV data."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from common import *

fig,ax=setup('Multimeter − datasheet voltage','Distance (cm)','Voltage deviation (V)')
good=False
for s in SENSORS:
    x,y=xy(1,'multimeter.csv',s,'distance_cm','voltage_v')
    xr,yr=xy(1,'datasheet_reference.csv',s,'distance_cm','voltage_v')
    if len(x)==0 or len(xr)<2:continue
    valid=(x>=xr.min())&(x<=xr.max())
    good=line(ax,x[valid],y[valid]-np.interp(x[valid],xr,yr),NAMES[s]) or good
if good: ax.axhline(0,color='0.4',lw=1)
finish(fig,ax,__file__,good)
