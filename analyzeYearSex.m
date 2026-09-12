function [mdl,D] = analyzeYearSex(YearSex,cause)
D = YearSex(YearSex.Cause == cause & YearSex.Sex ~= "Persons" & ...
            YearSex.Jurisdiction ~= "Australia",:);
if height(D) == 0
    fprintf("No YearSex data for: %s\n",cause);
    mdl = [];
    return
end
D.Year0 = D.Year - 2015;
D.Sex = categorical(D.Sex);
D.Jurisdiction = categorical(D.Jurisdiction);
mdl = analyzeModel(D,"DeathRatio ~ Year0 + Sex + Jurisdiction");

end

% I use Year0 for this function due to the fact that the data is from 2015
% to 2024 => We cannot make use of the intercept if we dont adjust it