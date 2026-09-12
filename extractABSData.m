function T = extractABSData(filename, sheetname, region, range)
T = readtable(filename,"Sheet",sheetname,"Range",range,"ReadVariableNames",false);
T.Jurisdiction(:) = string(region);
end

% This is a function take in 4 arguments:
% - filename: Name of the file
% - sheetname: Which sheet inside the excel file to import data
% - region: Which is the region of the recorded data
% - range: Which range in the sheet to import data