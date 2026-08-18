/*
Adapted from HW4.sas (Sara O'Brien, BIOS645, 2/16/22) for the Jenner
compatibility bundle. Original read a women's-steroid-levels-by-age
table via an external "bios645" libname; here it uses an inline mock
sample with the same two-column layout (steroid, age). The polynomial
regression, the do-loop y-hat generation, and the overlay scatter/
series plot are unmodified from the original assignment.
*/

data steroid;
	input steroid age;
	datalines;
21.185 15.7
22.571 23.7
22.212 16.6
13.219 11.1
24.286 18.7
8.959 9.6
10.217 9.5
22.379 19.8
23.211 24.7
23.913 19.1
10.811 10.7
20.986 17.0
12.632 11.2
6.437 8.5
21.797 15.5
22.554 16.8
22.341 16.5
20.454 15.8
23.001 25.0
24.099 22.3
16.91 13.4
15.551 12.9
23.506 21.0
23.094 22.4
23.23 24.3
;
run;

proc means data = steroid N MIN MEDIAN MAX MEAN STD SKEW KURT MAXDEC=3;
	VAR steroid age;
run;

* 2. Run a simple linear regression of steroid on age;
proc reg data = steroid;
	model steroid=age;
run;

* 3. Add a power to the model;
data steroid2;
	set steroid;
	age2 = age**2;
run;

* Run the regression again with both x terms;
proc reg data = steroid2 plots=(residuals(smooth));
	model steroid=age age2;
run;

* If we want to plot this model, we can calculate y-hats with a do loop,
insert them into a dataset, and overlay this on a scatterplot of the original values;
data y_hats;
	do i = 8 to 25 by 1;  * every .5, compute another y-hat;
		x_plot  = i;
		y_hat   = -26.32541 + 4.87357*x_plot + -0.11840*x_plot**2;
		drop i;
	   	output;
	end;
run;

data steroid2_plot_data;
	set steroid   y_hats;  * reads in 2 sets & stacks them;
run;

proc sgplot data=steroid2_plot_data;
	scatter x=age y=steroid;
	series  x=x_plot y=y_hat;
run;
