%-------------------------------------------------------------------------%
%    Copyright (c) 2027 Modenese L.                                       %
%    Author:   Luca Modenese,  2027                                       %
%    email:    l.modenese@unsw.edu.au                                     %
% ----------------------------------------------------------------------- %
% This script modifies, by a specified strength ratio, the muscles
% specified in a cell variable.
% The script is used at the 1st Australasian OpenSim workshop to 
% demonstrate how to weaken the muscles crossing the knee joint. 
% ----------------------------------------------------------------------- %

clear; clc

% import opensim libraries
import org.opensim.modeling.*

%------------------------- SETTINGS ---------------------------------------
% how weaker the knee-spanning muscles will be
strength_ratio = 0.6;

% file name for the baseline model to alter (input)
input_model_file_name = 'GC5_PS.osim';

% file name for the modified model (output)
output_model_file_name = ['GC5_PS_Strength',num2str(strength_ratio),'.osim'];

% muscles that we want to modify
muscles_crossing_the_knee = {'bflh_l', 'bfsh_l', 'gaslat_l', 'gasmed_l',... 
                             'grac_l', 'sart_l', 'semimem_l','semiten_l',...
                             'recfem_l', 'vasint_l', 'vaslat_l', 'vasmed_l'...
                             'tfl_l'};
%--------------------------------------------------------------------------


% read in the scaled Rajagopal model
osimModel = Model(input_model_file_name);

% get the Muscles
muscles = osimModel.getMuscles();

disp('--------------------------')
disp('ADJUSTING MUSCLE STRENGTHS')
disp('--------------------------')
% loop through the muscles
for nm = 1:length(muscles_crossing_the_knee)
    
    % current muscle
    cur_mus_name = muscles_crossing_the_knee{nm};
    
    if muscles.getIndex(cur_mus_name)<0
        % throws a warning if the muscle is not on the list
        warning([cur_mus_name, ' is not in the model. Please revise your muscle list']);
    else
        % get OpenSim muscle
        cur_mus = muscles.get(cur_mus_name);

        disp([cur_mus_name, ': reducing max isometric force by ',num2str((1-strength_ratio)*100),'%.']);

        % assign a new max isometric force
        cur_mus.setMaxIsometricForce(cur_mus.getMaxIsometricForce * strength_ratio);
    end
end


% save the weaker model and change its name
osimModel.setName([char(osimModel.getName), '_x',num2str(strength_ratio),'_kneeFiso']);

% print weaker model
osimModel.print(output_model_file_name);
disp('--------------------------------------------------')
disp(['Output model printed as: ',output_model_file_name])

