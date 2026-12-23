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
SPOOL correo.txt		
SELECT adacct,adstatus,adaddr1,NOMBRE FROM rcvry.address,rcvry.RPT_DAT_486_1 where  ADACCT=CUENTA AND ADACCTG='1' AND ADSTATUS='A' and ADTYPE='3';
spool off

EXIT																																		