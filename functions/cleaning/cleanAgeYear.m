function Tclean = cleanAgeYear(T)
name = string(T{:,1});
unit = string(T{:,2});
counts = str2double(string(table2cell(T(:,3:12))));
% Find age groups
age = strings(height(T),1);
currentAge = "";

for i = 1:height(T)-1
    if name(i+1) == "All causes"
        currentAge = name(i);
    end
    age(i) = currentAge;
end

age(end) = currentAge;

% Keep cause rows
rows = find(age ~= "" & unit == "no.");
n = length(rows);

Jurisdiction = repelem(string(T.Jurisdiction(rows)),10);
AgeGroup = repelem(age(rows),10);
Cause = repelem(name(rows),10);
Year = repmat((2015:2024)',n,1);
Deaths = reshape(counts(rows,:)',[],1);
Tclean = table(Jurisdiction,AgeGroup,Cause,Year,Deaths);
end