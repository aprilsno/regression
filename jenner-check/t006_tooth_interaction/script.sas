/*
Adapted from HW7.sas (Sara O'Brien, BIOS645, 3/22/22) for the Jenner
compatibility bundle. Original read a guinea-pig tooth-growth table
via an external "bios645" libname; here it uses an inline mock sample
with the same three-column layout (length, type, dose). The
dummy-variable construction, the vc*dose interaction term, and the
full interaction regression model are unmodified from the original
assignment.
*/

data tooth;
	input length type :$2. dose;
	* Create a dummy variable;
	if type='VC' then vc = 1;
		           else vc = 0;
	interaction = vc*dose;
	datalines;
9.35 VC 0.5
8.54 VC 0.5
10.53 VC 0.5
8.31 VC 0.5
9.19 VC 0.5
8.53 VC 0.5
14.67 VC 1.0
16.91 VC 1.0
13.43 VC 1.0
14.79 VC 1.0
13.91 VC 1.0
14.41 VC 1.0
28.72 VC 2.0
26.04 VC 2.0
27.16 VC 2.0
26.4 VC 2.0
27.65 VC 2.0
26.52 VC 2.0
14.14 OJ 0.5
15.19 OJ 0.5
15.09 OJ 0.5
16.63 OJ 0.5
15.71 OJ 0.5
14.24 OJ 0.5
20.06 OJ 1.0
18.55 OJ 1.0
19.41 OJ 1.0
18.24 OJ 1.0
19.0 OJ 1.0
20.51 OJ 1.0
27.24 OJ 2.0
28.18 OJ 2.0
28.2 OJ 2.0
27.52 OJ 2.0
27.75 OJ 2.0
26.76 OJ 2.0
;
run;

proc freq data=tooth;
	TABLES vc*type /NOROW NOCOL NOPERCENT;
run;

proc sgplot data=tooth;
	SCATTER X=dose Y=length /GROUP=vc;
run;

proc means data=tooth
           N MIN MEDIAN MAX MEAN STD SKEW KURT MAXDEC=3;
	VAR   length;
	CLASS vc;  * conditional descriptives, length by type;
run;

* Run a full model;
proc reg data=tooth PLOTS=(RESIDUALS(SMOOTH));
	model length = vc dose interaction /VIF;
run;
