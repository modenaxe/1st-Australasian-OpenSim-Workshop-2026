# Model Results Validation Session

## 1. Joint Reaction versus eTibia measurements

Use file `PS_ngait_og_ss8_knee_forces.sto` provided in the ‘1_joint reactions VS eTibia’ folder to investigate the compressive loads measured in vivo at the knee joint by eTibia. You can plot the measured loads using the OpenSim plotting tool. Refer to the `eTibia Coordinate System.pdf` to visualise the prosthesis reference system: z-axis provides the compressive load (positive when compressive).

The same folder contains file `walking_ss8_JointReaction_ReactionLoads.sto`, which includes the joint reactions estimated at the left knee joint using our musculoskeletal model. The compressive force at the left knee joint is available under the label `walker_knee_l_on_tibia_l_in_tibia_l_fy` and will be negative when compressive because the y axis of the tibia points upwards. 

### 1.1 Plotting the knee compressive force from eTibia and OpenSim model

* Plot the `Fz` forces from file `PS_ngait_og_ss8_knee_forces.sto` to display the eTibia loads. 
* Load file `walking_ss8_JointReaction_ReactionLoads.sto` and select `walker_knee_l_on_tibia_l_in_tibia_l_fy` but before plotting select the `Advanced...` button and from there tick the `Rectify` option. This will diplay the model tibial compressive loads so that they are comparable to the eTibia ones.

### 1.2 Questions for discussion

- How do computed joint reactions and measured compressive loads compare?
- Which metrics would you useto quantify the agreement/disagreement?
- Which characteristics of the Grand Challenge participant were not represented in our model?
- Is the strength of the muscles crossing the knee realistically modelled?
- Is the knee joint kinematics in the model well representing the kinematics of a prosthetic knee?
- Can you think of any other aspect that could influence the model predictions?