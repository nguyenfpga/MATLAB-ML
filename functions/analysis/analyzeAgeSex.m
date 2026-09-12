function [mdl,D] = analyzeAgeSex(AgeSex,cause)
D = AgeSex(AgeSex.Cause == cause & AgeSex.Sex ~= "Persons",:);
D.AgeGroup = categorical(D.AgeGroup);
D.Sex = categorical(D.Sex);
D.Jurisdiction = categorical(D.Jurisdiction);
mdl = analyzeModel(D, "Rate ~ AgeGroup + Sex + Jurisdiction");
end
