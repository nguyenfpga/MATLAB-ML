function D = getYearSexCause(YearSex,cause)
% 1. Try exact cause name first
D = YearSex(YearSex.Cause == cause,:);
if ~isempty(D)
    return
end
% 2. Try matching the ICD definition instead of the wording
% Example:
% "Accidental poisoning (X40-X49)"
%                  -> "X40-X49"

token = regexp(cause,'\(([^()]*)\)$','tokens','once');
if isempty(token)
    error("Cannot find ICD code in: " + cause)
end
icd = string(token{1});
% Same ICD definition but possibly different wording
mask = endsWith(YearSex.Cause,"(" + icd + ")");
D = YearSex(mask,:);

if ~isempty(D)
    D.Cause(:) = cause;
    return
end


% 3. Causes that must be built from several ICD rows
switch cause

    case "Dementia, including Alzheimer's disease (F01, F03, G30)"
        codes = ["F01","F03","G30"];

    case "Malignant neoplasm of trachea, bronchus and lung (C33, C34)"
        codes = ["C33","C34"];

    case "Accidental poisoning (X40-X49)"
        codes = "X" + compose("%02d",40:49);

    case "Intentional self-harm [suicide] (X60-X84, Y87.0)"
        codes = ["X" + compose("%02d",60:84), "Y87.0"];

    case "Land transport accidents (V01-V89, Y85)"
        codes = ["V" + compose("%02d",1:89), "Y85"];

    otherwise
        error("No YearSex mapping for: " + cause)
end


% 4. Select ONLY the individual ICD rows
% This avoids accidentally adding parent totals as well.
mask = false(height(YearSex),1);

for i = 1:length(codes)
    mask = mask | endsWith(YearSex.Cause,"(" + codes(i) + ")");
end

A = YearSex(mask,:);

if isempty(A)
    error("No matching ICD rows found for: " + cause)
end


% 5. Combine component causes
D = groupsummary(A, ...
    ["Jurisdiction","Year","Sex"], ...
    "sum",["Deaths","DeathRatio"]);

D.GroupCount = [];

D.Properties.VariableNames{'sum_Deaths'} = 'Deaths';
D.Properties.VariableNames{'sum_DeathRatio'} = 'DeathRatio';

% Give the combined data its original leading-cause name
D.Cause = repmat(cause,height(D),1);

% Put columns in convenient order
D = D(:,["Jurisdiction","Year","Sex","Cause","Deaths","DeathRatio"]);

end