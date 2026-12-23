SET linesize 8000
SET colsep "|"
SET pagesize 0
SET newpage none
SET feedback off
SET termout off
SET recsep off
SET sqlprompt ""
SET TRIMSPOOL ON
SET echo off


SPOOL ON
SPOOL dat.txt

SELECT 
GRUPO,
FOLIO,
CUENTA,
NOMBRE,
CALLE,
COL,
DEL_MUNI,
ESTADO,
CP,
MAIL,
CLIENTE,
TO_CHAR(FE_ASIG,'MM/DD/YYYY'),
ESTATUS,
SDO_ACT,
CAPITAL,
TIPO,
TO_CHAR(FE_ULT_SR,'MM/DD/YYYY'),
ULT_CA_SR,
ULT_CR_SR,
ABAN_SR,
TO_CHAR(FE_ULT_CR,'MM/DD/YYYY'),
ABAN_CR,
tel1,
tel2,
tel3,
nombre2,
d_prod,
fe_castigo,
fe_pp,
NVA,
ULT_VISITA,
ULT_CARTA,
ULT_SMS,
ULT_DISCA,
ULT_MAIL,
etiqueta1,
SEG_CICLO,
CLASIFICA,
pag_min,
sub_pro,
leyenda,
SEGMENTO,
ETIQUETA2,
saldo_ven,
saldo1,
saldo2,
saldo3,
ult_herra,
CONT_VISITA,
CONT_CARTA,
CONT_SMS,
CONT_DIS,
CONT_MAIL,
ETIQUETA3,
cuenta2,
ETIQUETA_5,
CONT_BLAS,
ETIQUETA_6,
Ctn_Ls,
Ctn_Le,
etiqueta9,
PVS,
etiqueta10,
etiqueta12
from rcvry.rpt_dat_486_1;
spool off
EXIT
