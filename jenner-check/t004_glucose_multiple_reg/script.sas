/*
Adapted from HW5.sas (Sara O'Brien, BIOS645, 2/22/22) for the Jenner
compatibility bundle. Original read a fasting-glucose study extract
via an external "bios645" libname; here it uses an inline, fully
synthetic sample with the same six-column layout (glucose,
pregnancies, dia_bp, skin_fold, bmi, age) rather than any real
individual-level health record. The descriptive pass, the PROC CORR
scatter matrix, the multiple regression, and the Cook's D outlier
screen are unmodified from the original assignment.
*/

data glucose;
	input glucose pregnancies dia_bp skin_fold bmi age;
	datalines;
154.6 10 57 43 21.8 33
150.6 8 73 19 32.7 27
147.8 5 72 16 36.8 40
164.6 9 67 14 40.2 28
147.4 6 59 16 28.5 27
175.8 6 80 38 34.1 40
168.2 8 65 36 24.4 55
149.7 1 68 34 23.4 29
171.0 1 90 39 19.2 50
174.9 9 62 43 30.0 53
160.0 6 89 21 39.5 36
172.7 7 79 38 21.6 37
161.7 7 73 38 28.3 31
147.5 4 74 12 20.8 40
157.3 6 61 39 20.5 53
143.1 0 66 37 33.9 25
156.5 2 82 28 39.3 28
149.2 7 59 37 33.9 30
175.7 6 94 28 40.9 23
158.8 9 77 26 23.8 53
142.0 0 72 23 20.5 39
171.4 8 63 30 37.5 37
173.2 4 88 28 33.9 57
163.3 7 58 24 22.6 50
158.7 1 87 16 25.0 50
180.6 10 75 31 27.5 49
158.3 5 61 43 29.3 60
163.7 5 60 30 29.0 50
159.3 5 57 28 25.0 26
140.0 6 57 20 22.8 56
;
run;

proc means data = glucose N MIN MEDIAN MAX MEAN STD SKEW KURT MAXDEC=3;
	var glucose pregnancies dia_bp skin_fold bmi age;
run;

proc sgplot data = glucose;
	scatter X=bmi Y=glucose;
	reg     X=bmi Y=glucose /NOMARKERS;
	loess   X=bmi Y=glucose /NOMARKERS;
run;

* We can also make a matrix to look at marginal & bivariate distributions;
proc corr data = glucose PLOTS=MATRIX(HISTOGRAM) plots(maxpoints=NONE);
	var glucose pregnancies dia_bp skin_fold bmi age;
run;

* Let's run a multiple regression of glucose on the other variables;
proc reg data = glucose plots=(residuals(smooth));
	model glucose=pregnancies dia_bp skin_fold bmi age;
	output out = glucose_CooksD COOKD=cd;
run;

* Sort the Cook's D data to determine which glucose value is associated
with the highest Cook's D in the diagnostic plot;
proc sort data=glucose_CooksD;
	by cd;
run;

proc print data=glucose_CooksD;
	where cd > 0.15;
run;

* Exclude the flagged observation and re-fit;
proc reg data = glucose_CooksD plots=(residuals(smooth));
	model glucose=pregnancies dia_bp skin_fold bmi age;
	where cd < 0.3;
run;
