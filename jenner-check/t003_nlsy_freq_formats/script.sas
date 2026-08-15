*---Read in space-delimited ascii file. Originally read via INFILE from
   NLSY97_Religion_08032013.dat -- inlined here as a sample of real
   rows from that file so the bundle is self-contained;

data new_data;
infile datalines lrecl=232 missover DSD DLM=' ' print;
input
  R0000100
  R0323900
  R0536300
  R0536401
  R0536402
  R1235800
  R1482600
  R4893400
;
array nvarlist{*} R0000100 R0323900 R0536300 R0536401 R0536402 R1235800
  R1482600 R4893400;

*---Recode missing values to SAS custom system missing. See SAS
      documentation for use of MISSING option in procedures, e.g. PROC FREQ.
      Indexed over dim(nvarlist) here, listing the same variables the
      source's array covers, to iterate every numeric variable;

do _i_ = 1 to dim(nvarlist);
  if nvarlist{_i_} = -1 then nvarlist{_i_} = .R;  /* Refused */
  if nvarlist{_i_} = -2 then nvarlist{_i_} = .D;  /* Dont know */
  if nvarlist{_i_} = -3 then nvarlist{_i_} = .I;  /* Invalid missing */
  if nvarlist{_i_} = -4 then nvarlist{_i_} = .V;  /* Valid missing */
  if nvarlist{_i_} = -5 then nvarlist{_i_} = .N;  /* Non-interview */
end;
drop _i_;

  label R0000100 = "PUBID - YTH ID CODE 1997";
  label R0323900 = "# DAYS/WK TYP FAM RELIGIOUS 1997";
  label R0536300 = "KEY!SEX (SYMBOL) 1997";
  label R0536401 = "KEY!BDATE M/Y (SYMBOL) 1997";
  label R0536402 = "KEY!BDATE M/Y (SYMBOL) 1997";
  label R1235800 = "CV_SAMPLE_TYPE 1997";
  label R1482600 = "KEY!RACE_ETHNICITY (SYMBOL) 1997";
  label R4893400 = "HOW OFTEN R ATTEND WORSHIP SERV 2000";

datalines;
1 -4 2 9 1981 1 4 -4
2 3 1 7 1982 1 2 0
3 0 2 9 1983 1 2 0
4 -4 2 2 1981 1 2 -4
5 3 1 10 1982 1 2 -4
6 4 2 1 1982 1 2 5
7 5 1 4 1983 1 2 0
8 -4 2 6 1981 1 4 -4
9 1 1 10 1982 1 4 0
10 1 1 3 1984 1 4 0
;
run;

*--- Tabulations using reference number variables (uncommented slice of the
     template the source script ships commented out, applied to the sex,
     sample-type, race and worship-attendance-frequency variables);

proc format;
value vx2f
  1='Male'
  2='Female'
  0='No Information'
;
value vx11f
  1='Cross-sectional'
  0='Oversample'
;
value vx12f
  1='Black'
  2='Hispanic'
  3='Mixed Race (Non-Hispanic)'
  4='Non-Black / Non-Hispanic'
;
value vx20f
  1='Never'
  2='Once or twice'
  3='Less than once a month / 3-12 times'
  4='About once a month / 12 times'
  5='About twice a month / 24 times'
  6='About once a week'
  7='Several times a week'
  8='Everyday'
;
run;

proc freq data=new_data;
tables R0536300 R1235800 R1482600 R4893400 / MISSING;
  format R0536300 vx2f.;
  format R1235800 vx11f.;
  format R1482600 vx12f.;
  format R4893400 vx20f.;
run;
