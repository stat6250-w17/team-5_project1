/* Adapted from STAT6250-01_w17-team-5_project1_data_preparation.sas (team-5_project1).
   The original loads the CMS "Hospital General Information" dataset (Kaggle mirror)
   over the wire with PROC HTTP + PROC IMPORT from an .xls file. Jenner's runner
   uploads only script text, so the network fetch is replaced with an inline
   DATALINES block matching the real column names, types, and value vocabulary
   (Hospital_Type, Hospital_Ownership, and the *_national_comparison codes all use
   the exact category labels found in the published dataset, with spaces swapped for
   underscores so plain list input can read them and then translated back below).
   One row (Provider_ID 10013) is intentionally duplicated so PROC SORT NODUPKEY /
   DUPOUT still has a real duplicate to catch, exactly as in the original quality
   check. Everything downstream is unmodified: the same dedup-by-Provider_ID check,
   then the same RETAIN/KEEP DATA step that builds HospInfo_analytic_file. */

data Hosp_raw_tok;
    length Hospital_Name $40 State $2 Hospital_Type $30 Hospital_Ownership $50
           Hospital_overall_rating $20 Mortality_national_comparison $30
           Readmission_national_comparison $30 Patient_experience_national_comp $30
           Timeliness_of_care_national_comp $30 Efficient_use_of_medical_imaging $30;
    input Provider_ID Hospital_Name $ State $ Hospital_Type $ Hospital_Ownership $
          Emergency_Services Hospital_overall_rating $ Mortality_national_comparison $
          Readmission_national_comparison $ Patient_experience_national_comp $
          Timeliness_of_care_national_comp $ Efficient_use_of_medical_imaging $;
    datalines;
10001 Hospital_A IL Critical_Access_Hospitals Voluntary_non-profit_-_Other 1 4 Below_the_National_average Same_as_the_National_average Below_the_National_average Above_the_National_average Same_as_the_National_average
10005 Hospital_B NY Acute_Care_Hospitals Voluntary_non-profit_-_Private 1 Not_Available Same_as_the_National_average Below_the_National_average Same_as_the_National_average Below_the_National_average Same_as_the_National_average
10009 Hospital_C IL Critical_Access_Hospitals Voluntary_non-profit_-_Private 0 3 Below_the_National_average Same_as_the_National_average Same_as_the_National_average Same_as_the_National_average Above_the_National_average
10013 Hospital_D CA Critical_Access_Hospitals Voluntary_non-profit_-_Private 1 Not_Available Above_the_National_average Same_as_the_National_average Below_the_National_average Same_as_the_National_average Below_the_National_average
10017 Hospital_E FL Critical_Access_Hospitals Voluntary_non-profit_-_Private 1 4 Not_Available Below_the_National_average Same_as_the_National_average Not_Available Above_the_National_average
10013 Hospital_D_Annex CA Critical_Access_Hospitals Voluntary_non-profit_-_Private 1 Not_Available Above_the_National_average Same_as_the_National_average Below_the_National_average Same_as_the_National_average Below_the_National_average
10021 Hospital_F FL Acute_Care_Hospitals Government_-_Local 1 3 Same_as_the_National_average Same_as_the_National_average Above_the_National_average Same_as_the_National_average Below_the_National_average
10025 Hospital_G FL Acute_Care_Hospitals Voluntary_non-profit_-_Private 1 2 Same_as_the_National_average Same_as_the_National_average Same_as_the_National_average Above_the_National_average Same_as_the_National_average
10029 Hospital_H IL Acute_Care_Hospitals Voluntary_non-profit_-_Other 1 2 Same_as_the_National_average Not_Available Same_as_the_National_average Not_Available Not_Available
10033 Hospital_I FL Acute_Care_Hospitals Voluntary_non-profit_-_Other 1 3 Same_as_the_National_average Same_as_the_National_average Same_as_the_National_average Above_the_National_average Same_as_the_National_average
10037 Hospital_J IL Acute_Care_Hospitals Voluntary_non-profit_-_Church 1 4 Below_the_National_average Same_as_the_National_average Above_the_National_average Above_the_National_average Same_as_the_National_average
10041 Hospital_K TX Acute_Care_Hospitals Voluntary_non-profit_-_Other 1 3 Not_Available Not_Available Same_as_the_National_average Same_as_the_National_average Below_the_National_average
10045 Hospital_L CA Acute_Care_Hospitals Government_-_State 1 3 Same_as_the_National_average Above_the_National_average Not_Available Same_as_the_National_average Same_as_the_National_average
10049 Hospital_M NY Acute_Care_Hospitals Proprietary 1 3 Same_as_the_National_average Same_as_the_National_average Below_the_National_average Same_as_the_National_average Same_as_the_National_average
10053 Hospital_N TX Critical_Access_Hospitals Government_-_Hospital_District_or_Authority 1 2 Above_the_National_average Below_the_National_average Above_the_National_average Below_the_National_average Same_as_the_National_average
;
run;

* restore human-readable category text (source datalines use underscores in
place of spaces so plain list input can tokenize them without quoting);
data Hosp_raw;
    set Hosp_raw_tok;
    Hospital_Name = translate(Hospital_Name, ' ', '_');
    Hospital_Type = translate(Hospital_Type, ' ', '_');
    Hospital_Ownership = translate(Hospital_Ownership, ' ', '_');
    Hospital_overall_rating = translate(Hospital_overall_rating, ' ', '_');
    Mortality_national_comparison = translate(Mortality_national_comparison, ' ', '_');
    Readmission_national_comparison = translate(Readmission_national_comparison, ' ', '_');
    Patient_experience_national_comp = translate(Patient_experience_national_comp, ' ', '_');
    Timeliness_of_care_national_comp = translate(Timeliness_of_care_national_comp, ' ', '_');
    Efficient_use_of_medical_imaging = translate(Efficient_use_of_medical_imaging, ' ', '_');
run;

* check raw HospInfo dataset for duplicates with respect to its composite key;
proc sort
        nodupkey
        data=Hosp_raw
        dupout=Hosp_raw_dups
        out=Hosp_raw_dedup
    ;
    by
        Provider_ID
    ;
run;

* build analytic dataset from HOSP dataset with the least number of columns and
minimal cleaning/transformation needed to address research questions in
corresponding data-analysis files;
data HospInfo_analytic_file;
    retain
    	Mortality_national_comparison
        Hospital_Type
        Hospital_Ownership
        Timeliness_of_care_national_comp
        Readmission_national_comparison
        Hospital_overall_rating
        Emergency_Services
        Patient_experience_national_comp
        Efficient_use_of_medical_imaging
        Hospital_Type
        State
    ;
    keep
        Mortality_national_comparison
        Hospital_Type
        Hospital_Ownership
        Timeliness_of_care_national_comp
        Readmission_national_comparison
        Hospital_overall_rating
        Emergency_Services
        Patient_experience_national_comp
        Efficient_use_of_medical_imaging
        Hospital_Type
        State
    ;
    set Hosp_raw_dedup;
run;

proc print data=Hosp_raw_dups noobs;
    title "Duplicate Provider_ID rows caught by PROC SORT NODUPKEY";
run;

proc print data=HospInfo_analytic_file(obs=10) noobs;
    title "First 10 rows of HospInfo_analytic_file";
run;
