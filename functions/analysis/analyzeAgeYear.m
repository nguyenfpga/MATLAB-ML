function [mdl,D] = analyzeAgeYear(AgeYear,cause)
D = AgeYear(AgeYear.Cause == cause & AgeYear.Jurisdiction ~= "Australia" & ...
    AgeYear.AgeGroup ~= "All persons",:);
D.Year0 = D.Year - 2015;
D.AgeGroup = categorical(D.AgeGroup);
D.Jurisdiction = categorical(D.Jurisdiction);
mdl = analyzeModel(D, "DeathRatio ~ Year0+AgeGroup+Jurisdiction");
end

% I use Year0 for this function due to the fact that the data is from 2015
% to 2024 => We cannot make use of the intercept if we dont adjust it