* Encoding: UTF-8.
* Encoding: .

GET
  FILE='C:\Users\stikr\Pictures\Komparatív társadalomkutatás\ZA5960_v1-0-0.sav'.
USE ALL.
SELECT IF (COUNTRY = 348 OR COUNTRY = 203 OR COUNTRY = 703 OR COUNTRY = 705 AND YEAR_SDNO = 2013 OR YEAR_SDNO = 2003 OR YEAR_SDNO = 1995).
EXECUTE.

fre v20 v21 v22 v23.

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

RENAME VARIABLES  (fac1_1 = allam_nem).
fre allam_nem. 

GRAPH
  /HISTOGRAM(NORMAL)=allam_nem.

DATASET ACTIVATE $DataSet.
RECODE allam_nem (Lowest thru -1.5=1) (-1.50001 thru -0.25=2) (-0.250001 thru 0.75=3) (0.750001 thru Highest=4) INTO 
    allam_nem4.
VARIABLE LABELS  allam_nem4 'Mennyire büszke az ország gazdasági és politikai eredményeire?'.
EXECUTE.
fre allam_nem4.
val lab allam_nem4
    1'Egyáltalán nem büszke'
    2'Inkább nem büszke'
    3'Inkább büszke'
    4'Nagyon büszke'.
fre allam_nem4.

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

fre v24 v25 v26 v28.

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

RENAME VARIABLES (fac1_1 = kult_nem).
fre kult_nem.

GRAPH
  /HISTOGRAM(NORMAL)=kult_nem.

RECODE kult_nem (Lowest thru -0.75=1) (-0.750001 thru 0=2) (0.0001 thru 0.75=3) (0.750001 thru Highest=4)
    INTO kult_nem4.
VARIABLE LABELS  kult_nem4 'Mennyire büszke az ország kultúrájára?'.
EXECUTE.
fre kult_nem4.
val lab kult_nem4
    1'Egyáltalán nem büszke'
    2'Inkább nem büszke'
    3'Inkább büszke'
    4'Nagyon büszke'.
fre kult_nem4.


FACTOR
  /VARIABLES v42 v43 v44 v45 v46 v47 v48
  /MISSING LISTWISE 
  /ANALYSIS v42 v43 v44 v45 v46 v47 v48
  /PRINT INITIAL EXTRACTION
  /CRITERIA KAISER  FACTORS(1) ITERATE(25)
  /EXTRACTION PC
  /ROTATION NOROTATE
  /METHOD=CORRELATION.



FACTOR
  /VARIABLES v42 v43 v44 v45 v47 v48
  /MISSING LISTWISE 
  /ANALYSIS v42 v43 v44 v45 v47 v48
  /PRINT INITIAL EXTRACTION
  /CRITERIA KAISER  FACTORS(1) ITERATE(25)
  /EXTRACTION PC
  /ROTATION NOROTATE
  /METHOD=CORRELATION.

fre age.
RECODE AGE (Lowest thru 34=1) (35 thru 59=2) (60 thru Highest=3) INTO age3.
VARIABLE LABELS  age3 'Korcsoport (3 kategória)'.
EXECUTE.
val lab age3
    1'34 és fiatalabb'
    2'35 és 59 év között'
    3'60 és idősebb'.
fre age3.

COMPUTE kult_rev = -1 * kult_nem.
COMPUTE allam_rev = -1 * allam_nem.
EXECUTE.

RECODE COUNTRY (203=1) (ELSE=0) INTO cz_dummy.
VARIABLE LABELS cz_dummy 'Csehország (1=igen, 0=nem)'.

RECODE COUNTRY (703=1) (ELSE=0) INTO sk_dummy.
VARIABLE LABELS sk_dummy 'Szlovákia (1=igen, 0=nem)'.

RECODE COUNTRY (705=1) (ELSE=0) INTO sl_dummy.
VARIABLE LABELS sl_dummy 'Szlovénia (1=igen, 0=nem)'.
EXECUTE.

RECODE YEAR_SDNO (2003=1) (ELSE=0) INTO y2003_dummy.
VARIABLE LABELS y2003_dummy 'év 2003 (1=igen, 0=nem)'.

RECODE YEAR_SDNO (2013=1) (ELSE=0) INTO y2013_dummy.
VARIABLE LABELS y2013_dummy 'év 2013 (1=igen, 0=nem)'.
EXECUTE.

REGRESSION
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA
  /CRITERIA=PIN(.05) POUT(.10) TOLERANCE(.0001)
  /DEPENDENT kult_rev
  /METHOD=ENTER cz_dummy sk_dummy sl_dummy
  /SAVE PRED.

REGRESSION
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA
  /CRITERIA=PIN(.05) POUT(.10) TOLERANCE(.0001)
  /DEPENDENT kult_rev
  /METHOD=ENTER cz_dummy sk_dummy sl_dummy y2003_dummy y2013_dummy
  /SAVE PRED.

REGRESSION
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA
  /CRITERIA=PIN(.05) POUT(.10) TOLERANCE(.0001)
  /DEPENDENT kult_rev
  /METHOD=ENTER cz_dummy sk_dummy sl_dummy y2003_dummy y2013_dummy age3 sex 
  /SAVE PRED.

COMPUTE y2003_cz = y2003_dummy * cz_dummy.
COMPUTE y2013_cz = y2013_dummy * cz_dummy.
COMPUTE y2003_sk = y2003_dummy * sk_dummy.
COMPUTE y2013_sk = y2013_dummy * sk_dummy.
COMPUTE y2003_sl = y2003_dummy * sl_dummy.
COMPUTE y2013_sl = y2013_dummy * sl_dummy.
EXECUTE.


REGRESSION
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA
  /CRITERIA=PIN(.05) POUT(.10) TOLERANCE(.0001)
  /DEPENDENT kult_rev
  /METHOD=ENTER cz_dummy sk_dummy sl_dummy 
                   y2003_dummy y2013_dummy 
                   y2003_cz y2013_cz y2003_sk y2013_sk y2003_sl y2013_sl 
                   age3 sex
  /SAVE PRED(pred_kult).


REGRESSION
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA
  /CRITERIA=PIN(.05) POUT(.10) TOLERANCE(.0001)
  /DEPENDENT allam_rev
  /METHOD=ENTER cz_dummy sk_dummy sl_dummy 
                   y2003_dummy y2013_dummy 
                   y2003_cz y2013_cz y2003_sk y2013_sk y2003_sl y2013_sl 
                   age3 sex
  /SAVE PRED(pred_allam).

COMPUTE pred_kult_4  = pred_kult.
COMPUTE pred_allam_4 = pred_allam.

IF (NOT(COUNTRY = 348 OR COUNTRY = 203 OR COUNTRY = 703 OR COUNTRY = 705)) pred_kult_4  = $SYSMIS.
IF (NOT(COUNTRY = 348 OR COUNTRY = 203 OR COUNTRY = 703 OR COUNTRY = 705)) pred_allam_4 = $SYSMIS.
EXECUTE.

GRAPH
  /LINE(MULTIPLE)=MEAN(pred_kult_4) BY YEAR_SDNO BY COUNTRY.
GRAPH
  /LINE(MULTIPLE)=MEAN(pred_allam_4) BY YEAR_SDNO BY COUNTRY.
