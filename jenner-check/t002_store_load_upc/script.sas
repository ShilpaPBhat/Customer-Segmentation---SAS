data groc_store;
infile datalines firstobs = 2;
input IRI_KEY WEEK SY$ GE$ VEND$ ITEM$ UNITS DOLLARS F$ D PR;
if length(SY) = 1 then SY_D = cats('0',SY);else SY_D = SY;
if length(GE) = 1 then GE_D = cats('0',GE);else GE_D = GE;
if length(VEND) = 3 then VEND_D = cats('00',VEND);else VEND_D = VEND;
if length(ITEM) = 1 then ITEM_D = cats('0000',ITEM);
else if length(ITEM) = 2 then ITEM_D = cats('000',ITEM);
else if length(ITEM) = 3 then ITEM_D = cats('00',ITEM);
else if length(ITEM) = 4 then ITEM_D = cats('0',ITEM);else ITEM_D = ITEM;
UPC = cats(SY_D,'-',GE_D,'-',VEND_D,'-',ITEM_D);
datalines;
IRI_KEY WEEK SY GE VEND ITEM UNITS DOLLARS F D PR
200456 1120 10 2 56789 55555 4 7.65 A 2 0
200123 1117 3 1 1234 55555 1 21.50 A 2 0
200789 1114 10 1 1234 1 4 30.30 B 0 1
200456 1117 10 1 4567 22 5 17.00 B 0 1
200789 1116 3 7 1234 333 6 26.29 B 1 0
200123 1118 2 2 1234 333 7 4.02 B 0 0
200123 1114 3 2 4567 4444 7 4.72 B 0 1
200456 1114 3 2 1234 4444 2 6.31 B 0 0
;
run;

proc print data = groc_store(obs=30);run;

data drug_store;
infile datalines firstobs = 2;
input IRI_KEY WEEK SY$ GE$ VEND$ ITEM$ UNITS DOLLARS F$ D PR;
if length(SY) = 1 then SY_D = cats('0',SY);else SY_D = SY;
if length(GE) = 1 then GE_D = cats('0',GE);else GE_D = GE;
if length(VEND) = 3 then VEND_D = cats('00',VEND);else VEND_D = VEND;
if length(ITEM) = 1 then ITEM_D = cats('0000',ITEM);
else if length(ITEM) = 2 then ITEM_D = cats('000',ITEM);
else if length(ITEM) = 3 then ITEM_D = cats('00',ITEM);
else if length(ITEM) = 4 then ITEM_D = cats('0',ITEM);else ITEM_D = ITEM;
UPC = cats(SY_D,'-',GE_D,'-',VEND_D,'-',ITEM_D);
datalines;
IRI_KEY WEEK SY GE VEND ITEM UNITS DOLLARS F D PR
200123 1117 3 1 4567 55555 4 16.65 NONE 2 0
200456 1119 3 1 56789 4444 4 2.34 B 1 0
200123 1115 3 7 4567 55555 2 3.18 NONE 1 1
200123 1120 10 2 56789 4444 2 4.11 NONE 2 0
200123 1118 3 2 4567 4444 3 20.61 B 0 1
200123 1119 2 2 1234 55555 4 25.24 NONE 2 0
200789 1117 3 7 1234 4444 1 5.13 NONE 2 1
200123 1119 10 2 56789 4444 8 11.66 NONE 2 0
;
run;

proc print data = drug_store(obs=30);run;

data store_data;
set drug_store
	groc_store;
run;
