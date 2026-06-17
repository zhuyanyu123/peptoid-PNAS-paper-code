% Author: Yanyu Zhu
% Description: This code quantifies the distribution of membrane permeabilization 
%              times using Sytox Orange intensity data.
%
% Input:       An Excel file with a single column of membrane permeabilization times.
%
% Output:      1. A bar plot of the probability distribution of membrane permeabilization times .
%              2. A line plot of the cumulative distribution function of membrane permeabilization times.
%              3. Variables 'time', 'time_dist', and 'cdf' are
%                 saved to the MATLAB base workspace.

% 1. Load Data from Excel File, which contains the membrane
% permeabilization time (min)
[fileName, pathName] = uigetfile('*.xlsx', 'Select Excel file with permeabilization times');


fullFilePath = fullfile(pathName, fileName);
sytox = readmatrix(fullFilePath); % Reads all numeric data from the file into 'sytox'

% 2 Calculate Histogram and Distribution of Membrane Permeabilization Time
interval=1;

b=histc(sytox,0:interval:120);%max(sytox));

time_dist = b/sum(b);%sum(b);

%3. Calculate Cumulative Distribution Function (CDF)
cdf=zeros(1,size(time_dist,1));
cdf(1) = time_dist(1);
  
  for i = 2:size(time_dist,1)
     
     cdf(i) = cdf(i-1) + time_dist(i);
     
  end
  
% 4. Plot the Results

% Plot 1: Probability Distribution Function (Histogram)
figure('Name', 'Probability Distribution');
  bar(0:interval:120,time_dist);
  title('Distribution of Membrane Permeabilization Times');
  xlabel('Time (min)');
  ylabel('Probability');
  hold on;

% Plot 2: Cumulative Distribution Function  
  figure('Name', 'Cumulative Distribution');
  plot(0:interval:120,cdf,'Linewidth',3);
  title('Cumulative Distribution of Permeabilization Times');
  xlabel('Time (s)');
  ylabel('Fraction of Membrane Permeabilization');
  
% 5. Export Results to Workspace for further analysis 
  assignin('base','time',0:interval:120)
  assignin('base','time_dist',time_dist);
  assignin('base','cdf',cdf);

disp('Analysis complete.');