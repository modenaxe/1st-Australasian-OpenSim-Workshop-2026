# Model Results Validation Session

## 1. Comparing muscle activations from the OpenSim model versus experimental electromyography envelopes

Load the file `PS_ngait_og_ss8_ISB_analogs.sto`, available in folder `1_muscle activ VS EMG signals`, which contains the processed electromyographic (EMG) signals from the experimental gait data. Raw EMG signals have been processed in [Move3D](https://move3d.jointkinetics.com) as follows:
* high-pass filtered (zero-lag Butterworth filter, 4th order, 30 Hz cutoff frequency)
* full-wave rectification 
* low-pass filtered (zero-lag Butterworth filter, 4th order, 6 Hz cutoff frequency)
* normalised to the maximum value for that signal in the considered trial.

Compare these experimental muscle activations against the muscle activations of the model that you can plot loading the file `walking_ss8_StaticOptimization_activation.sto` available in the same folder. 

**NOTE** Curves from both files will be normalised but their scale might not be appropriate for visual comparison because EMG signals are not normalised using maximum voluntary contractions but trials peaks.

## 2. Joint Reaction versus eTibia measurements

Use file `PS_ngait_og_ss8_knee_forces.sto` provided in the `2_joint reactions VS eTibia` folder to investigate the compressive loads measured in vivo at the knee joint by eTibia. You can plot the measured loads using the OpenSim plotting tool. Refer to the `eTibia Coordinate System.pdf` to visualise the prosthesis reference system: z-axis provides the compressive load (positive when compressive).

The same folder contains file `walking_ss8_JointReaction_ReactionLoads.sto`, which includes the joint reactions estimated at the left knee joint using our musculoskeletal model. The compressive force at the left knee joint is available under the label `walker_knee_l_on_tibia_l_in_tibia_l_fy` and will be negative when compressive because the y axis of the tibia points upwards. 

### 2.1 Plotting the knee compressive force from eTibia and OpenSim model

* Plot the `Fz` forces from file `PS_ngait_og_ss8_knee_forces.sto` to display the eTibia loads. 
* Load file `walking_ss8_JointReaction_ReactionLoads.sto` and select `walker_knee_l_on_tibia_l_in_tibia_l_fy` but before plotting select the `Advanced...` button and from there tick the `Rectify` option. This will rectify the model tibial compressive loads and display them as positive so that they are comparable to the eTibia ones.

## Questions for discussion

- How do computed joint reactions and measured compressive loads compare?
- Which metrics would you use to quantify the agreement?
- Which characteristics of the Grand Challenge participant were not represented in our model?
- Is the strength of the muscles crossing the knee realistically modelled?
- Is the knee joint kinematics in the model well representing the kinematics of a prosthetic knee?
- Can you think of any other aspect that could influence the model predictions?