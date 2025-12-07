* Encoding: UTF-8.
GET
  FILE='C:\Users\szabo\Downloads\ZA5960_v1-0-0.sav'.
DATASET NAME $DataSet WINDOW=FRONT.

fre v20.

fre country.

recode country (348 = 1)(203 =1)(703=1)(705 = 1)(else = 0) into filt1.
filter by filt1.

fre country.



DATASET ACTIVATE DataSet1.
FACTOR
  /VARIABLES v20 v21 v22 v23
  /MISSING LISTWISE 
  /ANALYSIS v20 v21 v22 v23
  /PRINT INITIAL EXTRACTION
  /CRITERIA KAISER  FACTORS(1) ITERATE(25)
  /EXTRACTION PC
  /ROTATION NOROTATE
  /METHOD=CORRELATION.



FACTOR
  /VARIABLES v20 v21 v22 v23
  /MISSING LISTWISE 
  /ANALYSIS v20 v21 v22 v23
  /PRINT INITIAL EXTRACTION
  /CRITERIA KAISER  FACTORS(1) ITERATE(25)
  /EXTRACTION PC
  /ROTATION NOROTATE
  /SAVE REG(ALL)
  /METHOD=CORRELATION.

RENAME VARIABLES  (fac1_1 = allam_nemp).
var lab allam_nemp "".
fre allam_nemp. 



FACTOR
  /VARIABLES v24 v25 v26 v27 v28
  /MISSING LISTWISE 
  /ANALYSIS v24 v25 v26 v27 v28
  /PRINT INITIAL EXTRACTION
  /CRITERIA KAISER  FACTORS(1) ITERATE(25)
  /EXTRACTION PC
  /ROTATION NOROTATE
  /METHOD=CORRELATION.



FACTOR
  /VARIABLES v24 v25 v26 v28
  /MISSING LISTWISE 
  /ANALYSIS v24 v25 v26 v28
  /PRINT INITIAL EXTRACTION
  /CRITERIA KAISER  FACTORS(1) ITERATE(25)
  /EXTRACTION PC
  /ROTATION NOROTATE
  /METHOD=CORRELATION.



FACTOR
  /VARIABLES v24 v25 v26 v28
  /MISSING LISTWISE 
  /ANALYSIS v24 v25 v26 v28
  /PRINT INITIAL EXTRACTION
  /CRITERIA KAISER  FACTORS(1) ITERATE(25)
  /EXTRACTION PC
  /ROTATION NOROTATE
  /SAVE REG(ALL)
  /METHOD=CORRELATION.

RENAME VARIABLES (fac1_1 = kult_nemp).
var lab kult_nemp "".
fre kult_nemp.




COMPUTE allam_nem=allam_nemp * ( - 1).
VARIABLE LABELS  allam_nem 'Államnemzetiességet mérő faktorváltozó'.
EXECUTE.

COMPUTE kult_nem=kult_nemp * ( - 1).
VARIABLE LABELS  kult_nem 'Kulturnemzetiességet mérő faktorváltozó'.
EXECUTE.



DESCRIPTIVES VARIABLES=allam_nem kult_nem
  /STATISTICS=MEAN STDDEV RANGE MIN MAX.

FREQUENCIES VARIABLES=allam_nem kult_nem
  /HISTOGRAM
  /ORDER=ANALYSIS.




RECODE allam_nem (Lowest thru -0.75=1) (-0.76 thru 0.75=2) (0.76 thru Highest=3) (ELSE=SYSMIS) INTO 
    allam_kat.
VARIABLE LABELS  allam_kat 'Államnemzetiesség, kategoriális változó'.
EXECUTE.
val lab allam_kat 1'Kissé államnemzeties' 2'Közepesen államnemzeties' 3'Nagyon államnemzeties'.
fre allam_kat.

RECODE kult_nem (Lowest thru -0.75=1) (-0.76 thru 0.75=2) (0.76 thru Highest=3) (ELSE=SYSMIS) INTO 
    kult_kat.
VARIABLE LABELS  kult_kat 'Kulturnemzetiesség, kategoriális változó'.
EXECUTE.
val lab kult_kat 1'Kissé kulturnemzeties' 2'Közepesen kulturnemzeties' 3'Nagyon kulturnemzeties'.
fre kult_kat.


fre allam_nem allam_nemp.




CROSSTABS
  /TABLES=allam_kat BY COUNTRY BY YEAR_SDNO
  /FORMAT=AVALUE TABLES
  /STATISTICS=CHISQ PHI 
  /CELLS=COUNT COLUMN ASRESID 
  /COUNT ROUND CELL.

CROSSTABS
  /TABLES=kult_kat BY COUNTRY BY YEAR_SDNO
  /FORMAT=AVALUE TABLES
  /STATISTICS=CHISQ PHI 
  /CELLS=COUNT COLUMN ASRESID 
  /COUNT ROUND CELL.



