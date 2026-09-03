# Weight and Balance Calculator for the Piper Cherokee PA-28-180 Aircraft
# DISCLAIMER
This project was originally created as part of a class for educational purposes only. ***Any of the code herein should NOT be relied upon for flight planning***.
## Introduction
Originally, I completed this project for my AERE 161 class in the 2023 spring semester at Iowa State University. It is not a lengthy nor complicated program, but it is one of the first real programs I created in MATLAB during my undergrad. I had to recreate the program since I no longer have the original source code on my laptop. It serves as a testament to how much I've grown with MATLAB during my college career, since I recreated the code in about an hour as opposed to the several weeks it took me back then. This is also an opportunity for me to practice creating and editting repositories and using all the features of Git/Github, including making this README file. 

## About 
This program is a simple weight and balance calculator for the Piper Cherokee PA-280-180 aircraft. It takes in inputs from the user about variables such as the amount of fuel and weights of the pilots and passengers. It then performs calculations to make sure the aircraft is within the provided weight limits, and will remain stable in flight. The table below shows the fixed variables.

| Variable | Value |
|--- | ---|
| Empty Weight | 1,471 lb |
| Center of Gravity (empty) | 85.9 in |
| Front Seats Moment Arm | 85.5 in |
| Fuel Tanks Moment Arm | 95 in |
| Rear Seats Moment Arm | 118.1 in |
| Maximum Ramp Weight | 2,400 lb |
| Maximum Fuel | 50 US Gallons |

There is a little bit of error prevention built in, such as giving an error when a user types in an invalid response, but it is not bulletproof. One should be careful to include redundancy into programs like this. It meets the requirements of the project along with the extra credit condition of having a message appear when the program begins and ends. 

