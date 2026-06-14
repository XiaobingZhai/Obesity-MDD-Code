
DATA work.mydata;
   SET 'F:\UKB\mydata.sas7bdat';
RUN;
data t4;
set mydata;

if p21001_i0=. then do; delete;end;
if p21001_i0<30 then do; delete;end;
if v_3HB0=. then do; delete;end;
if Acetoacetate0=. then do; delete;end;
if 	time11 >0 then do; depression=1;end;
if time12 >0 then do; depression=1;end;
if depression=. then do; depression=0;end;

if time11=. then do; time11=2023.59-beg;end;
if time12=. then do; time12=2023.59-beg;end;
if time11<0    then do; delete;end;
if time12<0  then do; delete;end;


if time11<time12 then do; time=time11-0;end;
if time11=>time12 then do; time=time12-0;end;


if time=. then do; time=2023.59-beg;end;
run;

if p21022>0 then do; age22=p21022-0;end;
if p31='Male' then do;sex=1;end;
if p31='Female' then do;sex=2;end;


if 	p6138_i0 ='A levels/AS levels or equivalent' then do; edu=1;end;
if 	p6138_i0 ='A levels/AS levels or equivalent|CSEs or equivalent' then do; edu=1;end;
if 	p6138_i0 ='A levels/AS levels or equivalent|CSEs or equivalent|NVQ or HND or HNC or equivalent' then do; edu=1;end;
if 	p6138_i0 ='A levels/AS levels or equivalent|CSEs or equivalent|NVQ or HND or HNC or equivalent|Other professional qualifications eg: nursing, teaching' then do; edu=1;end;
if 	p6138_i0 ='A levels/AS levels or equivalent|CSEs or equivalent|Other professional qualifications eg: nursing, teaching' then do; edu=1;end;
if	p6138_i0 ='A levels/AS levels or equivalent|NVQ or HND or HNC or equivalent' then do; edu=1;end;
if 	p6138_i0 ='A levels/AS levels or equivalent|NVQ or HND or HNC or equivalent|Other professional qualifications eg: nursing, teaching' then do; edu=1;end;
if 	p6138_i0 ='A levels/AS levels or equivalent|O levels/GCSEs or equivalent' then do; edu=1;end;
if 	p6138_i0 ='A levels/AS levels or equivalent|O levels/GCSEs or equivalent|CSEs or equivalent' then do; edu=1;end;
if 	p6138_i0 ='A levels/AS levels or equivalent|O levels/GCSEs or equivalent|CSEs or equivalent|NVQ or HND or HNC or equivalent' then do; edu=1;end;
if 	p6138_i0 ='A levels/AS levels or equivalent|O levels/GCSEs or equivalent|CSEs or equivalent|NVQ or HND or HNC or equivalent|Other professional qualifications eg: nursing, teaching' then do; edu=1;end;
if 	p6138_i0 ='A levels/AS levels or equivalent|O levels/GCSEs or equivalent|CSEs or equivalent|Other professional qualifications eg: nursing, teaching' then do; edu=1;end;
if 	p6138_i0 ='A levels/AS levels or equivalent|O levels/GCSEs or equivalent|NVQ or HND or HNC or equivalent' then do; edu=1;end;
if 	p6138_i0 ='A levels/AS levels or equivalent|O levels/GCSEs or equivalent|NVQ or HND or HNC or equivalent|Other professional qualifications eg: nursing, teaching' then do; edu=1;end;
if 	p6138_i0 ='A levels/AS levels or equivalent|O levels/GCSEs or equivalent|Other professional qualifications eg: nursing, teaching' then do; edu=1;end;
if 	p6138_i0 ='A levels/AS levels or equivalent|Other professional qualifications eg: nursing, teaching' then do; edu=1;end;

if 	p6138_i0 ='CSEs or equivalent' then do; edu=0;end;
if 	p6138_i0 ='CSEs or equivalent|NVQ or HND or HNC or equivalent' then do; edu=0;end;
if 	p6138_i0 ='CSEs or equivalent|NVQ or HND or HNC or equivalent|Other professional qualifications eg: nursing, teaching' then do; edu=0;end;
if 	p6138_i0 ='CSEs or equivalent|Other professional qualifications eg: nursing, teaching' then do; edu=0;end;

if 	p6138_i0 ='O levels/GCSEs or equivalent' then do; edu=0;end;
if 	p6138_i0 ='O levels/GCSEs or equivalent|CSEs or equivalent' then do; edu=0;end;
if	p6138_i0 ='O levels/GCSEs or equivalent|CSEs or equivalent|NVQ or HND or HNC or equivalent' then do; edu=0;end;
if p6138_i0='O levels/GCSEs or equivalent|CSEs or equivalent|NVQ or HND or HNC or equivalent|Other professional qualifications eg: nursing, teaching' then do; edu=0;end;
if p6138_i0='O levels/GCSEs or equivalent|CSEs or equivalent|Other professional qualifications eg: nursing, teaching' then do; edu=0;end;
if p6138_i0='O levels/GCSEs or equivalent|NVQ or HND or HNC or equivalent' then do; edu=0;end;
if p6138_i0='O levels/GCSEs or equivalent|NVQ or HND or HNC or equivalent|Other professional qualifications eg: nursing, teaching' then do; edu=0;end;
if p6138_i0='O levels/GCSEs or equivalent|Other professional qualifications eg: nursing, teaching' then do; edu=0;end;


if 	p6138_i0 ='None of the above' then do; edu=4;end;

if	p6138_i0 ='Prefer not to answer' then do; edu=5;end;

if	p6138_i0 ='.' then do; edu=5;end;
if 	edu =. then do; edu=3;end;
if	edu =5  then do; delete;end;



if p1160_i0=>0  then do; sleep=p1160_i0-0;end;
if p1160_i0=.  then do; sleep=7.1;end;
if p1160_i0=. and depression=0  then do; delete;end;


if 	p6177_i0='Blood pressure medication' then do; drug1=1;end;
if 	p6177_i0='Blood pressure medication|Insulin' then do; drug1=1;end;
if 	p6177_i0='Cholesterol lowering medication' then do; drug1=1;end;
if 	p6177_i0='Cholesterol lowering medication|Blood pressure medication' then do; drug1=1;end;
if 	p6177_i0='Cholesterol lowering medication|Blood pressure medication|Insulin' then do; drug1=1;end;
if 	p6177_i0='Cholesterol lowering medication|Insulin' then do; drug1=1;end;

if 	p6177_i0='Insulin' then do; drug1=1;end;
if 	p6177_i0='None of the above' then do; drug1=0;end;




if 	p2492_i0='Yes - you will be asked about this later by an interviewer' then do; drug1=1;end;
if 	p2492_i0='No' then do; drug1=0;end;
if drug1=.  then do; drug1=3;end;
if drug1=. and depression=0 then do; delete;end;

if p1289_i0=>0 then do; vegetable= p1289_i0-0;end;

if vegetable=. and depression=0 then do; delete;end;





if p1309_i0=>0 then do; fruit= p1309_i0-0;end;
;
if fruit =. and depression=0 then do; delete;end;
if fruit =. then do; fruit=3;end;


if p1329_i0=0 or p1339_i0=0 or p1349_i0=0 or p1359_i0=0 or p1369_i0=0 or p1379_i0=0  or p1389_i0=0 then do; rou=1;end;
if p1329_i0=1 or p1339_i0=1 or p1349_i0=1 or p1359_i0=1 or p1369_i0=1 or p1379_i0=1  or p1389_i0=1 then do; rou=1;end;
if p1329_i0=2 or p1339_i0=2 or p1349_i0=2 or p1359_i0=2 or p1369_i0=2 or p1379_i0=2  or p1389_i0=2 then do; rou=2;end;
if p1329_i0=3 or p1339_i0=3 or p1349_i0=3 or p1359_i0=3 or p1369_i0=3 or p1379_i0=3  or p1389_i0=3 then do; rou=3;end;
if p1329_i0=4 or p1339_i0=4 or p1349_i0=4 or p1359_i0=4 or p1369_i0=4 or p1379_i0=4  or p1389_i0=4 then do; rou=4;end;
if p1329_i0=5 or p1339_i0=5 or p1349_i0=5 or p1359_i0=5 or p1369_i0=5 or p1379_i0=5  or p1389_i0=5 then do; rou=4;end;


if rou=. then do; delete; end;

if p21000_i0='British' then do; race2=1;end;
if p21000_i0='Irish' then do; race2=2;end;
if race2=. then do; race2=5;end;


if 	p22040_i0=>0  then do; met =	p22040_i0-0;end;
if met=.  then do; met =		p22038_i0 + 	p22039_i0 + 	p22037_i0 ;end;
if met=. and depression=0  then do; delete;end;
if met=. then do; met=2356.14;end;



if 	p6150_i0='Prefer not to answer' then do; CVD=3;end;
if 	p6150_i0='Angina' then do; CVD=1;end;
if 	p6150_i0='Angina|High blood pressure' then do; CVD=1;end;

if 	p6150_i0='Angina|Stroke' then do; CVD=1;end;
if 	p6150_i0='Angina|Stroke|High blood pressure' then do; CVD=1;end;
if 	p6150_i0='Heart attack' then do; CVD=1;end;
if 	p6150_i0='Heart attack|Angina' then do; CVD=1;end;
if 	p6150_i0='Heart attack|Angina|High blood pressure' then do; CVD=1;end;
if 	p6150_i0='Heart attack|Angina|Stroke' then do; CVD=1;end;
if 	p6150_i0='Heart attack|Angina|Stroke|High blood pressure' then do; CVD=1;end;
if 	p6150_i0='Heart attack|High blood pressure' then do; CVD=1;end;
if 	p6150_i0='Heart attack|Stroke' then do; CVD=1;end;
if 	p6150_i0='Heart attack|Stroke|High blood pressure' then do; CVD=1;end;
if 	p6150_i0='Stroke' then do; CVD=1;end;
if 	p6150_i0='Stroke|High blood pressure' then do; CVD=1;end;

if CVD=. then do; CVD=0;end;

if 	p6150_i0='High blood pressure' then do; hypertension=1;end;
if  hypertension=. then do; hypertension=0;end;
if 	p2443_i0='Yes' then do; diabetes=1; end;
if 	p2443_i0='No' then do; diabetes=0; end;
if diabetes=. then do; diabetes=3;end;
if 	p2453_i0 ='No' then do; cancer= 0;end;
if 	p2453_i0 ='Yes - you will be asked about this later by an interviewer' then do; cancer= 1;end;
if cancer=. then do; cancer=3;end;
rename rou = meat;



if age22>0 then do;shuzhang=(p4079_i0_a0+p4079_i0_a1)/2;end;
if p4079_i0_a0=. and p4079_i0_a1>0  then do;shuzhang=p4079_i0_a1-0;end;
if p4079_i0_a1=. and p4079_i0_a0>0  then do;shuzhang=p4079_i0_a0-0;end;

if age22>0 then do;shousuo=(p4080_i0_a0+p4080_i0_a1)/2;end;
if p4080_i0_a0=. and p4080_i0_a1>0  then do;shousuo=p4080_i0_a1 - 0;end;
if p4080_i0_a1=. and p4080_i0_a0>0  then do;shousuo=p4080_i0_a0 - 0;end;
if P22189=. then do;P22189=-1.02;end;
if met<893 then do; met2=1;end;
if 893<=met<2373 then do; met2=2;end;
if met=>2373 then do; met2=3;end;
run;




proc means mean std stderr q1 median q3  ;
var time;

run;


proc means mean std stderr q1 median q3  ;
var age22;
class depression;
run;
proc ttest;
    class depression;
    var age22;
run;

proc means  median q1  q3  ;
var P22189;

run;


proc means median q1  q3  ;
var P22189;
class depression;
run;
proc npar1way  wilcoxon;
    class depression;
    var P22189;
run;

proc freq ;
table sex/chisq;

run;

proc freq ;
table sex*depression/chisq;

run;


proc freq ;
table race2/chisq;

run;

proc freq ;
table race2*depression/chisq;

run;



proc freq ;
table edu/chisq;

run;

proc freq ;
table edu*depression/chisq;

run;

proc freq ;
table drinking/chisq;

run;

proc freq ;
table drinking*depression/chisq;

run;


proc freq ;
table smoking/chisq;

run;

proc freq ;
table smoking*depression/chisq;

run;


proc means  median q1  q3  ;
var vegetable;

run;

proc means median q1  q3  ;
var vegetable;
class depression;
run;
proc npar1way  wilcoxon;
    class depression;
    var vegetable;
run;


proc means  median q1  q3  ;
var fruit;

run;

proc means median q1  q3  ;
var fruit;
class depression;
run;
proc npar1way  wilcoxon;
    class depression;
    var fruit;
run;



proc freq ;
table meat/chisq;

run;

proc freq ;
table meat*depression/chisq;

run;


proc freq ;
table met2/chisq;

run;

proc freq ;
table met2*depression/chisq;

run;



proc means mean std stderr  ;
var sleep;

run;


proc means mean std stderr  ;
var sleep;
class depression;
run;
proc ttest;
    class depression;
    var sleep;
run;


proc freq ;
table drug1/chisq;

run;

proc freq ;
table drug1*depression/chisq;
run;



proc freq ;
table CVD/chisq;

run;

proc freq ;
table CVD*depression/chisq;
run;



proc freq ;
table cancer/chisq;

run;

proc freq ;
table cancer*depression/chisq;
run;



proc freq ;
table hypertension/chisq;

run;

proc freq ;
table hypertension*depression/chisq;
run;


proc freq ;
table diabetes/chisq;

run;

proc freq ;
table diabetes*depression/chisq;
run;
