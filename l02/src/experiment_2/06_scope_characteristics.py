#!/usr/bin/env python3
"""Generate exactly one report plot from recorded CSV data."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from common import *

fig,ax=setup('Oscilloscope vs multimeter characteristics','Distance (cm)','Output voltage (V)')
good=False
for s in SENSORS:
    for e,f in [(1,'multimeter.csv'),(2,'oscilloscope.csv')]:
        x,y=xy(e,f,s,'distance_cm','voltage_v')
        good=line(ax,x,y,f'{NAMES[s]} Exp. {e}') or good
finish(fig,ax,__file__,good)
