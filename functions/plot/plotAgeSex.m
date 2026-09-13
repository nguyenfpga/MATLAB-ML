function plotAgeSex(AgeSex,cause)
% Goal: In 2024, how does the death rate for this cause vary with age and sex?
D = AgeSex(AgeSex.Cause == cause & AgeSex.Jurisdiction == "Australia" & ...
    AgeSex.Sex ~= "Persons" & AgeSex.AgeGroup ~= "All persons",:);
M = D(D.Sex == "Male",:);
F = D(D.Sex == "Female",:);
ages = unique(D.AgeGroup,'stable'); % Make age group in the same order
maleRate = zeros(length(ages),1);
femaleRate = zeros(length(ages),1);

for i = 1:length(ages)

    m = M(M.AgeGroup == ages(i),:);
    f = F(F.AgeGroup == ages(i),:);

    if ~isempty(m)
        maleRate(i) = m.Rate(1);
    else
        maleRate(i) = NaN;
    end

    if ~isempty(f)
        femaleRate(i) = f.Rate(1);
    else
        femaleRate(i) = NaN;
    end

end

Y = [maleRate femaleRate];

figure

bar(Y)

xticks(1:length(ages))
xticklabels(ages)
xtickangle(45)

xlabel("Age group")
ylabel("Death rate")
title(cause)
legend("Male","Female","Location","best")
grid on