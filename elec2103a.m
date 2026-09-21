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
% Causes of death vary substantially by age, sex and location. This project
% uses ABS Causes of Death data to investigate how major causes of death
% differ across age groups, sexes and Australian jurisdictions in 2024.
%
% Published death rates are used to compare demographic groups with
% different population sizes.
%
% Multiple regression is first used to investigate differences in death
% rates. Machine learning is then used to predict the leading cause of
% death for a demographic group based on age group, sex and jurisdiction.


% 2. Resources

% 2.1 Data Source
%
% Data are taken from the Australian Bureau of Statistics (ABS), Causes of
% Death, Australia, 2024 release, using the national and state/territory
% underlying-cause data cubes.
%
% Death statistics are based on registrations supplied by state and
% territory Registries of Births, Deaths and Marriages. Causes are
% classified using the International Classification of Diseases,
% 10th Revision (ICD-10).
%
% Source:
% https://www.abs.gov.au/statistics/health/causes-death/causes-death-australia/2024


% 2.2 Data Characteristics
%
% The data are aggregated rather than individual-level records. The
% age-sex tables contain combinations of age group, sex, cause of death,
% death count, death rate and jurisdiction for 2024.
%
% Main variables:
%
% - Age group: ordered categories from under 1 year to 95 years and over.
%
% - Sex: Male, Female and the aggregate category Persons.
%
% - Cause and ICD-10 code: identify the underlying cause of death.
%
% - Deaths: number of registered deaths from the specified cause.
%
% - Death rate: deaths per 100,000 population.
%
% - Jurisdiction: Australian state or territory based on usual residence.
%
% Australia and Persons are aggregate categories. They are excluded from
% regression and classification models when their component jurisdictions
% or sexes are used, to avoid overlapping observations.
%
% Some age-specific rates are unavailable, particularly for smaller
% populations, so missing observations are excluded from rate-based
% regression.
%
% Recent mortality data may be revised as coronial investigations are
% completed, so results should be interpreted as estimates based on the
% published 2024 ABS release.


%% Part 2

%% Section 1 - Data Loading and Pre-processing
% Custom functions are used to load the ABS Excel files and convert them
% into usable MATLAB tables.
%
% One cleaned dataset is created:
%
% AgeSex - cause of death by age, sex and jurisdiction in 2024.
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

% AUSTRALIA

AUS3 = extractABSData(file2,"Table 1.3","Australia","A5:G157");
AUS3clean = cleanAgeSex(AUS3);


% AUSTRALIAN CAPITAL TERRITORY

ACT3 = extractABSData(file3,"Table 9.3","Australian Capital Territory","A5:G121");
ACT3clean = cleanAgeSex(ACT3);


% NEW SOUTH WALES

NSW3 = extractABSData(file4,"Table 2.3","New South Wales","A5:G152");
NSW3clean = cleanAgeSex(NSW3);


% NORTHERN TERRITORY

NT3 = extractABSData(file5,"Table 8.3","Northern Territory","A5:G128");
NT3clean = cleanAgeSex(NT3);


% QUEENSLAND

QLD3 = extractABSData(file6,"Table 4.3","Queensland","A5:G148");
QLD3clean = cleanAgeSex(QLD3);


% SOUTH AUSTRALIA

SA3 = extractABSData(file7,"Table 5.3","South Australia","A5:G132");
SA3clean = cleanAgeSex(SA3);


% TASMANIA

TAS3 = extractABSData(file8,"Table 7.3","Tasmania","A5:G122");
TAS3clean = cleanAgeSex(TAS3);


% VICTORIA

VIC3 = extractABSData(file9,"Table 3.3","Victoria","A5:G158");
VIC3clean = cleanAgeSex(VIC3);


% WESTERN AUSTRALIA

WA3 = extractABSData(file10,"Table 6.3","Western Australia","A5:G138");
WA3clean = cleanAgeSex(WA3);


% Combine jurisdictions

AgeSex = [AUS3clean; NSW3clean; VIC3clean; QLD3clean; SA3clean; ...
          WA3clean; TAS3clean; NT3clean; ACT3clean];


%% Section 2 - Regression Analysis
% Multiple linear regression is used to investigate how the published
% death rate varies with age group, sex and jurisdiction in 2024.
%
% Model:
%
% Rate ~ AgeGroup + Sex + Jurisdiction
%
% Australia and combined-sex "Persons" observations are excluded because
% they overlap with the individual jurisdiction and sex observations.


% Identify the top three causes of death for each age group in 2024

Top3Death = getTop3ByAge(AgeSex);
disp(Top3Death)


% Four representative causes are selected for further analysis based on
% their prominence across age groups and sufficient data coverage for
% regression and prediction.

selectedCauses = [
    "Intentional self-harm [suicide] (X60-X84, Y87.0)"
    "Ischaemic heart diseases (I20-I25)"
    "Dementia, including Alzheimer's disease (F01, F03, G30)"
    "Malignant neoplasm of trachea, bronchus and lung (C33, C34)"
];


Results = table;

for i = 1:length(selectedCauses)

    cause = selectedCauses(i);

    [mdl,D] = analyzeAgeSex(AgeSex,cause);

    Results = [Results; modelSummary(mdl,cause,"Age-Sex")];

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
% the response variable.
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
% The Age-Sex plot compares published death rates between males and females
% across age groups.

plotAgeSex(AgeSex,"Ischaemic heart diseases (I20-I25)");


%% Section 5 - Custom Functions
% Several custom functions stored in separate m-files are called by this
% script, including:
%
% extractABSData
% cleanAgeSex
% getTop3ByAge
% analyzeAgeSex
% analyzeModel
% modelSummary
% plotAgeSex
% trainLeadingCauseSVM
%
% These functions separate data loading, cleaning, regression modelling,
% visualisation and machine learning so that the analysis remains
% reproducible and easier to maintain.


%% Section 6 - Publishable MATLAB Script
% The complete analysis is contained in this script and the associated
% custom function files. The script loads and cleans the source data,
% performs the regression analysis, reports goodness-of-fit measures,
% generates the required figures and performs the machine learning
% investigation.


%% Part 2 Interpretation and Motivation for Part 3

% Part 2 models individual causes of death separately using regression.
% However, these models do not directly classify which cause is most likely
% to be the leading cause for a demographic group.
%
% Part 3 therefore treats leading cause of death as a multiclass
% classification problem. Age group, sex and jurisdiction are used as
% predictors.
%
% A regularized logistic classifier is first used as a linear baseline.
% MATLAB Classification Learner is then used to compare several machine
% learning classifiers using 5-fold cross-validation.
%
% A Medium Gaussian SVM is selected for further analysis because it
% produced the strongest validation performance among the tested models.


%% Part 3 - Advanced Prediction and Validation

%% 3.1 Multiclass Data Preparation

% Part 3 investigates whether demographic characteristics can be used to
% predict the leading cause of death for a demographic group.
%
% Aggregate observations and the All causes total are removed because they
% do not represent individual demographic groups or individual causes.

MLData = AgeSex(AgeSex.Jurisdiction ~= "Australia" & AgeSex.Sex ~= "Persons" & ...
    AgeSex.AgeGroup ~= "All persons" & AgeSex.Cause ~= "All causes", :);


% Each AgeGroup-Sex-Jurisdiction combination represents one demographic
% group.

X = unique(MLData(:,["AgeGroup","Sex","Jurisdiction"]),"rows");
nGroups = height(X);
LeadingCause = strings(nGroups,1);


% Find the cause with the largest number of deaths within each demographic
% group.

for i = 1:nGroups
    groupRows = string(MLData.AgeGroup) == string(X.AgeGroup(i)) & ...
        string(MLData.Sex) == string(X.Sex(i)) & ...
        string(MLData.Jurisdiction) == string(X.Jurisdiction(i));

    Group = MLData(groupRows,:);

    [~,maxIndex] = max(Group.Deaths);

    LeadingCause(i) = string(Group.Cause(maxIndex));

end


%% 3.2 Group Leading Causes

% The four causes investigated in Part 2 are retained as separate classes.
% Any other observed leading cause is grouped into an Other category.
%
% This prevents the classifier from having many classes with only a small
% number of observations while retaining the causes central to the project.

CauseClass = repmat("Other",nGroups,1);

for i = 1:nGroups

    if LeadingCause(i) == ...
            "Intentional self-harm [suicide] (X60-X84, Y87.0)"

        CauseClass(i) = "Suicide";

    elseif LeadingCause(i) == ...
            "Ischaemic heart diseases (I20-I25)"

        CauseClass(i) = "IHD";

    elseif LeadingCause(i) == ...
            "Dementia, including Alzheimer's disease (F01, F03, G30)"

        CauseClass(i) = "Dementia";

    elseif LeadingCause(i) == ...
            "Malignant neoplasm of trachea, bronchus and lung (C33, C34)"

        CauseClass(i) = "Lung cancer";

    end

end


CauseClass = categorical(CauseClass);


% Create the final machine learning table.

MLTable = X;

MLTable.AgeGroup = categorical(MLTable.AgeGroup);
MLTable.Sex = categorical(MLTable.Sex);
MLTable.Jurisdiction = categorical(MLTable.Jurisdiction);

MLTable.LeadingCause = categorical(CauseClass);


% Display the number of observations belonging to each class.

ClassCounts = countcats(MLTable.LeadingCause);
ClassSummary = table(categories(MLTable.LeadingCause), ...
    ClassCounts,'VariableNames',["Cause","N"]);
disp(ClassSummary)


%% 3.3 Regularized Multiclass Logistic Classification

% Leading cause is an unordered categorical response containing more than
% two classes, so a multiclass classification model is required.
%
% Error-correcting output codes (ECOC) combine several binary logistic
% classifiers to perform multiclass classification.
%
% Ridge regularization is used to reduce overfitting and improve stability,
% particularly because some leading causes occur much less frequently than
% others.

logisticTemplate = templateLinear('Learner','logistic','Regularization','ridge');
logisticModel = fitcecoc(MLTable,'LeadingCause', ...
    'Learners',logisticTemplate, 'Coding','onevsall', ...
    'CategoricalPredictors','all', 'FitPosterior',true, ...
    'Prior','empirical');

disp(logisticModel)


%% 3.4 Example Prediction

% The trained classifier can be used to predict the leading cause for a
% new demographic profile.
%
% Posterior probabilities describe the classifier's confidence that each
% class is the leading cause for that demographic group. They are not the
% probability that an individual person will die from that cause.

disp(categories(MLTable.AgeGroup))
disp(categories(MLTable.Sex))
disp(categories(MLTable.Jurisdiction))


Example = table(categorical("65–74 years",categories(MLTable.AgeGroup)), ...
    categorical("Male",categories(MLTable.Sex)), ...
    categorical("New South Wales",categories(MLTable.Jurisdiction)), ...
    'VariableNames',["AgeGroup","Sex","Jurisdiction"]);


[predictedCause,~,~,probabilities] = predict(logisticModel,Example);


Prediction = table(string(logisticModel.ClassNames), ...
    round(100*probabilities',2), 'VariableNames',["Cause","Probability"]);

disp(Prediction)

fprintf("\nPredicted leading cause: %s\n",string(predictedCause));


%% 3.5 Classification Learner Model

% Several classification models were trained and compared using MATLAB's
% Classification Learner with 5-fold cross-validation.
%
% The Medium Gaussian SVM produced the highest validation accuracy among
% the tested models. It uses a nonlinear Gaussian kernel, allowing the
% classifier to model more complex relationships between age group, sex
% and jurisdiction than the regularized logistic classifier.
%
% The model generated by Classification Learner is retrained here using
% the same MLTable so that the analysis remains reproducible from the main
% script.

rng(1)

[svmModel,svmValidationAccuracy,svmValidationPredictions] = ...
    trainLeadingCauseSVM(MLTable);

svmValidationAccuracy = 100 * svmValidationAccuracy;

fprintf("\nGaussian SVM 5-fold validation accuracy: %.1f%%\n", ...
    svmValidationAccuracy);


%% 3.6 SVM Example Prediction

% The same demographic profile used for the logistic classifier is passed
% to the selected SVM model.

[predictedSVMCause,svmScores] = svmModel.predictFcn(Example);

fprintf("\nSVM predicted leading cause: %s\n", ...
    string(predictedSVMCause));


%% 3.7 Validation Results

% Five-fold cross-validation estimates how well the model generalises to
% demographic groups not used to train each fold.
%
% The confusion matrix shows which leading causes are correctly identified
% and which classes are commonly confused.

figure
confusionchart(MLTable.LeadingCause,svmValidationPredictions);
title("Gaussian SVM Five-Fold Validation")


%% 3.8 Logistic and SVM Comparison

% The regularized logistic classifier is evaluated separately using
% 5-fold cross-validation so that its predictive performance can be
% compared with the Gaussian SVM selected using Classification Learner.

rng(1)

logisticTemplate = templateLinear('Learner','logistic', 'Regularization','ridge');

logisticCV = fitcecoc(MLTable,'LeadingCause', 'Learners',logisticTemplate, ...
    'Coding','onevsall','CategoricalPredictors','all', ...
    'Prior','empirical','KFold',5);

logisticAccuracy = 100 * (1 - kfoldLoss(logisticCV));


ModelComparison = table([logisticAccuracy; svmValidationAccuracy], ...
    'RowNames',["Regularized Logistic","Gaussian SVM"], ...
    'VariableNames',"ValidationAccuracy");

ModelComparison.ValidationAccuracy = round(ModelComparison.ValidationAccuracy,1);

disp(ModelComparison)


%% 3.9 Interpretation and Limitations

% The regularized logistic classifier achieved a 5-fold validation accuracy
% of 82.5%, while the Medium Gaussian SVM achieved 86.1%.
%
% The higher validation accuracy of the Gaussian SVM suggests that allowing
% nonlinear relationships between age group, sex and jurisdiction improves
% prediction of the leading cause compared with the linear logistic model.
%
% Classification Learner was used to compare multiple machine learning
% methods before selecting the Medium Gaussian SVM. The exported training
% function allows the selected model to be reproduced directly from the
% MATLAB script.
%
% The confusion matrix is used together with overall accuracy because the
% response classes are not equally represented. In particular, lung cancer
% contains fewer observations than the other classes, so its predictive
% performance should be interpreted more cautiously.
%
% Limitations:
%
% 1. The model predicts the leading cause for a demographic group rather
%    than an individual's probability of dying from a particular cause.
%
% 2. Predictions are based only on age group, sex and jurisdiction.
%    Individual factors such as medical history, lifestyle and
%    socioeconomic status are not available.
%
% 3. The response classes are imbalanced, particularly for lung cancer.
%
% 4. The data are aggregated ABS population statistics, so predictions
%    describe population-level patterns rather than individual medical risk.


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
