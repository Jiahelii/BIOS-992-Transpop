/* Sample rows drawn from this repo's Clean_data.csv (columns produced by
   "exploring data.sas"'s recode step), inlined here in place of the
   original PROC IMPORT so the bundle is self-contained. The race
   recode DATA step and the PROC FREQ cross-tabs below are otherwise
   unchanged from "Updated Analysis w Race.sas"; a subset of the
   near-duplicate stratified FREQ blocks (trans/cis x hormone x surgery x
   provider, each repeated for race_new and race_dicot) was kept to
   represent the technique without repeating the same tabulation ~16 times. */
data work.trans;
	infile datalines dlm='|' missover;
	length race_id $20 trans_status $8 hormone $8 surgery $12 provider $8
	       hypertension $8 cholesterol $8 heart_condition $8 heart_attack $8
	       emphysema $8 athsma $8 ulcer $8 cancer $8 diabetes $8
	       pre_diabetes $8 arthritis $8 blood_clot $8 osteoporosis $8
	       thyroid $8 liver_disease $8 copd $8 crohns $8;
	input race_id $ trans_status $ hormone $ surgery $ provider $
	      hypertension $ cholesterol $ heart_condition $ heart_attack $
	      emphysema $ athsma $ ulcer $ cancer $ diabetes $ pre_diabetes $
	      arthritis $ blood_clot $ osteoporosis $ thyroid $ liver_disease $
	      copd $ crohns $;
	if hormone = '.' then call missing(hormone);
	if provider = '.' then call missing(provider);
	datalines;
White|Yes|Yes|No|No|No|Yes|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No
White|No|.|No|.|Yes|Yes|Yes|No|No|No|No|Yes|No|No|Yes|No|Yes|Yes|No|No|No
Multirace|No|.|No|.|No|No|No|No|No|No|No|No|No|No|Yes|No|No|No|No|No|No
White|Yes|Yes|Yes|Yes|No|No|No|No|No|No|No|No|No|No|No|No|No|Yes|No|No|No
White|Yes|No|No|Yes|No|Yes|Yes|No|No|No|No|No|No|No|No|No|No|No|No|No|No
White|Yes|Yes|Yes|Yes|Yes|Yes|Yes|No|No|No|No|No|No|Yes|No|No|No|No|No|No|No
White|Yes|Yes|Yes|Yes|Yes|Yes|Yes|No|No|No|Yes|No|Yes|No|Yes|Yes|Yes|Yes|No|No|No
White|No|.|No|.|No|No|No|No|No|No|No|No|No|No|Yes|No|No|No|No|No|No
White|No|.|No|.|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No
White|Yes|Yes|Yes|.|No|Yes|No|No|No|No|No|No|No|Yes|No|No|No|Yes|No|No|No
Asian|No|.|No|.|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No
White|Yes|No|Yes|.|No|Yes|No|No|No|No|No|Yes|No|No|No|Yes|Yes|No|No|No|No
White|Yes|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No
Asian|Yes|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No
White|No|.|No|.|No|Yes|No|No|No|No|No|No|No|Yes|Yes|No|Yes|Yes|No|No|No
Black/AA|No|.|No|.|Yes|No|Yes|No|No|No|No|No|No|No|Yes|No|No|No|No|Yes|No
White|Yes|Yes|No|Yes|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No
Hispanic/|No|.|No|.|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No
White|No|.|No|.|Yes|No|No|No|No|No|No|No|No|No|Yes|No|Yes|Yes|No|Yes|No
White|Yes|No|No|Yes|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No
White|Yes|Yes|Yes|.|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No
White|Yes|Yes|Yes|Yes|No|No|No|No|No|No|No|No|No|No|No|No|No|Yes|No|No|No
White|Yes|Yes|Yes|Yes|No|Yes|No|No|No|No|No|No|No|No|No|No|No|No|Yes|No|No
White|No|.|No|.|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No
White|Yes|Yes|No|Yes|No|No|No|No|No|No|No|No|No|Yes|Yes|No|No|No|No|No|No
White|Yes|Yes|Yes|Yes|No|No|No|No|No|No|No|No|No|Yes|No|No|No|No|No|No|No
Multirace|Yes|Yes|Yes|.|Yes|No|No|No|No|No|No|No|No|Yes|No|No|No|No|No|No|No
White|Yes|Yes|Yes|.|Yes|Yes|No|No|No|No|No|Yes|No|Yes|No|No|No|No|No|No|No
White|Yes|No|No|Yes|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No|No
White|Yes|Yes|Yes|Yes|Yes|No|Yes|No|No|No|No|No|Yes|No|No|No|No|No|No|No
;
run;

/* recoding race */
proc freq data = work.trans;
tables race_id;
run;

data work.trans2;
set work.trans;
length race_new $10;
if race_id = "White" then race_new = "White";
else if race_id = "Black/AA" then race_new = "Black";
else if race_id = "Multirace" then race_new = "Multirace";
else race_new = "Other";
length race_dicot $10;
if race_id = "White" then race_dicot = "White";
else race_dicot = "Non-White";
run;

proc freq data = work.trans2;
tables race_new * race_id race_dicot * race_id;
run;


/*trans vs cis */
proc freq data = work.trans2;
where trans_status = "No";
tables (hypertension cholesterol heart_condition
		heart_attack emphysema athsma ulcer cancer diabetes
		pre_diabetes arthritis blood_clot osteoporosis
		thyroid liver_disease copd crohns) * race_new /nocum norow nocol nopercent;
run;

proc freq data = work.trans2;
where trans_status = "Yes";
tables (hypertension cholesterol heart_condition
		heart_attack emphysema athsma ulcer cancer diabetes
		pre_diabetes arthritis blood_clot osteoporosis
		thyroid liver_disease copd crohns) * race_dicot /nocum norow nocol nopercent;
run;


/*hormones */
proc freq data = work.trans2;
where trans_status = "Yes";
where hormone = "Yes";
tables (hypertension cholesterol heart_condition
		heart_attack emphysema athsma ulcer cancer diabetes
		pre_diabetes arthritis blood_clot osteoporosis
		thyroid liver_disease copd crohns) * race_new /nocum norow nocol nopercent;
run;

proc freq data = work.trans2;
where trans_status = "Yes";
where hormone = "No";
tables (hypertension cholesterol heart_condition
		heart_attack emphysema athsma ulcer cancer diabetes
		pre_diabetes arthritis blood_clot osteoporosis
		thyroid liver_disease copd crohns) * race_dicot /nocum norow nocol nopercent;
run;

/*surgery */
proc freq data = work.trans2;
where trans_status = "Yes";
where surgery = "Yes";
tables (hypertension cholesterol heart_condition
		heart_attack emphysema athsma ulcer cancer diabetes
		pre_diabetes arthritis blood_clot osteoporosis
		thyroid liver_disease copd crohns) * race_new /nocum norow nocol nopercent;
run;

/*provider */
proc freq data = work.trans2;
where trans_status = "Yes";
where provider = "Yes";
tables (hypertension cholesterol heart_condition
		heart_attack emphysema athsma ulcer cancer diabetes
		pre_diabetes arthritis blood_clot osteoporosis
		thyroid liver_disease copd crohns) * race_dicot /nocum norow nocol nopercent;
run;
