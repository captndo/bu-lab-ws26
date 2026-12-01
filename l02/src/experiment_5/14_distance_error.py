#!/usr/bin/env python3
"""Generate exactly one report plot from recorded CSV data."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from common import *

fig,ax=setup('Filtered ADC inferred distance error','Reference distance (cm)','Estimated − reference (cm)')
good=False
import argparse
parser=argparse.ArgumentParser()
parser.add_argument('--vref',type=float,default=5.)
parser.add_argument('--adc-max',type=int,default=1023)
args=parser.parse_args()
for s in SENSORS:
    x,y=xy(4,'adc_filtered.csv',s,'distance_cm','adc_filtered')
    if not len(x):continue
    inferred=inverse_reference(s,adc_voltage(y,args.vref,args.adc_max))
    if inferred is None:continue
    mask=np.isfinite(inferred)
    good=line(ax,x[mask],inferred[mask]-x[mask],NAMES[s]) or good
if good:
    ax.axhline(0,color='0.4',lw=1)
    ax.axhline(2,color='0.5',ls='--',label='±2 cm requirement')
    ax.axhline(-2,color='0.5',ls='--')
finish(fig,ax,__file__,good)
