Contents
--------

This section of the repository includes the data provided to participants to follow the various steps of processing and simulations presented during the workshop.

The experimental data provided are a subset of the publicly available dataset released for the fifth ["Grand Challenge Competition to Predict In Vivo Knee Loads"](https://simtk.org/projects/kneeloads).

From that dataset we have included:

* one static trial (PS_staticfor2.c3d), selected because all markers were present and the feet were pointing forward.
* four trials of overground walking at self-selected speed (PS_ngait_og_ss1.c3d, PS_ngait_og_ss8.c3d, PS_ngait_og_ss9.c3d, PS_ngait_og_ss11.c3d). These trials were selected because they presented clear steps on the force plates.
* the knee loads measured by the instrumented prosthesis (**eTibia**) during the selected gait trials. No knee loads were measured during the static trial.

Subject information
-------------------

* Subject: PS
* Height: 180 cm
* Weight: 75 kg
* Gender: Male
* Instrumented knee side: Left
* Shoes: Asics Men’s GT-2140 Running Shoes

These details are taken from the Competition Data Description available [here](./c3d/CompetitionDataDescription.pdf)

Markerset
---------

The marker set used during these motion capture dat collection is described [in this file](c3d/Marker%20Set%20Description%20GC5.pdf)


Data Processing in [Move3d](https://move3d.jointkinetics.com/)
-------------------------

* Marker data are unfiltered
* Ground reaction forces are filtered using a zero-lag lowpass Butterworth filter (4th order, 20 Hz cutoff)
* Raw EMG signals have been processed as follows:
   * high-pass filtered (zero-lag Butterworth filter, 4th order, 30 Hz cutoff frequency)
   * full-wave rectification 
   * low-pass filtered (zero-lag Butterworth filter, 4th order, 6 Hz cutoff frequency)
   * normalised to the maximum value for that signal in the considered trial.


eTibia data
------------

* The instrumented prosthesis is called eTibia.
* .CSV files and file ["eTibia Coordinate System.pdf"](eTibia%20Data/eTibia%20Coordinate%20System.pdf) come directly from the material provided by the 5th Grand Challenge to predict knee loads at the [the  webpage](https://simtk.org/projects/kneeloads). _Instrumented implant force measurements are in units of pounds while moment measurements are in units of inch-pounds._
* Details about the data collections and the relationships used to compute medial and lateral contact forces are provided in file "README_eTibia.txt", also provided with the dataset.
* .STO files were created with custom MATLAB scripts from the .CSV file cropping the trial based on c3d events and zeroing the time vector at the first frame. _These files can be imported in OpenSim for visualization against the joint reactions estimated for the same trials.
* .STO files are in metric units and the forces reference system is identical to the one in the CSV files. Refer to "eTibia Coordinate System.pdf" for details.
* The time of the events used for cropping the .CSV files are provided in the c3d files and reported in the Table below.

| TRIAL | START TIME [s] | END TIME [s] |
| --- | --- | --- |
| PS_ngait_og_ss1.c3d |  5.142 | 6.233 |
| PS_ngait_og_ss8.c3d  | 3.142 | 4.208 |
| PS_ngait_og_ss9.c3d | 4.200 | 5.275 |
| PS_ngait_og_ss11.c3d | 6.108 | 7.200 |



