function Tclean = cleanYearSex(T)
cause = string(T{:,1});
unit = string(T{:,2});
rows = find(unit == "no.");
values = str2double(string(table2cell(T(rows,3:32))));
n = length(rows);
% Make table
Jurisdiction = repelem(string(T.Jurisdiction(rows)),30);
Cause = repelem(cause(rows),30);
Year = repmat(repelem((2015:2024)',3),n,1);
Sex = repmat(repmat(["Male";"Female";"Persons"],10,1),n,1);
Deaths = reshape(values',[],1);
Tclean = table(Jurisdiction,Cause,Year,Sex,Deaths);
end