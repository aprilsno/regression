/*
Adapted from HW3.sas (Sara O'Brien, BIOS645, 2/9/22) for the Jenner
compatibility bundle. Original read a state-level smoking/cancer-rate
table via an external "bios645" libname; here it uses an inline mock
sample with the same column layout (state, cig, blad, lung, kid,
leuk). The Cook's D outlier screen and the y-transformations (log,
reciprocal) are unmodified from the original assignment.
*/

data smokecancer;
	input state :$2. cig blad lung kid leuk;
	keep cig blad lung kid leuk;
	datalines;
AL 19.9 2.6 44.2 1.22 5.68
AK 20.5 2.23 43.17 1.11 5.17
AZ 16.0 2.36 32.39 3.48 3.62
AR 18.3 4.51 45.59 2.73 4.98
CA 29.6 2.19 67.9 1.87 3.72
CO 16.8 3.23 90.34 1.54 5.91
CT 24.6 3.49 52.42 1.19 3.3
DE 18.1 4.72 36.85 1.94 5.93
FL 21.8 3.2 50.49 3.1 4.22
GA 23.6 4.1 55.56 3.19 4.44
HI 29.7 2.47 61.06 3.27 3.76
ID 22.3 2.16 49.52 3.29 5.87
IL 28.1 3.25 62.13 2.78 5.9
IN 21.8 5.36 52.89 2.42 6.32
IA 15.9 4.81 35.74 3.98 7.11
KS 19.3 3.54 43.23 1.07 5.31
KY 17.5 2.47 29.69 3.3 3.65
LA 18.7 3.56 45.21 1.24 5.25
ME 23.2 5.53 53.83 3.59 4.39
MD 21.2 3.44 50.67 3.87 3.75
MA 17.6 2.93 32.69 2.45 5.95
MI 18.9 2.02 38.39 2.11 5.83
MN 29.3 4.76 61.78 2.85 6.38
MS 15.8 5.6 37.66 3.62 6.99
MO 20.9 3.6 37.55 2.9 3.31
MT 16.0 2.84 28.2 2.02 3.26
;
run;

* Create a scatterplot of lung on cig;
proc sgplot data = smokecancer;
	scatter x=cig y=lung;
	reg x=cig y=lung /NOMARKERS;
run;

* Run a simple regression of lung on cig;
proc reg data = smokecancer;
	model lung=cig;
run;

* Run another proc reg, creating an output dataset with the CD values;
proc reg data = smokecancer noprint;
	model lung=cig;
	output out=lung_CooksD COOKD=cd;
run;

* Print the values associated with CD > 4/N to determine which to exclude;
proc print data=lung_CooksD;
	where cd > 0.1538;
run;

* Regress lung on cig, excluding the outliers above;
proc reg data=lung_CooksD;
	model lung=cig;
	where cd < 0.1538;
run;

* Transform the y-values using the techniques discussed in class;
data smokecancer_transform;
	set lung_CooksD;
	lung_ln  = log(lung);
	lung_rcp = 1/lung;
run;

* Run regressions of the transformed lung on cig;
proc reg data=smokecancer_transform;
	model lung_ln=cig;
	where cd < 0.1538;
proc reg data=smokecancer_transform;
	model lung_rcp=cig;
	where cd < 0.1538;
run;
