function Tclean = cleanAgeSex(T)
name = string(T{:,1});
numbers = str2double(string(table2cell(T(:,2:4))));
rates = str2double(string(table2cell(T(:,5:7))));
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

% Keep rows containing actual data
rows = find(age ~= "" & any(~isnan(numbers),2));
n = length(rows);

Jurisdiction = repelem(string(T.Jurisdiction(rows)),3);
AgeGroup = repelem(age(rows),3);
Cause = repelem(name(rows),3);
Sex = repmat(["Male";"Female";"Persons"],n,1);
Deaths = reshape(numbers(rows,:)',[],1);
Rate = reshape(rates(rows,:)',[],1);
Tclean = table(Jurisdiction,AgeGroup,Cause,Sex,Deaths,Rate);
end