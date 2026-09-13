function [mdl,D] = analyzeAgeSex(AgeSex,cause)
D = AgeSex(AgeSex.Cause == cause & AgeSex.Sex ~= "Persons" & ...
           AgeSex.Jurisdiction ~= "Australia" & AgeSex.AgeGroup ~= "All persons",:);
% Remove rows where ABS did not publish a rate
D = rmmissing(D,"DataVariables","Rate");
D.AgeGroup = categorical(D.AgeGroup);
D.Sex = categorical(D.Sex);
D.Jurisdiction = categorical(D.Jurisdiction);
mdl = analyzeModel(D, "Rate ~ AgeGroup + Sex + Jurisdiction");
end
