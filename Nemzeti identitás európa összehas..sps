* Encoding: UTF-8.

*Adatfájl behívása.
GET
  FILE='C:\Users\szabo\Downloads\ZA5960_v1-0-0.sav'.
DATASET NAME $DataSet WINDOW=FRONT.


fre country.

*Filter létrehozása és filterezés.
recode country  (40 = 1)(100 = 1)(348 = 1)(203 =1)(208 = 1)(246 = 1)(250= 1)(276 = 1)(428 = 1)(528 = 1)(578 = 1)(616 = 1)(620 = 1)(643 = 1)(724 = 1)(752 = 1)(756 = 1)(826 = 1)(372 = 1)(703=1)(705 = 1)(else = 0) into filt1.
filter by filt1.

*Filter ellenőrzése.
fre country.


*Első főkomponens, az államnemzeti büszkeség tesztelése és létrehozása. 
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

*Átnevezés.
RENAME VARIABLES  (fac1_1 = allam_nemp).
var lab allam_nemp "Államnemzeti büszkeség, nem beforgatva".

*Beforgatás.
COMPUTE eu_allam_nem=allam_nemp * ( - 1).
VARIABLE LABELS  eu_allam_nem 'Államnemzeti büszkeséget mérő faktorváltozó, magasabb érték nagyobb büszkeséget jelent'.
EXECUTE.



*Második főkomponens, kultúrnemzeti büszkeség.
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

*Átnevezés.
RENAME VARIABLES (fac1_1 = kult_nemp).
var lab kult_nemp "Kultúrnemzeti büszkeség, nem beforgatva".

*Beforgatás.
COMPUTE eu_kult_nem=kult_nemp * ( - 1).
VARIABLE LABELS  eu_kult_nem 'Kulturnemzeti büszkeséget mérő faktorváltozó, magasbb érték nagyobb büszkeséget jelent'.
EXECUTE.

*Ellenőrzés.
fre eu_allam_nem.
fre eu_kult_nem.



