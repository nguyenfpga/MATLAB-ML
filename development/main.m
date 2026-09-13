%% Setup
root = fileparts(fileparts(mfilename("fullpath")));
addpath(genpath(fullfile(root,"functions")));
data = @(name) fullfile(root,"data",name);
% Load data from the files into tables
% FILE NAME
file1  = data("Revisions to causes of death, 2022F 2023R 2024PR.xlsx");
file2  = data("Underlying causes of death (Australia).xlsx");
file3  = data("Underlying causes of death (Australian Capital Territory).xlsx");
file4  = data("Underlying causes of death (New South Wales).xlsx");
file5  = data("Underlying causes of death (Northern Territory).xlsx");
file6  = data("Underlying causes of death (Queensland).xlsx");
file7  = data("Underlying causes of death (South Australia).xlsx");
file8  = data("Underlying causes of death (Tasmania).xlsx");
file9  = data("Underlying causes of death (Victoria).xlsx");
file10 = data("Underlying causes of death (Western Australia).xlsx");

%% Section 1

% AUS DATA
AUS2 = extractABSData(file2,"Table 1.2","Australia","A5:AF1959"); % year + sex
AUS3 = extractABSData(file2,"Table 1.3","Australia","A5:G157"); % age + sex (2024)
AUS4 = extractABSData(file2,"Table 1.4","Australia","A5:L73"); % age + year

AUS2clean = cleanYearSex(AUS2);
AUS3clean = cleanAgeSex(AUS3);
AUS4clean = cleanAgeYear(AUS4);


% ACT DATA
ACT2 = extractABSData(file3,"Table 9.2","Australian Capital Territory","A5:AF1961");% year + sex
ACT3 = extractABSData(file3,"Table 9.3","Australian Capital Territory","A5:G121");% age + sex (2024)
ACT4 = extractABSData(file3,"Table 9.4","Australian Capital Territory","A5:L66");% age + year

ACT2clean = cleanYearSex(ACT2);
ACT3clean = cleanAgeSex(ACT3);
ACT4clean = cleanAgeYear(ACT4);


% NSW DATA
NSW2 = extractABSData(file4,"Table 2.2","New South Wales","A5:AF1961");% year + sex
NSW3 = extractABSData(file4,"Table 2.3","New South Wales","A5:G152");% age + sex (2024)
NSW4 = extractABSData(file4,"Table 2.4","New South Wales","A5:L75");% age + year

NSW2clean = cleanYearSex(NSW2);
NSW3clean = cleanAgeSex(NSW3);
NSW4clean = cleanAgeYear(NSW4);

% NORTHERN TERRITORY DATA
NT2 = extractABSData(file5,"Table 8.2","Northern Territory","A5:AF1961");% year + sex
NT3 = extractABSData(file5,"Table 8.3","Northern Territory","A5:G128");% age + sex (2024)
NT4 = extractABSData(file5,"Table 8.4","Northern Territory","A5:L66");% age + year

NT2clean = cleanYearSex(NT2);
NT3clean = cleanAgeSex(NT3);
NT4clean = cleanAgeYear(NT4);


% QUEENSLAND DATA
QLD2 = extractABSData(file6,"Table 4.2","Queensland","A5:AF1962");% year + sex
QLD3 = extractABSData(file6,"Table 4.3","Queensland","A5:G148");% age + sex (2024)
QLD4 = extractABSData(file6,"Table 4.4","Queensland","A5:L76");% age + year

QLD2clean = cleanYearSex(QLD2);
QLD3clean = cleanAgeSex(QLD3);
QLD4clean = cleanAgeYear(QLD4);


% SOUTH AUSTRALIA DATA
SA2 = extractABSData(file7,"Table 5.2","South Australia","A5:AF1961");% year + sex
SA3 = extractABSData(file7,"Table 5.3","South Australia","A5:G132");% age + sex (2024)
SA4 = extractABSData(file7,"Table 5.4","South Australia","A5:L70");% age + year

SA2clean = cleanYearSex(SA2);
SA3clean = cleanAgeSex(SA3);
SA4clean = cleanAgeYear(SA4);


% TASMANIA DATA
TAS2 = extractABSData(file8,"Table 7.2","Tasmania","A5:AF1961");% year + sex
TAS3 = extractABSData(file8,"Table 7.3","Tasmania","A5:G122");% age + sex (2024)
TAS4 = extractABSData(file8,"Table 7.4","Tasmania","A5:L68");% age + year

TAS2clean = cleanYearSex(TAS2);
TAS3clean = cleanAgeSex(TAS3);
TAS4clean = cleanAgeYear(TAS4);


% VICTORIA DATA
VIC2 = extractABSData(file9,"Table 3.2","Victoria","A5:AF1961");% year + sex
VIC3 = extractABSData(file9,"Table 3.3","Victoria","A5:G158");% age + sex (2024)
VIC4 = extractABSData(file9,"Table 3.4","Victoria","A5:L75");% age + year

VIC2clean = cleanYearSex(VIC2);
VIC3clean = cleanAgeSex(VIC3);
VIC4clean = cleanAgeYear(VIC4);


% WESTERN AUSTRALIA DATA
WA2 = extractABSData(file10,"Table 6.2","Western Australia","A5:AF1962");% year + sex
WA3 = extractABSData(file10,"Table 6.3","Western Australia","A5:G138");% age + sex (2024)
WA4 = extractABSData(file10,"Table 6.4","Western Australia","A5:L75");% age + year

WA2clean = cleanYearSex(WA2);
WA3clean = cleanAgeSex(WA3);
WA4clean = cleanAgeYear(WA4);


YearSex = [AUS2clean;NSW2clean; VIC2clean; QLD2clean; SA2clean; WA2clean; TAS2clean; NT2clean; ACT2clean];
AgeSex = [AUS3clean;NSW3clean; VIC3clean; QLD3clean; SA3clean; WA3clean; TAS3clean; NT3clean; ACT3clean];
AgeYear = [AUS4clean;NSW4clean; VIC4clean; QLD4clean; SA4clean; WA4clean; TAS4clean; NT4clean; ACT4clean];
% These are 3 major sets we will analyze to find the relationship of deaths
% rate among Year-Sex/Age-Sex/Age-Year.

%% Section 2

% We will process a variable type called DeathRatio = 100 * Numbers of
% Cause / Total Deaths
% This will give more insights than only analyze the number of deaths for
% each cause.

% Create DeathRatio for YearSex
total = YearSex(YearSex.Cause == "Total deaths", ["Jurisdiction","Year","Sex","Deaths"]);
total = renamevars(total,"Deaths","AllDeaths");
YearSex = innerjoin(YearSex,total, "Keys",["Jurisdiction","Year","Sex"]);
YearSex.DeathRatio = 100 * YearSex.Deaths ./ YearSex.AllDeaths;

% Create DeathRatio for AgeYear
total = AgeYear(AgeYear.Cause == "All causes", ["Jurisdiction","Year","AgeGroup","Deaths"]);
total = renamevars(total,"Deaths","AllDeaths");
AgeYear = innerjoin(AgeYear,total, "Keys",["Jurisdiction","Year","AgeGroup"]);
AgeYear.DeathRatio = 100 * AgeYear.Deaths ./ AgeYear.AllDeaths;


Top3Death = getTop3ByAge(AgeSex);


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

disp(Results)

