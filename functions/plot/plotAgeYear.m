function plotAgeYear(AgeYear,cause)
% Goal: For one cause, how has its importance changed from 2015–2024 for different age groups?
D = AgeYear(AgeYear.Cause == cause & ...
            AgeYear.Jurisdiction == "Australia" & ...
            AgeYear.AgeGroup ~= "All persons",:);

ages = unique(D.AgeGroup,'stable');

figure
hold on

for i = 1:length(ages)

    A = D(D.AgeGroup == ages(i),:);

    plot(A.Year,A.DeathRatio,'-o', ...
        'DisplayName',ages(i));

end

hold off

xlabel("Year")
ylabel("Share of deaths (%)")
title(cause)
legend("Location","eastoutside")
grid on

end