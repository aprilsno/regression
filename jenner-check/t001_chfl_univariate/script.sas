/*
Adapted from HW1.sas (Sara O'Brien, BIOS645, 1/26/22) for the Jenner
compatibility bundle. Original read a Chinese health & family life
survey extract via an external "bios645" libname and wrote an RTF to a
hardcoded student home directory; here the same PROC FREQ / PROC
UNIVARIATE / PROC SGPLOT / PROC CORR / PROC MEANS logic runs against a
small inline mock sample with the same column layout, and ODS RTF /
libname have been dropped so the run is self-contained. Everything
after the DATA step below is unmodified from the original assignment.
*/

data chfl;
	input R_region :$13. R_age    R_edu :$10. R_income R_health :$9. R_height
          R_happy  :$15. A_height A_edu :$10. A_income;
	datalines;
NorthChina 23 Graduate 2926 Good 154.9 VeryHappy 167.4 Graduate 2912
WestChina 24 College 2183 Good 155.1 VeryHappy 165.6 College 5636
SouthChina 50 Graduate 2939 Good 166.7 Happy 181.1 HighSchool 4476
SouthChina 35 HighSchool 2218 Good 158.4 Content 184.5 Graduate 4366
NorthChina 51 Graduate 2311 Fair 151.7 Content 184.1 Graduate 5162
SouthChina 26 College 4508 Good 167.0 Happy 184.7 College 5313
EastChina 51 Graduate 3294 Good 158.1 Happy 180.4 Graduate 2784
SouthChina 37 College 3693 Fair 155.9 VeryHappy 180.8 College 4856
NorthChina 36 College 5097 Fair 158.8 Happy 169.9 Graduate 4777
SouthChina 53 HighSchool 4433 Fair 153.1 Happy 170.7 Graduate 4352
WestChina 47 HighSchool 2698 Good 161.2 Happy 182.4 College 3452
SouthChina 49 Graduate 2060 Fair 158.4 Content 177.2 Graduate 2294
NorthChina 39 Graduate 3193 Good 156.5 Happy 175.4 Graduate 4357
SouthChina 54 College 4361 Fair 168.5 VeryHappy 179.0 College 5263
SouthChina 55 College 4253 Fair 160.7 Happy 186.4 HighSchool 4161
NorthChina 37 Graduate 2122 Good 166.1 Happy 187.5 Graduate 3230
SouthChina 52 Graduate 2476 Fair 161.6 VeryHappy 174.7 College 3847
EastChina 47 Graduate 4461 Fair 159.6 VeryHappy 175.4 College 4040
NorthChina 43 College 4209 Excellent 155.1 Happy 165.2 Graduate 2682
SouthChina 26 College 3153 Good 161.3 Content 180.4 College 3283
;
run;

* Univariate descriptives and plot for region;
proc freq data = chfl;
	title "1. Univariate stats for woman's region";
	table R_region;
run;

proc sgplot data = chfl;
	title "Vertical bar graph of woman's region";
	vbar R_region;
run;

* Univariate descriptives and plot for age;
proc univariate data = chfl;
	title "2. Univariate stats for woman's age";
	var R_age;
run;

proc sgplot data = chfl;
	title "Histogram of woman's age";
	histogram R_age;
run;

* Univariate descriptives and plot for edu;
proc freq data = chfl;
	title "3. Univariate stats for woman's education level";
	table R_edu;
run;

* Continuous bivariate summary and plot for income (woman) and income (partner);
proc corr data = chfl NOSIMPLE;
	title "Bivariate summary of woman's income and partner's income";
	var R_income A_income;
run;

proc sgplot data = chfl;
	title "Scatterplot of woman's income vs partner's income";
	scatter X = R_income Y = A_income;
	reg X = R_income Y = A_income;
run;

* Categorical bivariate summary for health and happy;
proc freq data = chfl;
	title "Bivariate summary of woman's health and happiness";
	tables R_health*R_happy / NOROW NOCOL NOPCT;
run;

* Categorical / continuous bivariate summary and plot for income and happy;
proc means data = chfl N MIN MEDIAN MAX MEAN STD SKEW KURT MAXDEC=3;
	title "Bivariate summary of woman's income and happiness";
	var R_income;
	class R_happy;
run;
