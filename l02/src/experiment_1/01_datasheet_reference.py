#!/usr/bin/env python3
"""Generate exactly one report plot from recorded CSV data."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from common import *

fig,ax=setup('Datasheet voltage-distance reference','Distance (cm)','Output voltage (V)')
good=False
for s in SENSORS:
    x,y=xy(1,'datasheet_reference.csv',s,'distance_cm','voltage_v')
    good=line(ax,x,y,NAMES[s]) or good
finish(fig,ax,__file__,good)
