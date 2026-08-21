/* Sample rows drawn from this repo's Clean_data.csv (columns produced by
   "exploring data.sas"'s recode step), inlined here in place of the
   original PROC IMPORT so the bundle is self-contained. Column layout and
   PROC logic below are otherwise unchanged from "Analysis and
   Demographics.sas". */
data work.trans;
	infile datalines dlm='|' missover;
	length race_id $20 gender_id $8 trans_status $8 education $30 hormone $8
	       smoking $30 ulcer $8 cancer $8 diabetes $8 pre_diabetes $8
	       arthritis $8 blood_clot $8 osteoporosis $8 thyroid $8
	       liver_disease $8 copd $8 crohns $8 insurance $12;
	input race_id $ gender_id $ trans_status $ education $ hormone $ age
	      smoking $ ulcer $ cancer $ diabetes $ pre_diabetes $ arthritis $
	      blood_clot $ osteoporosis $ thyroid $ liver_disease $ copd $
	      crohns $ insurance $ health_not_good;
	if hormone = '.' then call missing(hormone);
	datalines;
White|Cis Male|No|College graduate|.|62|Non-smoker|No|No|No|No|No|No|No|No|No|No|No|Yes|0
White|Trans Wo|Yes|technical/vocational school|Yes|33|Every day|No|Yes|No|No|No|No|No|Yes|No|No|No|No|5
White|Cis Male|No|College graduate|.|72|Not at all|No|No|No|Yes|No|No|No|No|No|No|No|Yes|0
White|Cis Male|No|College graduate|.|70|Non-smoker|No|No|No|No|No|No|No|No|No|No|No|Yes|0
White|Trans Wo|Yes|Some college|No|21|Some Days|No|No|No|No|No|No|No|No|No|No|No|Yes|4
Asian|Cis Fema|No|Post graduate work or degree|.|29|Non-smoker|No|No|No|No|No|No|No|Yes|No|No|No|Yes|0
White|Cis Fema|No|Some college|.|40|Not at all|No|No|No|No|No|No|No|No|No|No|No|Yes|30
White|Non-bina|Yes|technical/vocational school|No|29|Not at all|Yes|No|No|No|Yes|No|No|No|No|No|No|Yes|3
White|Trans Wo|Yes|Post graduate work or degree|No|61|Not at all|No|No|No|No|No|No|No|Yes|No|No|No|Yes|3
White|Trans Ma|Yes|Some college|Yes|35|Non-smoker|No|No|No|No|No|No|No|Yes|No|No|No|Yes|14
White|Cis Fema|No|College graduate|.|42|Every day|No|No|No|No|No|No|No|Yes|No|No|No|Yes|1
White|Trans Wo|Yes|College graduate|Yes|30|Not at all|No|No|No|No|No|No|No|No|No|No|No|Yes|5
White|Cis Fema|No|Some college|.|72|Every day|No|No|No|No|Yes|No|Yes|No|No|No|No|Yes|15
White|Cis Fema|No|Some college|.|72|Non-smoker|No|Yes|Yes|No|Yes|No|No|No|No|No|No|Yes|0
White|Cis Fema|No|High school degree or diploma|.|72|Not at all|No|No|No|No|Yes|No|No|No|No|No|No|Yes|30
White|Non-bina|Yes|Post graduate work or degree|Yes|31|Non-smoker|No|No|No|No|No|No|No|No|No|No|No|No|5
White|Trans Ma|Yes|Post graduate work or degree|Yes|34|Not at all|No|No|No|No|No|No|No|Yes|No|No|No|Yes|5
Multirace|Cis Fema|No|High school degree or diploma|.|58|Every day|No|No|No|No|Yes|No|No|No|Yes|Yes|No|Yes|0
Black/AA|Trans Wo|Yes|College graduate|Yes|52|Non-smoker|No|No|No|No|Yes|No|No|No|No|No|No|Yes|99
Hispanic/|Cis Male|No|Some college|.|20|Non-smoker|No|No|No|No|No|No|No|No|No|No|No|Yes|0
White|Cis Fema|No|Post graduate work or degree|.|72|Non-smoker|No|No|No|No|No|No|Yes|No|No|No|No|Yes|0
White|Trans Wo|Yes|College graduate|Yes|28|Non-smoker|No|No|No|No|No|No|No|No|No|No|No|Yes|99
White|Cis Fema|No|Post graduate work or degree|.|47|Non-smoker|No|No|No|No|Yes|No|No|Yes|No|No|No|Yes|1
White|Trans Wo|Yes|High school degree or diploma|No|72|Non-smoker|No|No|Yes|No|Yes|Yes|Yes|No|No|No|No|Yes|30
White|Trans Ma|Yes|technical/vocational school|Yes|49|Non-smoker|No|No|No|No|Yes|No|No|Yes|No|No|No|Yes|7
White|Cis Male|No|College graduate|.|71|Non-smoker|No|Yes|Yes|Yes|Yes|Yes|No|Yes|No|No|No|Yes|3
Multirace|Trans Ma|Yes|Some college|No|64|Not at all|No|No|No|No|No|No|No|Yes|No|No|No|Yes|99
White|Trans Wo|Yes|High school degree or diploma|Yes|53|Every day|No|No|No|No|No|No|No|No|No|No|No|No|99
White|Cis Male|No|Post graduate work or degree|.|66|Non-smoker|No|No|Yes|No|No|No|No|No|Yes|No|No|Yes|0
White|Non-bina|Yes|Some college|No|22|Non-smoker|No|No|No|No|No|No|No|No|No|No|Ye|Yes|7
;
run;

/* check contents */
proc contents data = work.trans;
run;

/* demographic variables */
proc freq data = work.trans;
tables race_id * gender_id race_id * trans_status / norow nocum;
run;

proc freq data = work.trans order=data;
tables education * gender_id education * trans_status / norow ;
run;

proc freq data = work.trans order=data;
tables hormone * gender_id hormone * trans_status / norow ;
run;

proc means data = work.trans n mean std maxdec = 2;
var age;
run;

proc means data = work.trans n mean std maxdec = 2;
class gender_id;
var age;
run;

proc means data = work.trans n mean std maxdec = 2;
class trans_status;
var age;
run;

/* health variables */
proc freq data = work.trans;
tables smoking * gender_id smoking * trans_status smoking / norow nocum ;
run;

proc freq data = work.trans;
tables (ulcer cancer diabetes pre_diabetes arthritis blood_clot) * trans_status
		(ulcer cancer diabetes pre_diabetes arthritis blood_clot) * gender_id / norow nocum;
run;

/* logistic regression for odds ratios */
proc logistic data=work.trans descending;
  class trans_status(ref = "No");
  model ulcer = age trans_status;
run;

proc logistic data=work.trans descending;
  class trans_status(ref = "No");
  model cancer = age trans_status;
run;

proc logistic data=work.trans descending;
  class trans_status(ref = "No");
  model diabetes = age trans_status;
run;

proc logistic data=work.trans descending;
  class trans_status(ref = "No");
  model osteoporosis = trans_status;
run;

proc logistic data=work.trans descending;
  class trans_status(ref = "No");
  model thyroid = trans_status;
run;

/* Interactions */

/* Logistic Regresstion: Health Condition = transgender status + insurance + transgender status * insurance */
proc logistic data=work.trans descending;
  class trans_status(ref="No") insurance;
  model ulcer = trans_status insurance trans_status*insurance / clparm=wald;
run;

/* linear regression */

/* look at data distribution */
proc univariate data=work.trans;
	where health_not_good <= 30;
    var health_not_good;
    histogram health_not_good;
run;

/*linear regression with trans_status as predictor variable */
proc glm data = work.trans;
where health_not_good <= 30;
class trans_status(ref="No");
model health_not_good = age trans_status /solution clparm;
run;

proc means data = work.trans maxdec = 2;
where health_not_good <= 30;
class trans_status;
var health_not_good;
run;
