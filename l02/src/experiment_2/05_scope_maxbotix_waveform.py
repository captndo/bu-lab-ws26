#!/usr/bin/env python3
"""Generate exactly one report plot from recorded CSV data."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from common import *

fig,ax=setup('Maxbotix oscilloscope waveform','Time (s)','Voltage (V)')
good=False
samples=rows(2,'waveforms.csv','maxbotix',distance_cm=1,time_s=1,voltage_v=1)
if samples:
    ds=sorted(set(p['distance_cm'] for p in samples)); distance=40 if 40 in ds else ds[0]
    sub=sorted((p for p in samples if p['distance_cm']==distance),key=lambda p:p['time_s'])
    ax.plot([p['time_s'] for p in sub],[p['voltage_v'] for p in sub],lw=.85,label=f'{distance:g} cm')
    good=True
finish(fig,ax,__file__,good)
