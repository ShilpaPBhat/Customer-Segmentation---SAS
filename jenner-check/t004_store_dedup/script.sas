data Deliverystore;
input IRI_KEY OU$ EST_ACV Market_Name$ 20. Open Clsd MskdName$;
datalines;
1001 GR 82.5 DALLAS              1114 1165 S1001
1002 GR 22.8 HOUSTON             1104 1165 S1002
1003 GR 52.2 HOUSTON             1110 0 S1003
1004 GR 9.0 HOUSTON             1102 1165 S1004
1005 GR 58.4 HOUSTON             1113 1165 S1005
1006 GR 48.8 AUSTIN              1105 0 S1006
1007 GR 25.9 HOUSTON             1110 0 S1007
1002 GR 73.7 HOUSTON             1113 1165 S1002
1005 GR 10.3 AUSTIN              1100 1165 S1005
;
run;

proc sort data=Deliverystore dupout = duplicates nodupkey;
by IRI_KEY;
run;

proc sql;
create table StoreDetails as
select * from Deliverystore
where IRI_KEY not in (select distinct IRI_KEY from duplicates)
order by IRI_KEY;
quit;
