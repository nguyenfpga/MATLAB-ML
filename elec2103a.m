%% Statistical Analysis

% ELEC2103 Assignment Semester 2 2020

%% Students Details

NAME = "David Dang";
SID = "550893158";
Contribution_Percentage_1= 50; % Indicate your contribution percentage

NAME2 = "";
SID2 = "";
Contribution_Percentage_2= 50; % Indicate your contribution percentage

DATE = "";



%% Part 1

% 1. Problem Statement and Background
%
% Causes of death vary across age groups, sexes and locations, and these
% patterns may change over time. Understanding these differences can help
% identify groups that may benefit from targeted public health strategies.
%
% This project will use ABS Causes of Death data from 2015-2024 to identify
% the three leading underlying causes of death within each available age
% group. We will examine changes in their rankings and death counts over
% time and compare patterns between sexes and states or territories. Death
% rates will be used where available to account for differences in
% population size.

% 2. Resources
%
% 2.1 Data Source
%
% The data come from the Australian Bureau of Statistics (ABS), Causes of
% Death, Australia, 2024 release. We will use the national and relevant
% state and territory underlying-cause data cubes.
%
% The ABS compiles these statistics from death registrations supplied by
% state and territory Registries of Births, Deaths and Marriages. Causes
% are classified using the International Classification of Diseases,
% 10th Revision (ICD-10).
%
% Source:
% https://www.abs.gov.au/statistics/health/causes-death/causes-death-australia/2024

% 2.2 Data Characteristics
%
% The dataset contains aggregated mortality statistics rather than
% individual records. Different tables group the data by year, age, sex,
% cause of death and state or territory.
%
% The attributes used are:
%
% - Registration year: discrete numerical variable covering 2015-2024.
%
% - Age group: ordered categorical variable. The available groups are
%   under 1, 1-14, 15-24, 25-34, 35-44, 45-54, 55-64, 65-74, 75-84,
%   85-94 and 95 years and over.
%
% - Sex: nominal categorical variable containing male and female.
%   "Persons" is the combined total and will not be treated as a separate
%   sex in comparisons.
%
% - Underlying cause and ICD-10 code: nominal categorical variables
%   identifying the condition that initiated the events leading to death.
%
% - Number of deaths: discrete numerical variable used to rank the leading
%   causes of death.
%
% - Death rate: continuous numerical variable, usually expressed as deaths
%   per 100,000 people, used to compare groups of different population sizes.
%
% - State or territory: nominal categorical variable based on the person's
%   usual place of residence.
%
% Recent figures may be revised as coronial investigations are completed.
% This will be considered when interpreting the results.


%% Part 2

%% Section 1
% Write a sub-routine to load some or all of the data (from one of the datasets) into a useable format in
% MATLAB.



%% Section Two
% Write a sub-routine to analyse the data in MATLAB by modelling/fitting it, using regression, classification,
% ANOVA or other machine learning methods. You may wish to pre-process the data in order to extract
% some interesting values or variables of merit. Briefly explain your model.


%% Section Three
% Write a sub-routine that makes some assessment of the statistical errors or goodness-of-fit of your model
% and returns or prints them in your report. Explain these figures.

%% Section Four 
% Make appropriate use of plots and/or charts in your report.

%% Section Five
% In your main script, include a call to at least one custom function that you have written in a separate
% m-file.


%% Section Six
% Put your analysis in a publishable MATLAB script that runs without errors. Build on the provided m-file
% stub elec2103a.m.


%% Part 3 



%% University of Sydney Statement Concerning Plagiarism

% I certify that:

% (1) I have read and understood the University of Sydney Academic 
% Dishonesty and Plagiarism Policy  (found by following the  Academic 
% Honesty link on the Unit web page).';

% (2) I understand that failure to comply with the Student Plagiarism: 
% Coursework Policy and Procedure can lead to the University commencing 
% proceedings against me for potential student misconduct under Chapter 8 
% of the University of Sydney By-Law 1999 (as amended).';

% (3) This Work is substantially my own, and to the extent that any part 
% of this Work is not my own I have indicated that it is not my own by 
% Acknowledging the Source of that part or those parts of the Work as 
% described in the assignment instructions.';

% NAME: 
% SID: 

% NAME2: 
% SID2: 

% DATE: 