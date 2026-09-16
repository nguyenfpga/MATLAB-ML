%% ELEC2103 Assignment Semester 2 2026

%% Students Details

NAME = "David Dang";
SID = "550893158";
Contribution_Percentage_1 = 50; % Indicate your contribution percentage

NAME2 = "";
SID2 = "";
Contribution_Percentage_2 = 50; % Indicate your contribution percentage

DATE = "";


%% Part 1

% 1. Problem Statement and Background
%
% Causes of death vary across age groups, sexes and locations, and these
% patterns may change over time. Understanding these differences can help
% identify groups that may benefit from targeted public health strategies.
%
% This project uses ABS Causes of Death data to investigate how causes
% identified as leading causes in 2024 have changed from 2015 to 2024
% across age groups, sex and Australian jurisdictions. Death rates are
% used where available to account for differences in population size.
% Where historical rates are unavailable, the proportion of all deaths
% attributed to a cause (DeathRatio) is used to examine trends.


% 2. Resources
%
% 2.1 Data Source
%
% The data come from the Australian Bureau of Statistics (ABS), Causes of
% Death, Australia, 2024 release. We use the national and relevant state
% and territory underlying-cause data cubes.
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
%   "Persons" is the combined total and is not treated as a separate
%   sex in comparisons.
%
% - Underlying cause and ICD-10 code: nominal categorical variables
%   identifying the condition that initiated the events leading to death.
%
% - Number of deaths: discrete numerical variable used to rank the leading
%   causes of death.
%
% - Death rate: continuous numerical variable, usually expressed as deaths
%   per 100,000 people, used to compare groups of different population
%   sizes.
%
% - State or territory: nominal categorical variable based on the person's
%   usual place of residence.
%
% The age-year tables track causes identified as leading causes in 2024
% backwards through 2015-2024. Therefore, they show historical trends of
% the 2024 leading causes rather than the actual top three causes in every
% historical year.
%
% Australia and "Persons" are aggregate categories. They are excluded
% from regression models when the corresponding states/territories or
% individual sexes are included, avoiding overlapping observations.
%
% Some age-specific death rates are unavailable or not published,
% particularly for small populations. These missing observations are
% excluded from rate-based regression.
%
% Recent figures may be revised as coronial investigations are completed.
% This is considered when interpreting the results.



%% Part 2

%% Section 1 - Data Loading and Pre-processing
% Custom functions are used to load the ABS Excel files and convert them
% into usable MATLAB tables.
%
% Three cleaned datasets are created:
%
% YearSex - cause of death by year, sex and jurisdiction.
% AgeSex  - cause of death by age, sex and jurisdiction in 2024.
% AgeYear - causes identified as leading in 2024 tracked from 2015-2024.
%
% National, state and territory datasets are combined so that the same
% analysis functions can be reused across jurisdictions.


%% Setup

root = fileparts(mfilename("fullpath"));
addpath(genpath(fullfile(root,"functions")));
data = @(name) fullfile(root,"data",name);

%% FILE NAMES

file2  = data("Underlying causes of death (Australia).xlsx");
file3  = data("Underlying causes of death (Australian Capital Territory).xlsx");
file4  = data("Underlying causes of death (New South Wales).xlsx");
file5  = data("Underlying causes of death (Northern Territory).xlsx");
file6  = data("Underlying causes of death (Queensland).xlsx");
file7  = data("Underlying causes of death (South Australia).xlsx");
file8  = data("Underlying causes of death (Tasmania).xlsx");
file9  = data("Underlying causes of death (Victoria).xlsx");
file10 = data("Underlying causes of death (Western Australia).xlsx");

%% Processing Data
% AUS DATA

AUS2 = extractABSData(file2,"Table 1.2","Australia","A5:AF1959"); % year + sex
AUS3 = extractABSData(file2,"Table 1.3","Australia","A5:G157");   % age + sex (2024)
AUS4 = extractABSData(file2,"Table 1.4","Australia","A5:L73");    % age + year

AUS2clean = cleanYearSex(AUS2);
AUS3clean = cleanAgeSex(AUS3);
AUS4clean = cleanAgeYear(AUS4);


% ACT DATA

ACT2 = extractABSData(file3,"Table 9.2","Australian Capital Territory","A5:AF1961");
ACT3 = extractABSData(file3,"Table 9.3","Australian Capital Territory","A5:G121");
ACT4 = extractABSData(file3,"Table 9.4","Australian Capital Territory","A5:L66");

ACT2clean = cleanYearSex(ACT2);
ACT3clean = cleanAgeSex(ACT3);
ACT4clean = cleanAgeYear(ACT4);


% NSW DATA

NSW2 = extractABSData(file4,"Table 2.2","New South Wales","A5:AF1961");
NSW3 = extractABSData(file4,"Table 2.3","New South Wales","A5:G152");
NSW4 = extractABSData(file4,"Table 2.4","New South Wales","A5:L75");

NSW2clean = cleanYearSex(NSW2);
NSW3clean = cleanAgeSex(NSW3);
NSW4clean = cleanAgeYear(NSW4);


% NORTHERN TERRITORY DATA

NT2 = extractABSData(file5,"Table 8.2","Northern Territory","A5:AF1961");
NT3 = extractABSData(file5,"Table 8.3","Northern Territory","A5:G128");
NT4 = extractABSData(file5,"Table 8.4","Northern Territory","A5:L66");

NT2clean = cleanYearSex(NT2);
NT3clean = cleanAgeSex(NT3);
NT4clean = cleanAgeYear(NT4);


% QUEENSLAND DATA

QLD2 = extractABSData(file6,"Table 4.2","Queensland","A5:AF1962");
QLD3 = extractABSData(file6,"Table 4.3","Queensland","A5:G148");
QLD4 = extractABSData(file6,"Table 4.4","Queensland","A5:L76");

QLD2clean = cleanYearSex(QLD2);
QLD3clean = cleanAgeSex(QLD3);
QLD4clean = cleanAgeYear(QLD4);


% SOUTH AUSTRALIA DATA

SA2 = extractABSData(file7,"Table 5.2","South Australia","A5:AF1961");
SA3 = extractABSData(file7,"Table 5.3","South Australia","A5:G132");
SA4 = extractABSData(file7,"Table 5.4","South Australia","A5:L70");

SA2clean = cleanYearSex(SA2);
SA3clean = cleanAgeSex(SA3);
SA4clean = cleanAgeYear(SA4);


% TASMANIA DATA

TAS2 = extractABSData(file8,"Table 7.2","Tasmania","A5:AF1961");
TAS3 = extractABSData(file8,"Table 7.3","Tasmania","A5:G122");
TAS4 = extractABSData(file8,"Table 7.4","Tasmania","A5:L68");

TAS2clean = cleanYearSex(TAS2);
TAS3clean = cleanAgeSex(TAS3);
TAS4clean = cleanAgeYear(TAS4);


% VICTORIA DATA

VIC2 = extractABSData(file9,"Table 3.2","Victoria","A5:AF1961");
VIC3 = extractABSData(file9,"Table 3.3","Victoria","A5:G158");
VIC4 = extractABSData(file9,"Table 3.4","Victoria","A5:L75");

VIC2clean = cleanYearSex(VIC2);
VIC3clean = cleanAgeSex(VIC3);
VIC4clean = cleanAgeYear(VIC4);


% WESTERN AUSTRALIA DATA

WA2 = extractABSData(file10,"Table 6.2","Western Australia","A5:AF1962");
WA3 = extractABSData(file10,"Table 6.3","Western Australia","A5:G138");
WA4 = extractABSData(file10,"Table 6.4","Western Australia","A5:L75");

WA2clean = cleanYearSex(WA2);
WA3clean = cleanAgeSex(WA3);
WA4clean = cleanAgeYear(WA4);


% Combine jurisdictions

YearSex = [AUS2clean; NSW2clean; VIC2clean; QLD2clean; SA2clean; ...
           WA2clean; TAS2clean; NT2clean; ACT2clean];

AgeSex = [AUS3clean; NSW3clean; VIC3clean; QLD3clean; SA3clean; ...
          WA3clean; TAS3clean; NT3clean; ACT3clean];

AgeYear = [AUS4clean; NSW4clean; VIC4clean; QLD4clean; SA4clean; ...
           WA4clean; TAS4clean; NT4clean; ACT4clean];



%% Section 2 - Regression Analysis
% Three multiple linear regression models are used.
%
% 1. Year-Sex model:
%    DeathRatio ~ Year0 + Sex + Jurisdiction
%
%    This examines whether the proportion of deaths attributed to a cause
%    changes over time and differs between sexes and jurisdictions.
%
% 2. Age-Sex model:
%    Rate ~ AgeGroup + Sex + Jurisdiction
%
%    This examines differences in published death rates between age
%    groups, sexes and jurisdictions in 2024.
%
% 3. Age-Year model:
%    DeathRatio ~ Year0 + AgeGroup + Jurisdiction
%
%    This examines historical changes in the proportion of deaths
%    attributed to a selected cause across age groups and jurisdictions.
%
% Australia and combined-sex "Persons" observations are excluded from
% regression models containing their component observations.


% Create DeathRatio for YearSex
%
% DeathRatio = 100 * Cause Deaths / Total Deaths

total = YearSex(YearSex.Cause == "Total deaths", ...
    ["Jurisdiction","Year","Sex","Deaths"]);

total = renamevars(total,"Deaths","AllDeaths");

YearSex = innerjoin(YearSex,total, ...
    "Keys",["Jurisdiction","Year","Sex"]);

YearSex.DeathRatio = 100 * YearSex.Deaths ./ YearSex.AllDeaths;


% Create DeathRatio for AgeYear

total = AgeYear(AgeYear.Cause == "All causes", ...
    ["Jurisdiction","Year","AgeGroup","Deaths"]);

total = renamevars(total,"Deaths","AllDeaths");

AgeYear = innerjoin(AgeYear,total, ...
    "Keys",["Jurisdiction","Year","AgeGroup"]);

AgeYear.DeathRatio = 100 * AgeYear.Deaths ./ AgeYear.AllDeaths;


% Identify the top three causes of death for each age group in 2024

Top3Death = getTop3ByAge(AgeSex);
disp(Top3Death)

% Four representative leading causes with sufficient data coverage are
% selected for detailed regression analysis. Causes with very limited
% published age-specific rates are retained in the descriptive data but
% are not forced into the same multivariable regression models.

selectedCauses = [
    "Intentional self-harm [suicide] (X60-X84, Y87.0)"
    "Ischaemic heart diseases (I20-I25)"
    "Dementia, including Alzheimer's disease (F01, F03, G30)"
    "Malignant neoplasm of trachea, bronchus and lung (C33, C34)"
];


Results = table;

for i = 1:length(selectedCauses)

    cause = selectedCauses(i);

    % Year vs Sex
    [mdl,D] = analyzeYearSex(YearSex,cause);
    Results = [Results;
    modelSummary(mdl,cause,"Year-Sex")];

    % Age vs Sex
    [mdl,D] = analyzeAgeSex(AgeSex,cause);
    Results = [Results;
    modelSummary(mdl,cause,"Age-Sex")];

    % Age vs Year
    [mdl,D] = analyzeAgeYear(AgeYear,cause);
    Results = [Results;
    modelSummary(mdl,cause,"Age-Year")];

end



%% Section 3 - Goodness of Fit
% The modelSummary function extracts several measures of model performance.
%
% R2 represents the proportion of variation in the response variable
% explained by the predictors in the model.
%
% Adjusted R2 accounts for both explanatory power and the number of
% predictors, making it more conservative than ordinary R2.
%
% RMSE represents the typical size of the model residuals in the units of
% the response variable. RMSE should only be directly compared between
% models using the same response variable and units.
%
% ModelP is the p-value for the overall regression model. A small ModelP
% indicates that the predictors collectively explain significantly more
% variation than an intercept-only model. It does not imply that every
% individual predictor is statistically significant.

Results.R2 = round(Results.R2,3);
Results.AdjustedR2 = round(Results.AdjustedR2,3);
Results.RMSE = round(Results.RMSE,3);

disp(Results)



%% Section 4 - Plots and Charts
% Three plots are used to visualise the main relationships investigated by
% the regression models.
%
% The Year-Sex plot shows changes in DeathRatio over time for males and
% females.
%
% The Age-Sex plot compares published death rates between males and
% females across age groups.
%
% The Age-Year plot shows changes in DeathRatio over time across age
% groups.


% Suicide: historical trend by sex
plotYearSex(YearSex, "Intentional self-harm [suicide] (X60-X84, Y87.0)");


% Ischaemic heart disease: death rate by age and sex
plotAgeSex(AgeSex,"Ischaemic heart diseases (I20-I25)");


% Ischaemic heart disease: historical trend by age
plotAgeYear(AgeYear, "Ischaemic heart diseases (I20-I25)");



%% Section 5 - Custom Functions
% Several custom functions stored in separate m-files are called by this
% script, including:
%
% extractABSData
% cleanYearSex
% cleanAgeSex
% cleanAgeYear
% getTop3ByAge
% getYearSexCause
% analyzeYearSex
% analyzeAgeSex
% analyzeAgeYear
% analyzeModel
% modelSummary
% plotYearSex
% plotAgeSex
% plotAgeYear
%
% These functions separate data loading, cleaning, modelling,
% goodness-of-fit assessment and visualisation so that the same procedures
% can be reused for different causes and jurisdictions.



%% Section 6 - Publishable MATLAB Script
% The complete analysis is contained in this script and the associated
% custom function files. The script loads and cleans the source data,
% performs the regression analyses, reports goodness-of-fit measures and
% generates the required figures.

%% Part 2 Interpretation and Motivation for Part 3

% The Year-Sex linear model treats DeathRatio as an unrestricted continuous 
% response. However, DeathRatio is a proportion derived from a count of 
% cause-specific deaths out of all deaths, is bounded between 0% and 100%,
% and observations have different denominators. This motivates testing a
% grouped binomial logistic model in Part 3.

%% Part 3 - Advanced Prediction and Validation

% IHD is used to compare ordinary linear regression with grouped binomial
% logistic regression. Predictive performance is assessed using
% expanding-window validation from 2020 to 2024, followed by a
% jurisdiction-level bootstrap reliability analysis.

%% 3.1 IHD Data Preparation
cause = "Ischaemic heart diseases (I20-I25)";
IHD = YearSex(YearSex.Cause == cause,:);
IHD = IHD(IHD.Jurisdiction ~= "Australia" & IHD.Sex ~= "Persons", :);
% We use Year0 instead of Year because It makes the regression easier to interpret.
IHD.Year0 = IHD.Year - 2015;


%% 3.2 Expanding-Window Validation
% Expanding-window validation preserves time order:
% only years before the test year are used for training.
% This prevents future information from leaking into the model.
testYears = 2020:2024;
n = length(testYears);

linearMAE = zeros(n,1);
linearRMSE = zeros(n,1);

binomialMAE = zeros(n,1);
binomialRMSE = zeros(n,1);

% Store all held-out errors for reliability analysis
allLinearError = [];
allBinomialError = [];
allJurisdiction = strings(0,1);

for i = 1:n
    y = testYears(i);
    % Only use years BEFORE the test year
    Train = IHD(IHD.Year < y,:);
    Test = IHD(IHD.Year == y,:);

    % Linear model

    linearModel = fitlm(Train, "DeathRatio ~ Year0 + Sex + Jurisdiction");
    predLinear = predict(linearModel,Test);

    % Binomial model
    % Grouped binomial regression is appropriate because each observation
    % contains IHD deaths out of a known total number of deaths.
    % Unlike OLS, the fitted proportion is constrained between 0 and 1.
    binomialModel = fitglm(Train, "Deaths ~ Year0 + Sex + Jurisdiction", ...
        "Distribution","binomial","Link","logit", "BinomialSize",Train.AllDeaths);
    predBinomial = 100 * predict(binomialModel,Test);

    % Actual values

    actual = Test.DeathRatio;

    % Linear errors

    linearError = predLinear - actual;

    linearMAE(i) = mean(abs(linearError));
    linearRMSE(i) = sqrt(mean(linearError.^2));

    % Binomial errors

    binomialError = predBinomial - actual;

    % Store individual held-out errors
    allLinearError = [allLinearError; linearError];
    allBinomialError = [allBinomialError; binomialError];
    allJurisdiction = [allJurisdiction; string(Test.Jurisdiction)];

    binomialMAE(i) = mean(abs(binomialError));
    binomialRMSE(i) = sqrt(mean(binomialError.^2));

end

ValidationResults = table(testYears',linearMAE,binomialMAE, ...
    linearRMSE,binomialRMSE,'VariableNames', ...
    ["Year","LinearMAE","BinomialMAE","LinearRMSE","BinomialRMSE"]);
ValidationResults{:,2:end} = round(ValidationResults{:,2:end},3);
disp(ValidationResults)

%% 3.3 Overall Predictive Performance

overallLinearMAE = mean(abs(allLinearError));
overallBinomialMAE = mean(abs(allBinomialError));

overallLinearRMSE = sqrt(mean(allLinearError.^2));
overallBinomialRMSE = sqrt(mean(allBinomialError.^2));

OverallComparison = table([overallLinearMAE; overallBinomialMAE], ...
    [overallLinearRMSE; overallBinomialRMSE],'RowNames',["Linear","Binomial"], ...
    'VariableNames',["MAE","RMSE"]);
OverallComparison{:,1:end} = round(OverallComparison{:,1:end},3);
disp(OverallComparison)

% Is linear regression's lower prediction error consistent across jurisdictions,
% or could the result mainly be caused by a few particular states?

%% 3.4 Jurisdiction-Level Bootstrap

rng(1)          % Make results reproducible
B = 5000;       % Number of bootstrap repetitions

jurisdictions = unique(allJurisdiction);
nJurisdictions = length(jurisdictions);

bootDeltaMAE = zeros(B,1);

for b = 1:B
    % Randomly choose 8 jurisdictions WITH replacement
    sampled = jurisdictions(randi(nJurisdictions,nJurisdictions,1));

    bootLinearError = [];
    bootBinomialError = [];

    for j = 1:nJurisdictions
        idx = allJurisdiction == sampled(j);
        bootLinearError =[bootLinearError; allLinearError(idx)];
        bootBinomialError = [bootBinomialError; allBinomialError(idx)];
    end

    % Positive value means linear regression has lower MAE
    bootDeltaMAE(b) = mean(abs(bootBinomialError)) - mean(abs(bootLinearError));

end

observedDeltaMAE = overallBinomialMAE - overallLinearMAE;
CI = prctile(bootDeltaMAE,[2.5 97.5]);
fprintf("\nMAE difference (Binomial - Linear): %.4f\n", observedDeltaMAE);
fprintf("95%% bootstrap CI: [%.4f, %.4f]\n", CI(1),CI(2));

% Visualize bootstrap
figure
histogram(bootDeltaMAE,30)
xline(0,'--',"Equal performance")
xline(observedDeltaMAE,'-',"Observed difference")

xlabel("Binomial MAE - Linear MAE")
ylabel("Frequency")
title("Bootstrap Reliability of Model Comparison")

grid on

% Visualize performance
figure
plot(testYears,linearMAE,'-o')
hold on
plot(testYears,binomialMAE,'-o')

xlabel("Test Year")
ylabel("MAE (percentage points)")
title("Chronological Validation of IHD Prediction")
legend("Linear","Binomial","Location","best")

grid on

%% 3.5 Interpretation and Limitations

% Linear regression produced lower prediction error than grouped binomial
% regression across all held-out years from 2020 to 2024. The bootstrap
% confidence interval for the MAE difference remained above zero, suggesting
% that this advantage was reasonably stable across jurisdictions.

% Limitations:
% 1. DeathRatio is the proportion of all deaths attributable to IHD, not
%    the population mortality risk. Changes in total deaths can therefore
%    change DeathRatio even without an equivalent change in IHD deaths.
%
% 2. Only eight jurisdictions are available for cluster bootstrap
%    resampling, so the bootstrap uncertainty estimate should be interpreted
%    cautiously.


%% University of Sydney Statement Concerning Plagiarism

% I certify that:
%
% (1) I have read and understood the University of Sydney Academic
% Dishonesty and Plagiarism Policy (found by following the Academic
% Honesty link on the Unit web page).
%
% (2) I understand that failure to comply with the Student Plagiarism:
% Coursework Policy and Procedure can lead to the University commencing
% proceedings against me for potential student misconduct under Chapter 8
% of the University of Sydney By-Law 1999 (as amended).
%
% (3) This Work is substantially my own, and to the extent that any part
% of this Work is not my own I have indicated that it is not my own by
% Acknowledging the Source of that part or those parts of the Work as
% described in the assignment instructions.
%
% NAME:
% SID:
%
% NAME2:
% SID2:
%
% DATE: