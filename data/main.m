% Load data from the files into tables
file1 = "Revisions to causes of death, 2022F 2023R 2024PR.xlsx";
T2022 = extractABSData(file1,"Table 1","Australia","A6:M1964");
T2023 = extractABSData(file1,"Table 2","Australia","A6:M1964");
T2024 = extractABSData(file1,"Table 3","Australia","A6:M1964");

