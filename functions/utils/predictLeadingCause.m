function [predictedCause, probabilityTable] = predictLeadingCause( ...
    svmModel, ageGroup, sex, jurisdiction)
%PREDICTLEADINGCAUSE Predict the leading cause for a demographic group.
%
% Usage:
%   [predictedCause, probabilityTable] = predictLeadingCause(svmModel)
%
%   [predictedCause, probabilityTable] = predictLeadingCause( ...
%       svmModel, "65–74 years", "Male", "New South Wales")
%
% Outputs:
%   predictedCause  - predicted leading-cause class
%   probabilityTable - estimated class probabilities in percent

%% Allowed predictor values

ageCategories = [
    "Under 1 year"
    "1–14 years"
    "15–24 years"
    "25–34 years"
    "35–44 years"
    "45–54 years"
    "55–64 years"
    "65–74 years"
    "75–84 years"
    "85–94 years"
    "95 years and over"
];

sexCategories = [
    "Female"
    "Male"
];

jurisdictionCategories = [
    "Australian Capital Territory"
    "New South Wales"
    "Northern Territory"
    "Queensland"
    "South Australia"
    "Tasmania"
    "Victoria"
    "Western Australia"
];


%% Interactive input if demographic values are not supplied

if nargin < 4

    fprintf("\nLeading Cause Prediction\n");
    fprintf("------------------------\n");

    fprintf("\nAge groups:\n");
    for i = 1:length(ageCategories)
        fprintf("%2d. %s\n",i,ageCategories(i));
    end

    ageChoice = input("\nChoose age group number: ");

    if ~isscalar(ageChoice) || ageChoice < 1 || ...
            ageChoice > length(ageCategories) || ageChoice ~= floor(ageChoice)
        error("Invalid age-group selection.");
    end

    ageGroup = ageCategories(ageChoice);


    fprintf("\nSex:\n");
    for i = 1:length(sexCategories)
        fprintf("%2d. %s\n",i,sexCategories(i));
    end

    sexChoice = input("\nChoose sex number: ");

    if ~isscalar(sexChoice) || sexChoice < 1 || ...
            sexChoice > length(sexCategories) || sexChoice ~= floor(sexChoice)
        error("Invalid sex selection.");
    end

    sex = sexCategories(sexChoice);


    fprintf("\nJurisdictions:\n");
    for i = 1:length(jurisdictionCategories)
        fprintf("%2d. %s\n",i,jurisdictionCategories(i));
    end

    jurisdictionChoice = input("\nChoose jurisdiction number: ");

    if ~isscalar(jurisdictionChoice) || jurisdictionChoice < 1 || ...
            jurisdictionChoice > length(jurisdictionCategories) || ...
            jurisdictionChoice ~= floor(jurisdictionChoice)

        error("Invalid jurisdiction selection.");
    end

    jurisdiction = jurisdictionCategories(jurisdictionChoice);

end


%% Validate direct function inputs

ageGroup = string(ageGroup);
sex = string(sex);
jurisdiction = string(jurisdiction);

if ~ismember(ageGroup,ageCategories)
    error("Invalid age group: %s",ageGroup);
end

if ~ismember(sex,sexCategories)
    error("Invalid sex: %s",sex);
end

if ~ismember(jurisdiction,jurisdictionCategories)
    error("Invalid jurisdiction: %s",jurisdiction);
end


%% Create predictor table

Input = table( ...
    categorical(ageGroup,ageCategories), ...
    categorical(sex,sexCategories), ...
    categorical(jurisdiction,jurisdictionCategories), ...
    'VariableNames',["AgeGroup","Sex","Jurisdiction"]);


%% Make prediction

[predictedCause,~,~,probabilities] = ...
    predict(svmModel.ClassificationSVM,Input);

classNames = string(svmModel.ClassificationSVM.ClassNames);

probabilityTable = table( ...
    classNames, ...
    round(100*probabilities',2), ...
    'VariableNames',["Cause","Probability"]);

fprintf("\nEstimated class probabilities\n");
disp(probabilityTable)

% Find probability of predicted class
predictedIndex = classNames == string(predictedCause);
predictedProbability = 100 * probabilities(predictedIndex);

fprintf("\n----------------------------------------\n");
fprintf("Predicted leading cause: %s\n", ...
    string(predictedCause));
fprintf("Estimated probability: %.2f%%\n", ...
    predictedProbability);
fprintf("----------------------------------------\n");

end
