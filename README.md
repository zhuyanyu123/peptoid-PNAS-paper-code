# Code for: Antimicrobial peptoids pass rapidly through bacterial membranes and flocculate ribosomes and DNA: A single-cell
fluorescence study

## Description
This repository contains the MATLAB code used for the analysis in the paper "Antimicrobial peptoids pass rapidly through bacterial membranes and flocculate ribosomes and DNA: A single-cell fluorescence study". 

## Requirements
*   MATLAB 

## Input Data Format

The script requires an Excel file (`.xlsx`) containing the experimental data. The file should be formatted as follows:

*   The data must be in a single column.
*   This column should contain only the numerical values of the permeabilization times, determined from Sytox Orange intensity.
*   Do not include a header row or any other text in the file.

## Usage
1.  Open MATLAB.
2.  Run the 'SytoxOrange_permeabilization_time.m' file. 
3.  The script will load Excel data and calculate the distribution, generate two plots (PDF and CDF), and save the results to the MATLAB workspace.

## Citation
If you use this code in your research, please cite our paper and the software itself using the DOI provided on the Zenodo page.
