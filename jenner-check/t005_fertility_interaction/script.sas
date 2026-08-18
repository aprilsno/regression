/*
Adapted from HW6.sas (Sara O'Brien, BIOS645, 3/2/22) for the Jenner
compatibility bundle. Original read a Swiss municipality fertility
table via an external "bios645" libname; here it uses an inline mock
sample with the same seven-column layout (municipality, fertility,
agriculture, examination, education, catholic, InfantMortality). The
interaction term, PROC CORR scatter matrix, and the interaction
regression model are unmodified from the original assignment.
*/

data fertility;
	input municipality :$20. fertility agriculture examination education catholic InfantMortality;
	interact = education*catholic; *create the interaction term;
	keep fertility agriculture examination education catholic InfantMortality interact;
	datalines;
Aarburg 54.69 79.0 33.5 22.4 8.4 19.5
Baden 72.92 47.4 8.9 5.6 44.5 13.5
Chur 83.8 7.0 7.6 18.0 42.1 18.2
Delemont 84.49 33.7 6.7 19.8 58.9 20.5
Einsiedeln 68.69 82.7 15.9 19.2 36.9 19.2
Frauenfeld 86.33 30.2 7.6 12.4 71.8 19.4
Grenchen 78.19 56.4 10.5 5.3 32.3 23.1
Herisau 86.95 14.1 8.0 1.9 27.6 19.2
Interlaken 81.48 31.5 16.1 7.9 30.5 22.4
Jonschwil 87.08 25.7 8.2 19.8 70.7 23.3
Kreuzlingen 75.17 48.6 32.6 15.2 94.5 12.7
Lachen 98.33 9.5 17.5 1.6 81.0 21.0
Martigny 78.29 69.4 33.5 13.9 98.8 22.0
Neuchatel 60.39 83.0 16.3 5.6 7.6 17.5
Olten 56.2 79.7 33.5 6.2 10.4 18.5
Payerne 78.2 48.5 29.4 7.1 42.2 24.4
Rapperswil 80.04 32.4 31.8 20.5 89.5 21.0
Sarnen 57.42 60.4 29.9 16.3 23.8 14.7
Thun 69.65 66.7 21.7 14.2 82.7 11.7
Uster 73.12 31.6 21.8 21.0 24.8 25.2
;
run;

* Visualize the data;
proc corr data=fertility plots=matrix(histogram nvar=all);
	var fertility agriculture examination education catholic InfantMortality;
run;

* 1. Fit a model with the interaction term;
proc reg data=fertility plots=(RESIDUALS(SMOOTH));
	model fertility=agriculture examination education catholic InfantMortality interact;
run;

* Run a proc means to look at Catholic data;
proc means data=fertility N MIN MEDIAN MAX MEAN STD SKEW KURT MAXDEC=3;
	var catholic;
run;

* We also need the means for the vars that are controlled for in the model;
proc means data=fertility N MIN MEDIAN MAX MEAN STD SKEW KURT MAXDEC=3;
	var agriculture examination InfantMortality;
run;

* 2. Fit two models: one regressing fertility on all the variables except education,
then on all the variables including education;

* Excluding education;
proc reg data=fertility plots=(RESIDUALS(SMOOTH));
	model fertility=agriculture examination catholic InfantMortality /VIF CLB;
run;

* Including education;
proc reg data=fertility plots=(RESIDUALS(SMOOTH));
	model fertility=agriculture examination education catholic InfantMortality /VIF;
run;
