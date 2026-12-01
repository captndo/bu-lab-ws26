#import "../../shared/template.typ": *



#show: lab-report.with(

  title: "Characterization and Comparison of Ultrasonic and PSD-based distance sensors",

  lab-id: "Lab N2",

  course: "BUL — WS26",

  authors: (

    (name: "Hesandi Samarathunga", id: "2756611"),

    (name: "Stilian Dimitrov", id: "2914332"),

  ),

  instructor: "Prof. Dr. Rasmus Rettig",

  date: "2026-11-20",

)



= Introduction

In lab1 we looked at ToF distance measurement using an ultrasound sensor and derrived its characteristic curve and suitable measurement range (50 - 200). In this lab session we will be comparing ultrasonic ToF with PSD-based distance measurement. to this end we will 

#note([*TODO*: brief summary Lab1 findings, introduce PSD sensor and principle, summarize session objectives])

= Required Materials

#table(

  columns: (35%, 65%),

  inset: 5pt, stroke: 0.4pt + rgb("D4DEE6"), align: left,

  table.header([*Equipment*], [*Purpose*]),

  [Arduino Nano and breadboard], [Supply and electrical connections for both sensors.],

  [MaxBotix MB1360 sensor], [Ultrasonic distance measurement with an analog voltage output.],

  [Sharp GP2Y0A21YK0F sensor], [IR/PSD distance measurement with an analog voltage output.],

  [Mini-USB cable and connecting leads], [Power supply and connections between the components.],

  [Multimeter], [Measurement of the sensor's DC output voltage.],

  [Oscilloscope and probes], [Observation of the sensor output voltage over time.],

  [Cardboard box], [Reflecting target.],

  [Tripod and sensor mount], [Support and positioning of the sensor.],

  [Ruler of at least 1 m], [Reference for positioning the target.],

  [Laptop with Arduino IDE and Python environment], [Programming the Arduino, acquiring serial data, and analyzing measurements.],

)

= Experiment 1 - Sensor Setup, Characteristic Curves, Multimeter Measurements

== Objective

#note([*TODO*: State the objective of the multimeter characterization and comparison of both sensors.])

== Setup

#note([*TODO*: Describe the planned connections, including the Arduino's common 5 V supply and GND for both sensors. Add the electrical circuit diagram and define the reference points used to measure distance.])

#note([*TODO*: Photos of your setup with annotations for the connections and the full view on sensors, object, and the measurement range ])

#note([*RECORD IN LAB*: Actual sensor and instrument models, supply voltage, multimeter settings, and any changes to the planned setup.])

== Procedure

#note([*TODO*: List and justify the selected measurement distances for both sensors.])

- Connect the sensor lines as indicated (Supply Voltage, GND, Analog Sensor Output)

- Put a square object in front of the sensors and vary the distance between the sensor front and the object for a range from 20 cm to 80 cm.

- Measure the output voltage of each sensor at a minimum of 10 different distances between 20 cm and 80 cm. Select the measurement points so that the relevant features of the sensor characteristic, including nonlinear regions, are adequately represented. Use the same measurement distances for both sensors.

- Compare your results with your results in the first lab and the sensors datasheet

== Expectations

#note([*TODO*: Describe the datasheet-based characteristic of each sensor and insert the expected voltage-versus-distance curves, with applicable ranges and assumptions.])

#figure(image("experiment_1/figures/01_datasheet_reference.png", width: 95%), caption: [Expected output voltage versus distance for each sensor.])

== Results

=== Multimeter readings

#note([*TODO*: Table of reference distance and measured output voltage for each sensor, with units.])

=== Characteristic curves

#note([*TODO*: Measured voltage-versus-distance curves for both sensors, with datasheet expectations for comparison.])

#figure(image("experiment_1/figures/02_multimeter_characteristics.png", width: 95%), caption: [Measured output voltage versus distance and datasheet reference.])

== Assessment

#note([*TODO*: Compare the measured characteristics with the characteristics given in the

sensor datasheets. State whether the deviation is expressed as an output-voltage difference or

a distance error. Explain the method used to calculate it. Quantify the maximum deviation

observed for each sensor.])

#figure(image("experiment_1/figures/03_multimeter_deviation.png", width: 95%), caption: [Measured minus datasheet voltage versus distance.])

#note([*TODO*: Compare the ultrasonic sensor measurements with the relevant results of Lab N1.])



= Experiment 2 - Characteristic Curve, Oscilloscope Measurements

== Objective

#note([*TODO*: State the objective of examining temporal behavior and measuring both characteristic curves with the oscilloscope.])

== Setup

#note([*TODO*: Describe the planned oscilloscope connections and grounding.])

#note([*TODO*: Photos of your setup with annotations for the connections and the full view on sensors, object,

and the measurement range])

#note([*RECORD IN LAB*: Probe attenuation, coupling, vertical scale, time base, trigger settings, acquisition mode, and measurement-window duration for the saved captures.])

== Procedure

#note([*TODO*: Document and justify the chosen oscilloscope voltage measurement method for each sensor after observing its waveform.])

1. Calibrate the oscilloscope probes

2. Connect the oscilloscope to the analog output of each sensor and observe the output voltage as a function of time.

3. Observe and document the temporal behavior of the output signal. What measurement problems could occur if the sensor output were sampled by an ADC at approximately 10 kHz?  Assess the consequences separately for each sensor.

4. Use one oscilloscope measurement method (e.g. manual measurement with cursors, mean, max, or min) to determine the voltage output of the sensor for at least 10 different distances in the range 20 cm to 80 cm. Choose the same values for the distance as in Exercise 1. Justify your choice of measurement method.

5. Compare your result with the sensor datasheet and with your result of Exercise 1 

== Expectations

#note([*TODO*: Describe expected signal behavior and possible consequences of sampling at approximately 10 kHz, distinguishing predictions from later observations.])

== Results

=== Output waveforms

#note([*TODO*: Oscilloscope measurements u(t) and your observation for each sensor])

#figure(image("experiment_2/figures/04_scope_sharp_waveform.png", width: 95%), caption: [Output voltage versus time at a fixed distance.])

#figure(image("experiment_2/figures/05_scope_maxbotix_waveform.png", width: 95%), caption: [Output voltage versus time at a fixed distance.])

=== Characteristic curves

#note([*TODO*: Characteristic curve voltage(distance) for each sensor as measured with the oscilloscope (table

and graphs)])

#figure(image("experiment_2/figures/06_scope_characteristics.png", width: 95%), caption: [Oscilloscope and multimeter output versus distance.])

== Assessment

#note([*TODO*: Assess the measurement problems that sampling at approximately 10 kHz could cause, separately for each sensor, using the observed temporal behavior.])

#note([*TODO*: How well does your characteristic curve fit to the curve specified in the sensor

data sheets and the result of Exercise 1? What are the maximum deviations observed both

with reference to the measured quantity (distance) and the sensor output (voltage)?])

= Experiment 3 - Sensor and Arduino Setup, ADC, Time Series, Characteristic Curve

== Objective

#note([*TODO*: State the objective of characterizing the raw ADC output and quantifying variation for both sensors.])

== Setup

#note([*TODO*:Annotated photo of your setup (label all electrical connections, include the object, and the

measured distance)])

#note([*TODO*: Block diagram of the sensors, Arduino, and computer.])

#note([*TODO*: Data-flow diagram from analog outputs through raw ADC acquisition and serial transfer to saved data and Python analysis.])

#note([*RECORD IN LAB*: Sensor-to-analog-input mapping, board configuration, ADC reference voltage, serial port and baud rate, acquisition timing, and code version.])

== Procedure

1. Connect the three pins of each sensor (VCC, GND, and Signal) to the corresponding pins on the Arduino. Two Analog-In’s are required.

2. Check the pin assignments in the provided Arduino code and modify them if necessary.

3.  Use raw, unfiltered ADC values for all analyses in this Exercise.

4.  Load the Arduino code into the IDE, set all parameters for the board, and compile and transfer the code to the microcontroller

5.  Use “Werkzeuge/Serieller Monitor“ or “Werkzeuge/Serieller Plotter“ to check the output of the sensor.

6.  Download the python code and open it in Anaconda/Spyder

7.  Set all transmission parameters correctly (port, baud rate) 

8. Position the target at 40 cm and acquire at least 500 raw, unfiltered ADC values for each sensor. Save the measurements with sample indices and timing information.

9. Generate a time series and histogram for each sensor. Calculate the mean, median, standard deviation, and peak-to-peak variation from the raw values.

10. Acquire raw ADC measurements across the selected reference distances and construct the characteristic curve of each sensor without filtering.

#note([*TODO*: Specify the sample count and method used to summarize the raw readings at each characteristic-curve distance. Keep the raw data and document the analysis method.])

== Expectations

#note([*TODO*: Outline the expected ADC-versus-distance characteristics and the effects of ADC resolution and quantization. Leave the identification of the dominant disturbance to the measured-data assessment.])

== Results

=== Raw time series at 40 cm

#note([*TODO*: Time-series plot for each sensor using at least 500 raw measured values. State the sample count and acquisition duration.])

#figure(image("experiment_3/figures/07_raw_sharp_timeseries.png", width: 95%), caption: [Unfiltered ADC samples at 40 cm.])

#figure(image("experiment_3/figures/08_raw_maxbotix_timeseries.png", width: 95%), caption: [Unfiltered ADC samples at 40 cm.])

=== Histograms and statistical indicators at 40 cm

#note([*TODO*: Histogram for each sensor and a table of sample count, mean, median, standard deviation, and peak-to-peak variation, with units.])

#figure(image("experiment_3/figures/09_raw_sharp_histogram.png", width: 95%), caption: [Histogram of unfiltered ADC samples at 40 cm.])

#figure(image("experiment_3/figures/10_raw_maxbotix_histogram.png", width: 95%), caption: [Histogram of unfiltered ADC samples at 40 cm.])

=== Raw ADC characteristic curves

#note([*TODO*: Table of reference distances and raw ADC measurement summaries for both sensors.])

#note([*TODO*:Characteristic curve of the sensors with the ADC-values as the output (raw values, no filtering)])

#figure(image("experiment_3/figures/11_raw_adc_characteristics.png", width: 95%), caption: [Unfiltered ADC counts versus distance.])

== Assessment

#note([*TODO*:Review your data. Identify the dominant disturbance or variation visible in the data and

support your interpretation with quantitative evidence from the measured data. What are the

consequences? What countermeasure would you propose?])

= Experiment 4 - Characteristic Curve, ADC

== Objective

#note([*TODO*: State the objective of conditioning the sensor outputs and comparing the resulting characteristic curves with the earlier measurements.])

== Setup

#note([*TODO*: Reference the Experiment 3 setup and document any changes.])

#note([*RECORD IN LAB*: Implemented filter or conditioning method, parameters, sampling/output timing, and code version for each sensor.])

== Procedure

1. Choose and implement an appropriate filtering or conditioning method based on your observations in Exercise 3 for each sensor. Document and justify your approach.

2. Use the ADC to measure the voltage output of the sensor for at least 10 different distances in the range 20 cm to 80 cm. Choose the same values for the distance as in the Exercises 1 and 2. Record the ADC values and, where appropriate, convert them into estimated voltages.

3. Compare the characteristic curves of the sensors across the data sheet and all Exercises

#note([*TODO*: Explain and justify the microcontroller filtering or conditioning method for each sensor based on Experiment 3. Reference the final code in the appendix; the method and parameters remain provisional until measurements are available.])

== Expectations

#note([*TODO*: Describe the anticipated effects and tradeoffs of the candidate conditioning methods. Update this description once the method is selected.])

== Results

=== Conditioned ADC measurements

#note([*TODO*: Table of reference distance and conditioned ADC output for both sensors, including estimated voltages where appropriate.])

=== Characteristic curves and comparison

#note([*TODO*:Characteristic curves of your sensors based on the ADC including your filter])

#figure(image("experiment_4/figures/12_conditioned_adc_characteristics.png", width: 95%), caption: [Filtered ADC counts versus distance.])

#note([*TODO*: Comparison plots and deviation tables covering the datasheet and Experiments 1, 2, 3, and 4, using consistent quantities and units.])

#figure(image("experiment_4/figures/13_all_methods_comparison.png", width: 95%), caption: [Datasheet, multimeter, oscilloscope and ADC-equivalent voltages.])

== Assessment

#note([*TODO*:Overall assessment of the characteristic curve of this sensor from the datasheet and your

results of the Exercises 1, 2, 3, and 4. Quantify and explain the deviations. ])

= Experiment 5 - Sensor Selection

== Objective 

Your customer expects a sensor system including the microcontroller with a digital output to

measure the distance of an object in the range of 20 cm to 80 cm with a resolution of 0.5 cm, a

precision of 1 cm and an accuracy of 2 cm. Based on your results compare both tested sensors and

select the most suitable one. 

== Procedure

#note([*TODO*:Explain how you interpret the customer's definitions of resolution, precision, and accuracy and

how each requirement can be assessed using your measurements.])

== Results

#note([*TODO*:Side-by-side comparison of the two sensors based on the given requirements including both

the datasheet and your measurements. Prepare a table with requirement, datasheet evidence, measured evidence, and compliance for each sensor.])

#figure(image("experiment_5/figures/14_distance_error.png", width: 95%), caption: [Error derived from inverted reference characteristic / calibration.])

== Assessment

#note([*TODO*:Sensor selection including your justification based on your measurement data])



#pagebreak()

#bibliography("../report/references.bib", style: "ieee", title: [References])



#pagebreak()

= Appendix

== Raw ADC acquisition and analysis code

#note([*TODO*: Include or reference the Arduino and Python code used for Experiment 3, with the configuration needed to reproduce acquisition and analysis.])

== Microcontroller filtering or conditioning code

#note([*TODO*: Include the final code used for Experiment 4, identifying the implementation and parameters used for each sensor.])
