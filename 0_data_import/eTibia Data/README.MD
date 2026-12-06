Description
------------

* The instrumented prosthesis is called eTibia.
* .CSV files and file "eTibia Coordinate System.pdf" come directly from the material provided by the 5th Grand Challenge to predict knee loads at the [the  webpage](https://simtk.org/projects/kneeloads). _Instrumented implant force measurements are in units of pounds while moment measurements are in units of inch-pounds._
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