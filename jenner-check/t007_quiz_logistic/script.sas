/*
Adapted from HW8.sas (Sara O'Brien, BIOS645, 4/20/22) for the Jenner
compatibility bundle. Original read a course-quiz-question response
table via an external "bios645" libname; here it uses an inline mock
sample with the same seven-column layout (student, q13_y, q13_x,
q22_y, q22_x, q41_y, q41_x). The three simple logistic regressions
(one per quiz question) are unmodified from the original assignment.
*/

data quiz;
	input student q13_y q13_x q22_y q22_x q41_y q41_x;
	datalines;
1 1 -1.95 0 -0.43 1 -1.45
2 0 -1.07 0 -1.41 1 0.65
3 1 0.14 0 -0.35 1 -1.63
4 1 1.76 0 -1.21 0 -0.54
5 1 -1.16 0 0.34 1 1.81
6 1 -0.58 0 1.35 0 -1.88
7 1 1.47 0 -1.13 1 0.92
8 1 0.56 0 -1.83 0 -0.66
9 0 0.59 0 1.85 1 1.97
10 1 -0.77 0 0.5 1 0.7
11 0 -1.23 0 0.41 0 -1.62
12 1 1.64 1 1.97 0 -0.18
13 0 -0.22 1 0.25 0 -1.6
14 0 -1.52 0 -0.66 1 1.42
15 0 -0.01 0 -0.89 1 0.45
16 1 -1.85 0 -1.45 0 0.77
17 1 1.07 0 1.06 1 -0.61
18 1 -0.5 1 -1.3 0 -1.5
19 0 -1.8 1 -1.17 1 1.28
20 0 -1.26 1 0.78 1 1.44
21 0 0.1 0 -0.15 1 -0.13
22 0 -1.51 0 0.98 1 0.76
23 0 -1.34 0 -1.52 0 -1.44
24 0 -0.77 1 0.84 0 -1.03
25 0 0.94 0 -1.87 1 1.58
26 0 -1.19 0 -0.54 1 1.27
27 1 -1.21 0 -0.62 0 -0.53
28 0 -1.74 1 0.5 0 0.0
29 1 -0.89 0 -1.87 0 -0.81
30 1 -1.98 0 -0.48 0 -0.8
;
run;

* Question 13 simple logistic regression;
proc logistic data=quiz DESCENDING
			  PLOTS(ONLY)=(ODDSRATIO EFFECT ROC);
	MODEL  q13_y=q13_x;  * "DESCENDING" (above) means we model Y = 1;
run;

* Question 22 simple logistic regression;
proc logistic data=quiz DESCENDING
			  PLOTS(ONLY)=(ODDSRATIO EFFECT ROC);
	MODEL  q22_y=q22_x;
run;

* Question 41 simple logistic regression;
proc logistic data=quiz DESCENDING
			  PLOTS(ONLY)=(ODDSRATIO EFFECT ROC);
	MODEL  q41_y=q41_x;
run;
