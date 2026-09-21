function T = buildCauseMLTable(X,Y,causeList)

% Convert grouped cause counts into a weighted classification table.
%
% Each demographic group appears once for every selected cause.
% Death count is used as the observation weight.

nGroups = height(X);
nCauses = length(causeList);

AgeGroup = repelem(X.AgeGroup,nCauses);
Sex = repelem(X.Sex,nCauses);
Jurisdiction = repelem(X.Jurisdiction,nCauses);

Cause = categorical(repmat(causeList,nGroups,1));

Weight = reshape(Y',[],1);

T = table(AgeGroup,Sex,Jurisdiction,Cause,Weight);

T = T(T.Weight > 0,:);

end