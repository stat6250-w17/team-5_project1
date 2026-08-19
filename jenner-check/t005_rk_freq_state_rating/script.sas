/* Adapted from STAT6250-01_w17-team-5_project1_data_analysis_by_RK.sas (team-5_project1),
   first research question (distribution of Hospital overall rating by State). The
   original %includes the data-preparation file to build HospInfo_analytic_file from
   the CMS "Hospital General Information" dataset over the wire; here it is inlined
   as DATALINES with the same columns and category vocabulary (underscore-joined,
   then translated back to spaces below), since Jenner's runner uploads only script
   text. The PROC FREQ step, title, and footnote text are unmodified from RK's file. */

data HospInfo_analytic_file_tok;
    length Mortality_national_comparison $30 Hospital_Type $30 Hospital_Ownership $50
           Timeliness_of_care_national_comp $30 Readmission_national_comparison $30
           Hospital_overall_rating $20 Patient_experience_national_comp $30
           Efficient_use_of_medical_imaging $30 State $2;
    input Mortality_national_comparison $ Hospital_Type $ Hospital_Ownership $
          Timeliness_of_care_national_comp $ Readmission_national_comparison $
          Hospital_overall_rating $ Emergency_Services Patient_experience_national_comp $
          Efficient_use_of_medical_imaging $ State $;
    datalines;
Not_Available Acute_Care_Hospitals Voluntary_non-profit_-_Private Below_the_National_average Not_Available Not_Available 1 Below_the_National_average Not_Available FL
Same_as_the_National_average Critical_Access_Hospitals Proprietary Same_as_the_National_average Same_as_the_National_average 2 1 Same_as_the_National_average Same_as_the_National_average CA
Above_the_National_average Acute_Care_Hospitals Voluntary_non-profit_-_Other Below_the_National_average Above_the_National_average Not_Available 1 Same_as_the_National_average Same_as_the_National_average PA
Same_as_the_National_average Acute_Care_Hospitals Voluntary_non-profit_-_Private Below_the_National_average Not_Available 2 1 Not_Available Below_the_National_average CA
Above_the_National_average Critical_Access_Hospitals Voluntary_non-profit_-_Private Below_the_National_average Above_the_National_average 2 1 Same_as_the_National_average Same_as_the_National_average PA
Below_the_National_average Critical_Access_Hospitals Voluntary_non-profit_-_Private Same_as_the_National_average Same_as_the_National_average 3 1 Same_as_the_National_average Below_the_National_average NY
Below_the_National_average Critical_Access_Hospitals Proprietary Not_Available Same_as_the_National_average Not_Available 1 Below_the_National_average Not_Available KS
Below_the_National_average Acute_Care_Hospitals Voluntary_non-profit_-_Private Same_as_the_National_average Same_as_the_National_average 2 1 Above_the_National_average Same_as_the_National_average PA
Below_the_National_average Critical_Access_Hospitals Voluntary_non-profit_-_Private Same_as_the_National_average Above_the_National_average 3 1 Same_as_the_National_average Same_as_the_National_average OH
Above_the_National_average Acute_Care_Hospitals Voluntary_non-profit_-_Private Same_as_the_National_average Same_as_the_National_average 3 1 Below_the_National_average Above_the_National_average CA
Not_Available Acute_Care_Hospitals Voluntary_non-profit_-_Private Above_the_National_average Same_as_the_National_average 3 1 Not_Available Above_the_National_average IL
Above_the_National_average Acute_Care_Hospitals Proprietary Same_as_the_National_average Same_as_the_National_average 4 1 Same_as_the_National_average Below_the_National_average IL
Not_Available Acute_Care_Hospitals Voluntary_non-profit_-_Private Same_as_the_National_average Same_as_the_National_average 4 1 Above_the_National_average Same_as_the_National_average OH
Same_as_the_National_average Critical_Access_Hospitals Voluntary_non-profit_-_Private Not_Available Above_the_National_average Not_Available 1 Below_the_National_average Below_the_National_average TX
Not_Available Acute_Care_Hospitals Voluntary_non-profit_-_Private Same_as_the_National_average Not_Available 4 1 Same_as_the_National_average Same_as_the_National_average CA
Not_Available Critical_Access_Hospitals Voluntary_non-profit_-_Church Same_as_the_National_average Same_as_the_National_average 4 1 Above_the_National_average Not_Available TX
Not_Available Acute_Care_Hospitals Government_-_Hospital_District_or_Authority Same_as_the_National_average Above_the_National_average 3 1 Same_as_the_National_average Above_the_National_average OH
Same_as_the_National_average Acute_Care_Hospitals Voluntary_non-profit_-_Other Above_the_National_average Below_the_National_average 1 1 Below_the_National_average Same_as_the_National_average NY
Not_Available Acute_Care_Hospitals Voluntary_non-profit_-_Private Same_as_the_National_average Above_the_National_average Not_Available 1 Above_the_National_average Below_the_National_average OH
Not_Available Acute_Care_Hospitals Proprietary Not_Available Not_Available Not_Available 1 Same_as_the_National_average Above_the_National_average TX
Above_the_National_average Critical_Access_Hospitals Government_-_Local Not_Available Below_the_National_average Not_Available 1 Above_the_National_average Same_as_the_National_average NY
Same_as_the_National_average Acute_Care_Hospitals Government_-_Local Same_as_the_National_average Below_the_National_average 4 1 Not_Available Below_the_National_average KS
Same_as_the_National_average Acute_Care_Hospitals Voluntary_non-profit_-_Private Same_as_the_National_average Same_as_the_National_average 5 0 Above_the_National_average Same_as_the_National_average OH
Same_as_the_National_average Acute_Care_Hospitals Proprietary Not_Available Below_the_National_average 3 0 Same_as_the_National_average Same_as_the_National_average OH
Below_the_National_average Acute_Care_Hospitals Government_-_Hospital_District_or_Authority Same_as_the_National_average Below_the_National_average 1 0 Same_as_the_National_average Same_as_the_National_average CA
Same_as_the_National_average Acute_Care_Hospitals Voluntary_non-profit_-_Private Below_the_National_average Same_as_the_National_average 1 1 Above_the_National_average Not_Available TX
Same_as_the_National_average Acute_Care_Hospitals Government_-_State Not_Available Same_as_the_National_average 3 1 Same_as_the_National_average Same_as_the_National_average IL
Same_as_the_National_average Acute_Care_Hospitals Voluntary_non-profit_-_Other Below_the_National_average Same_as_the_National_average 4 0 Above_the_National_average Not_Available IL
Below_the_National_average Critical_Access_Hospitals Proprietary Same_as_the_National_average Not_Available Not_Available 1 Same_as_the_National_average Above_the_National_average OH
Not_Available Childrens Voluntary_non-profit_-_Private Below_the_National_average Same_as_the_National_average 3 1 Above_the_National_average Above_the_National_average TX
;
run;
* restore human-readable category text (source datalines use underscores in
place of spaces so plain list input can tokenize them without quoting);
data HospInfo_analytic_file;
    set HospInfo_analytic_file_tok;
    Mortality_national_comparison = translate(Mortality_national_comparison, ' ', '_');
    Hospital_Type = translate(Hospital_Type, ' ', '_');
    Hospital_Ownership = translate(Hospital_Ownership, ' ', '_');
    Timeliness_of_care_national_comp = translate(Timeliness_of_care_national_comp, ' ', '_');
    Readmission_national_comparison = translate(Readmission_national_comparison, ' ', '_');
    Hospital_overall_rating = translate(Hospital_overall_rating, ' ', '_');
    Patient_experience_national_comp = translate(Patient_experience_national_comp, ' ', '_');
    Efficient_use_of_medical_imaging = translate(Efficient_use_of_medical_imaging, ' ', '_');
run;

title1
"Research Question 1. What is the distribution of Hospital overall ratings in the State?"
;
title2
"Rationale: This analysis will give the view of the States that have more hospitals with high ratings and which States have low rated hospitals. We can then analyze the health of the patients based on this data."
;
footnote1
"Observation 1: From the above output, We can clearly observe that 8 States in the US have no 4* or 5* hospitals."
;
footnote2
"Observation 2: Also, most of the states have more 2* and 3* rated hospitals and few highly rated which indicates the need of better health care centers in the country"
;

proc freq
	data=HospInfo_analytic_file;
	Table
	    State*Hospital_overall_rating;
run;
title;
footnote;

