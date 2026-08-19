/* Adapted from STAT6250-01_w17-team-5_project1_data_analysis_by_BP.sas (team-5_project1),
   the readmission chart (BP builds a `readmission` subset, then PROC CHART VBAR on
   Readmission_national_comparison). The original %includes the data-preparation file
   to build HospInfo_analytic_file from the CMS "Hospital General Information" dataset
   over the wire; here it is inlined as DATALINES with the same columns and the same
   category vocabulary (underscore-joined, then translated back to spaces below), since
   Jenner's runner uploads only script text. The filter and PROC CHART step are
   unmodified from BP's file. */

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

data readmission;
    set HospInfo_analytic_file;
    if Readmission_national_comparison ^= "Not Available";
    if Hospital_overall_rating ^= "Not Available";
run;

title1 "Create Readmission_national_comparison chart";

proc chart data=readmission;
	vbar Readmission_national_comparison;
run;
quit;
title;

