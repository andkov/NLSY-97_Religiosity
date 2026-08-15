/* Mock stand-in for Data_nlsy_97_religion_24102012 (produced upstream by
   calling_in_NLSY97_Religion_24102012.sas), shaped like the columns
   data_transformations.sas actually keeps, with realistic 1-8 attendance
   scale values and 0/1 belief-item values. */
data Data_nlsy_97_religion_24102012;
  input id bmonth byear race sex
        attend_2000-attend_2010
        decide_2002 decide_2005 decide_2008
        obey_2002 obey_2005 obey_2008
        values_2002 values_2005 values_2008
        pray_2002 pray_2005 pray_2008
        todo_2002 todo_2005 todo_2008
        relpref_2005 relpref_2008
        agemon_1997-agemon_2010;
  datalines;
1 6 1982 4 1 1 2 3 4 5 6 7 8 1 2 1 0 1 0 1 0 1 0 1 0 1 0 1 1 1 190 202 214 226 238 250 262 274 286 298 310 322 334 346
2 3 1981 1 2 8 7 6 5 4 3 2 1 8 0 1 1 0 1 1 0 1 1 0 1 1 0 2 2 2 178 190 202 214 226 238 250 262 274 286 298 310 322 334
3 11 1983 2 1 3 4 5 6 7 8 1 2 3 1 1 0 1 0 1 1 0 1 0 1 1 0 1 2 1 163 175 187 199 211 223 235 247 259 271 283 295 307 319
4 1 1980 4 2 6 6 6 6 6 6 6 6 6 0 0 1 1 1 0 0 0 1 1 1 0 0 1 1 1 205 217 229 241 253 265 277 289 301 313 325 337 349 361
5 9 1982 1 1 2 1 2 1 2 1 2 1 2 1 0 1 0 1 0 1 0 1 0 1 0 1 1 2 2 186 198 210 222 234 246 258 270 282 294 306 318 330 342
6 5 1981 3 2 7 7 8 8 7 7 8 8 7 1 1 1 0 0 0 1 1 1 0 0 0 1 2 1 2 192 204 216 228 240 252 264 276 288 300 312 324 336 348
7 12 1984 2 1 4 3 4 3 4 3 4 3 4 0 1 0 1 0 1 0 1 0 1 0 1 1 1 1 154 166 178 190 202 214 226 238 250 262 274 286 298 310
8 7 1983 1 2 5 6 5 6 5 6 5 6 5 1 0 1 0 1 0 1 0 1 0 1 0 2 1 2 169 181 193 205 217 229 241 253 265 277 289 301 313 325
9 2 1982 4 1 1 1 2 2 3 3 4 4 5 0 0 0 1 1 1 0 0 0 1 1 1 1 2 1 181 193 205 217 229 241 253 265 277 289 301 313 325 337
10 10 1981 2 2 8 8 7 7 6 6 5 5 4 1 1 0 0 0 1 1 1 0 0 0 1 2 2 2 189 201 213 225 237 249 261 273 285 297 309 321 333 345
;
run;

/* Select the variables you want for closer examination, add more later by linking by "id" */;
data small;
	set Data_nlsy_97_religion_24102012;
keep
id bmonth byear race sex attend_2000-attend_2010
decide_2002 decide_2005 decide_2008
obey_2002 obey_2005 obey_2008
values_2002 values_2005 values_2008
pray_2002 pray_2005 pray_2008
todo_2002 todo_2005 todo_2008
relpref_2005 relpref_2008
agemon_1997-agemon_2010
;run;

/* Excluding the missing data in the attendance variable */;
data nonmiss;
	set small;
where
attend_2000 in(1,2,3,4,5,6,7,8) and
attend_2001 in(1,2,3,4,5,6,7,8)and
attend_2002 in(1,2,3,4,5,6,7,8)and
attend_2003 in(1,2,3,4,5,6,7,8)and
attend_2004 in(1,2,3,4,5,6,7,8)and
attend_2005 in(1,2,3,4,5,6,7,8)and
attend_2006 in(1,2,3,4,5,6,7,8)and
attend_2007 in(1,2,3,4,5,6,7,8)and
attend_2008 in(1,2,3,4,5,6,7,8)and
attend_2009 in(1,2,3,4,5,6,7,8)and
attend_2010 in(1,2,3,4,5,6,7,8);
run;

/* Recoding negatively worded items so that ones (1s) indicate greater religiosity

values (N)	I don't need religion to have good values.
obey		The Bible/Koran/Torah/religious teachings should be obeyed exactly as written in every situation.
decide		I often ask God to help me make decisions.
todo   (N)	God has nothing to do with what happens to me personally.
pray		I pray more than once a day.

prefect "r" in fron of the new variable indicated "recoded" */;

data recoded; set nonmiss; /* alternatively set "small" OR "nonmiss" to save the cases with missing time points */;
if values_2002=1 then rvalues_2002=0; else
if values_2002=0 then rvalues_2002=1;
if values_2005=1 then rvalues_2005=0; else
if values_2005=0 then rvalues_2005=1;
if values_2008=1 then rvalues_2008=0; else
if values_2008=0 then rvalues_2008=1;
if todo_2002=1 then rtodo_2002=0; else
if todo_2002=0 then rtodo_2002=1;
if todo_2005=1 then rtodo_2005=0; else
if todo_2005=0 then rtodo_2005=1;
if todo_2008=1 then rtodo_2008=0; else
if todo_2008=0 then rtodo_2008=1;
run;

/* reducing the 1-8 scale of the original question into three categories*/;
/* creates a new variable for category and adds it to the dataset */;
data categorized;
	set recoded;
%macro typology;
%do year=2000 %to 2010;

if attend_&year. in(1,2) 		then cat&year.=1 /* Absentee */	; else
if attend_&year. in(3,4,5) 	    then cat&year.=2 /* Irregular */; else
if attend_&year. in(6,7,8)		then cat&year.=3 /* Goer*/	;
%end;
run;
%mend;
%typology;

proc print data=categorized;
run;

PROC EXPORT DATA= WORK.categorized
            OUTFILE= "categorized.csv"
            DBMS=CSV REPLACE;
RUN;
