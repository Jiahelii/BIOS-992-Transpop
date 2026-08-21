/* Mock raw-survey rows in place of the original 37938-0005-Data.tsv (not
   committed in this repo, and the shipped runner uploads only script
   text, so no external file can be read at run time). Field values were
   derived from this repo's own committed Clean_data.csv, mapping its
   recoded trans_status/gender_id/hypertension/cholesterol/hormone/
   surgery/insurance columns back onto the raw trans_cis / gender_identity
   / q97_1 / q97_2 / q65 / q62a / q81_1 codes that "exploring data.sas"'s
   own recode step expects. The recode logic and the PROC LOGISTIC /
   oddsratio section below are otherwise unchanged from the original
   script; the two PLOTS=ALL options were dropped (ODS graphics generation
   pushed the run over the anonymous-tier 30s execution limit). */
data conditions;
	infile datalines dlm='|' missover;
	input trans_cis gender_identity q97_1 q97_2 q65 q62a q81_1;
	length trans_status $8;
	if trans_cis = 1 then trans_status = "Yes";
	if trans_cis = 2 then trans_status = "No";
	length hypertension $8;
	if q97_1 = . then hypertension = "No";
	if q97_1 = 1 then hypertension = "Yes";
	length cholesterol $8;
	if q97_2 = . then cholesterol = "No";
	if q97_2 = 2 then cholesterol = "Yes";
	length surgery $12;
	if q62a = 1 then surgery = "Yes";
	else surgery = "No";
	length hormone $8;
	if q65 = 1 then hormone = "Yes";
	if q65 = 2 then hormone = "No";
	length insurance $12;
	if q81_1 = 1 then insurance = "No";
	if q81_1 = . then insurance = "Yes";
	datalines;
2|1|.|.|.|.|.
1|5|.|.|.|.|.
2|1|.|.|.|.|.
1|5|.|.|1|1|1
1|5|.|.|2|.|.
1|3|.|2|1|1|.
1|4|.|2|2|.|.
1|3|.|2|1|.|.
1|3|.|.|2|.|.
1|4|.|.|2|.|.
1|3|.|.|1|1|.
2|2|1|.|.|.|.
1|3|.|.|1|.|.
2|1|.|.|.|.|1
1|5|.|.|2|1|.
2|2|1|.|.|.|.
1|5|.|2|2|.|.
1|5|.|2|2|.|.
2|2|.|.|.|.|.
1|5|.|2|2|.|.
2|2|1|.|.|.|.
1|4|.|.|1|.|.
1|5|1|2|1|1|.
1|4|.|.|2|.|.
2|1|1|2|.|.|.
2|2|1|2|.|.|.
1|3|.|.|1|.|.
1|4|.|.|2|.|.
1|3|1|2|2|.|.
2|2|.|.|.|.|.
;
run;

/* logistic for sample tables */
proc logistic data=conditions descending;
  class trans_cis(ref = "2");
  model hypertension = trans_cis;
run;


proc logistic data=conditions descending;
  class trans_cis(ref = "2");
  model cholesterol = trans_cis;
run;


proc logistic data = conditions descending;
	where trans_cis = 1;
	class gender_identity(ref = "3") surgery(ref = "Yes");
	oddsratio surgery / at(gender_identity = "3");
	oddsratio surgery / at(gender_identity = "4");
	oddsratio surgery / at(gender_identity = "5");
	model hypertension = gender_identity surgery gender_identity*surgery / clodds=wald;
run;

proc logistic data = conditions descending;
	where trans_cis = 1;
	class surgery(ref = "Yes");
	model hypertension = surgery ;
run;
