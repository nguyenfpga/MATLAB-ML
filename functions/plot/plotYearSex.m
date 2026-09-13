function plotYearSex(YearSex,cause)
% Goal: For one cause, how has its share of deaths changed from 2015–2024 for males vs females nationally?
D = getYearSexCause(YearSex,cause);
D = D(D.Jurisdiction == "Australia" & D.Sex ~= "Persons",:);

M = D(D.Sex == "Male",:);
F = D(D.Sex == "Female",:);

figure
plot(M.Year,M.DeathRatio,"-o")
hold on
plot(F.Year,F.DeathRatio,"-o")
hold off

xlabel("Year")
ylabel("Share of Death(%)")
title(cause)
legend("Male","Female","Location","best")
grid on

end
