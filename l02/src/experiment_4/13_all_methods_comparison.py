#!/usr/bin/env python3
"""Generate exactly one report plot from recorded CSV data."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from common import *

fig,ax=setup('Datasheet and all measurement methods','Distance (cm)','Equivalent output voltage (V)')
good=False
import argparse
parser=argparse.ArgumentParser()
parser.add_argument('--vref',type=float,default=5.)
parser.add_argument('--adc-max',type=int,default=1023)
args=parser.parse_args()
for s in SENSORS:
    for e,filename,col in [(1,'datasheet_reference.csv','voltage_v'),(1,'multimeter.csv','voltage_v'),(2,'oscilloscope.csv','voltage_v'),(3,'adc_raw.csv','adc_raw'),(4,'adc_filtered.csv','adc_filtered')]:
        x,y=xy(e,filename,s,'distance_cm',col)
        if e==3 and not len(x):x,y=xy(3,'adc_timeseries.csv',s,'distance_cm',col)
        if e>=3:y=adc_voltage(y,args.vref,args.adc_max)
        label='datasheet' if filename=='datasheet_reference.csv' else f'Exp. {e}'
        good=line(ax,x,y,f'{NAMES[s]} {label}','--' if label=='datasheet' else '-o') or good
finish(fig,ax,__file__,good)
