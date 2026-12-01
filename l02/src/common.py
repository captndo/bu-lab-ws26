"""Shared CSV and plotting helpers. Plot definitions live in experiment scripts."""
from pathlib import Path
import csv
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt

ROOT=Path(__file__).resolve().parent
NAMES={'sharp':'Sharp PSD','maxbotix':'Maxbotix ultrasonic'}
SENSORS=tuple(NAMES)

def load(exp, filename):
    path=ROOT/f'experiment_{exp}'/'data'/filename
    with path.open(newline='') as f:
        return list(csv.DictReader(f))

def rows(exp, filename, sensor=None, **columns):
    result=[]
    for entry in load(exp, filename):
        if sensor is not None and entry.get('sensor')!=sensor: continue
        try:
            datum={key:float(entry[key]) for key in columns if entry.get(key,'').strip()}
        except ValueError:
            continue
        if len(datum)!=len(columns): continue
        result.append(datum)
    return result

def xy(exp, filename, sensor, x, y):
    samples=rows(exp,filename,sensor,**{x:1,y:1})
    if not samples: return np.array([]),np.array([])
    group={}
    for p in samples:group.setdefault(p[x],[]).append(p[y])
    xs=np.array(sorted(group))
    return xs,np.array([np.mean(group[v]) for v in xs])

def setup(title,xlabel,ylabel):
    fig,ax=plt.subplots(figsize=(7.8,4.5),layout='constrained')
    ax.set(title=title,xlabel=xlabel,ylabel=ylabel)
    ax.grid(alpha=.25)
    return fig,ax

def line(ax,x,y,label,style='-o'):
    if len(x)==0:return False
    ax.plot(x,y,style,markersize=4,label=label)
    return True

def finish(fig,ax,script_path,has_data):
    out=Path(script_path).resolve().parent/'figures'/f'{Path(script_path).stem}.png'
    if has_data:
        if ax.get_legend_handles_labels()[0]:ax.legend(fontsize=8)
    else:
        ax.text(.5,.5,'PLACEHOLDER — awaiting measurements',transform=ax.transAxes,
                ha='center',va='center',fontsize=12,color='0.5')
        ax.set_xlim(0,1);ax.set_ylim(0,1)
    fig.savefig(out,dpi=180)
    plt.close(fig)
    print(out)

def adc_voltage(adc,vref=5.,adcmax=1023):
    return np.asarray(adc)*vref/adcmax

def inverse_reference(sensor,voltage):
    x,y=xy(1,'datasheet_reference.csv',sensor,'distance_cm','voltage_v')
    if len(x)<2 or not np.all(np.diff(y)<0):
        return None
    # No extrapolation outside available reference voltage range.
    voltage=np.asarray(voltage)
    estimated=np.full(len(voltage),np.nan)
    valid=(voltage>=y.min())&(voltage<=y.max())
    estimated[valid]=np.interp(voltage[valid],y[::-1],x[::-1])
    return estimated
