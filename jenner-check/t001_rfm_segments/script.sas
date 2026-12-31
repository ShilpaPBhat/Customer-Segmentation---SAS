/* stand-in for A1.panel_prod_details (panel purchases joined to product brand) */
data rfm1;
infile datalines;
input panid week dollars L5 &$20.;
datalines;
1001 1154 16.78 COLGATE 360
1001 1165 17.51 COLGATE TOTAL
1001 1126 35.63 COLGATE TOTAL
1002 1115 19.60 COLGATE
1002 1126 40.44 COLGATE 360
1003 1137 7.28 COLGATE 360
1003 1128 32.25 COLGATE
1004 1144 2.61 COLGATE TOTAL
1004 1165 7.84 COLGATE 360
1005 1164 14.61 COLGATE WAVE
1006 1164 23.11 COLGATE WAVE
1007 1143 27.95 COLGATE WAVE
1007 1160 12.21 COLGATE
1007 1115 11.75 COLGATE TOTAL
1008 1153 40.60 COLGATE TOTAL
1008 1123 37.70 COLGATE 360
1009 1114 8.67 COLGATE
1010 1141 14.27 COLGATE TOTAL
1010 1130 15.37 COLGATE
1010 1162 39.41 COLGATE TOTAL
1011 1122 5.94 COLGATE WAVE
1011 1143 39.66 COLGATE 360
1012 1148 11.67 COLGATE TOTAL
1012 1142 13.77 COLGATE
1013 1125 11.60 COLGATE TOTAL
1014 1149 5.41 COLGATE
1014 1164 8.71 COLGATE WAVE
1014 1129 14.35 COLGATE
1015 1146 30.71 COLGATE
1016 1142 22.78 COLGATE
1017 1158 19.57 COLGATE TOTAL
1017 1146 17.89 COLGATE WAVE
1017 1149 14.57 COLGATE 360
1018 1121 27.56 COLGATE WAVE
1019 1156 17.54 COLGATE
1019 1127 21.15 COLGATE
1020 1123 18.17 COLGATE 360
1021 1161 8.50 COLGATE TOTAL
1021 1124 16.20 COLGATE WAVE
1022 1146 27.43 COLGATE WAVE
1022 1126 24.40 COLGATE WAVE
1022 1160 25.02 COLGATE
1023 1142 3.49 COLGATE WAVE
1023 1147 20.65 COLGATE 360
1024 1164 16.13 COLGATE
1025 1131 4.99 COLGATE 360
1026 1162 10.54 COLGATE 360
1027 1139 11.68 COLGATE 360
1027 1158 22.11 COLGATE WAVE
1027 1117 13.54 COLGATE 360
1028 1115 7.33 COLGATE 360
1029 1118 18.15 COLGATE TOTAL
1030 1135 37.53 COLGATE
1030 1153 10.05 COLGATE 360
;
run;


proc sql;
create table rfm_colgate as select * from rfm1
where (L5 Like '%COLGATE%');quit;

PROC SQL;
CREATE TABLE RFM_data
AS
(
SELECT PANID, MAX(WEEK) AS Rec, COUNT(WEEK) AS Freq, SUM(DOLLARS) AS Mon
FROM rfm_colgate
GROUP BY PANID
);
quit;

proc sort data= RFM_data out=RFM_out;
by DESCENDING Rec;
run;
proc print data = rfm_out(obs=10);run;

PROC RANK DATA=RFM_out out=RFM_r ties=low groups=4;
var Rec;
ranks R;
run;

proc print data = rfm_r(obs=10);run;

PROC RANK DATA=RFM_r out=RFM_rf ties=low groups=4;
var Freq;
ranks F;
run;

proc print data = rfm_rf(obs=10);run;

PROC RANK DATA=RFM_rf out=RFM_rfm ties=low groups=4;
var Mon;
ranks M;
run;

proc print data = rfm_rfm(obs=10);run;

PROC CORR DATA = rfm_rfm;
VAR R F M; run;

data RFMX;
set RFM_rfm;
R+1;
M+1;
RFMScore=cats(of R M);
run;

DATA groups; SET RFMx;
IF  RFMScore = 44 THEN groups = "Best Customers";
IF  (R= 4) AND (1 <= M <= 3 ) THEN groups = "Potential Loyals";
IF  (R = 3) AND (M = 4 ) THEN groups = "Big Spenders";
IF  (R = 3) AND (1 <= M <= 3 ) THEN groups = "At risk";
IF  (R = 2) AND (3 <= M <= 4 ) THEN groups = "At risk";
IF  (R = 2) AND (1 <= M <= 2 ) THEN groups = "Potential Loyals";
IF  (R = 1) AND (M = 4 ) THEN groups = "Potential Loyals";
IF  (R = 1) AND (1 <= M <= 3 ) THEN groups = "Lost and Non monetary";
RUN;

proc print data = groups(obs = 10);run;

proc means data = groups;
  class groups;
  var M;
  output out=bucketsummary;
run;

proc freq data = groups;run;

proc gchart data = groups;
pie groups/percent = arrow;run;

