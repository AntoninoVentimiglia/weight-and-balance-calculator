clear,clc
% Calculate performance information for a Piper Cherokee PA-28-180
% aircraft including weight & balance calculations
% AERE 161 Spring 2023, Iowa State University

% DISCLAIMER: This project was created solely for educational purposes
% and should not be relied upon for flight planning

% Aircraft info
empty_weight=1471; % lb
cg_empty=85.9; % in
frontseats_momentarm=85.5; % in
fueltanks_momentarm=95; % in
rearseats_momentarm=118.1; % in
max_ramp_weight=2400; % lb
max_fuel=50; % us gallons

% Initialize loop
loop=1; 

while loop == 1
clc
fprintf("Welcome to the weight and balance calculator for the Piper " + ...
    "Cherokee PA-28-180!")
pause(2)
clc

% Collect data from the user
fuel=input("How much fuel is on board (in US Gallons)?: ");clc

while fuel > 50 % cannot exceed 50 gallon capacity
    fuel=input("Fuel capacity exceeded. Enter another value: ");clc
end

while fuel < 0 % cannot have negative fuel
    fuel=input("Invalid input. Enter another value: ");clc
end

pilot_weight=input("What is the weight of the pilot (in lbs)?: ");clc
copilot_weight=input("What is the weight of the copilot (in lbs)?: ");clc
p1_weight=input("What is the weight of passenger 1 (in lbs)?: ");clc
p2_weight=input("What is the weight of passenger 2 (in lbs)?: ");clc

% Calculate weights
fuel_weight=fuel*6; % 6 lbs per gallon
ramp_weight=empty_weight+fuel_weight+pilot_weight+copilot_weight+...
            p1_weight+p2_weight;

if ramp_weight > max_ramp_weight
    fprintf("Maximum ramp weight exceeded. Do not attempt flight.")
    loop=input("\nWould you like to do another calculation? " + ...
    "(1 for yes, 0 for no): ");

    if loop == 1
        continue;
    elseif loop == 0 
        return;
    else
        loop=input("Invalid input. Type 1 for yes or 0 for no: ");clc
    end

end

% Calculate moments
empty_moment=empty_weight*cg_empty;
frontseats_moment=(pilot_weight+copilot_weight)*frontseats_momentarm;
rearseats_moment=(p1_weight+p2_weight)*rearseats_momentarm;
fueltanks_moment=fuel_weight*fueltanks_momentarm;
total_moment=empty_moment+frontseats_moment+rearseats_moment+...
             fueltanks_moment;
cg_aircraft=total_moment/ramp_weight;

if cg_aircraft < 86.8 || cg_aircraft > 95.8
    fprintf("Aircraft unstable. Do not attempt flight")
else
    fprintf("Aircraft is within the weight and balance " + ...
        "requirements. Happy flying!\n")
end

loop=input("\nWould you like to do another calculation? " + ...
    "(1 for yes, 0 for no): ");clc

if loop ~= 1 && loop ~= 0
    loop=input("Invalid input. Type 1 for yes or 0 for no: ");clc
end

end

