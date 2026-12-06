Sampling frequency is 120 Hz.
Instrumented implant force measurements are in units of pounds while moment measurements are in units of inch-pounds.
The implant is a left knee.
The goniometer signal and one ground reaction force signal are used for synchronization.
The file "eTibia Coordinate System.pdf" defines the origin and axis directions of the coordinate system fixed in the tibial tray and used to resolve the instrumented implant force and moment measurements.

Medial and lateral knee contact forces can be calculated from the instrumented implant measurements using the following regression equations:
F_medial = 0.997*Fx + 0.494*Fz + 0.0179*Ty
F_lateral = -0.997*Fx + 0.506*Fz - 0.0179*Ty

If you are predicting knee contact forces by calculating contact force and moment contributions to inverse dynamics knee loads, we recommend that you use the following regression equations instead that only include terms to which muscles will contribute significantly (superior-inferior force (Fz) and varus-valgus moment (Ty)). The Fx (medial-lateral force) term was removed because muscles are not expected to contribute significantly to the inverse dynamics force in this direction.
F_medial = 0.510*Fz + 0.0213*Ty
F_lateral = 0.490*Fz - 0.0213*Ty

In both regression equations, implant forces F are in units of N and moments T in units of Nmm. The coordinate system is consistent with the definitions in the "eTibia Coordinate System.pdf" file.
The regression equations were calculated with filtered instrumented implant data to reduce measurement noise. A 5th order Woltring filter was applied using a cut-off frequency of 6 Hz.

Note that these equations have been validated only for gait motions. Caution should be exercised if these equations are to be applied to instrumented implant data collected from other motions.
