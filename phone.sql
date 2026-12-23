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
SPOOL Phone.txt
SELECT phacct,phstatus,phareacode,phphone,NOMBRE,phdate FROM rcvry.PHONE,rcvry.RPT_DAT_486_1 where  phacct=CUENTA AND phacctg='1' and phstatus='A';
spool off

SPOOL ON
SPOOL SMS.txt
Select ACACCT,max(acactdte)  From rcvry.actfil  Where acacctg='1'  and ACACCODE='HR' AND acrccode='SM' and ACACCT IN (SELECT DMACCT FROM rcvry.DELQMST WHERE DMACCTG='1' AND DMCOMPANY='486' AND DMSTATUS IS NULL)  GROUP BY ACACCT;
spool off

SPOOL EM.txt
Select ACACCT,max(acactdte)  From rcvry.actfil  Where acacctg='1'  and ACACCODE='HR' AND acrccode='EM' and ACACCT IN (SELECT DMACCT FROM rcvry.DELQMST WHERE DMACCTG='1' AND DMCOMPANY='486' AND DMSTATUS IS NULL)  GROUP BY ACACCT;
spool off

EXIT
EXIT