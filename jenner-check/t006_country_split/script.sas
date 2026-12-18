/* mock rows stand in for country.xlsx */
data ct;
length country $12;
input country $ pop;
datalines;
India 10
Brazil 20
India 30
Kenya 5
Brazil 7
;
run;



options symbolgen mlogic mprint;
%macro a(input=,input1=,output=);
proc sql;
create table &input1. as
select count(distinct(country)) as counts from &input.;
quit;

data _null_;
set &input1.;
call symputx('n',counts);
run;

proc sql;
select distinct(country) into:cc1-:cc&n.  from &input.; 
quit;

%do i=1 %to &n.;
data &output._&i. ;
set &input.;
where country="&cc&i";
run;
%end;
%mend;

%a(input=ct,input1=aa,output=ds);