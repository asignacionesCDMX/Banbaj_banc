
SET SAFETY OFF
CLOSE TABLES
SET DATE AMERICAN
SET CENTURY on


CLOSE TABLES
public arch2
CD C:\C_486
RUN del *.zip
RUN del *.xls
RUN del *.txt


DO CONEXION

sql1=DISTRITO+"procedure1.sql"
RUN &sql1
sql2=DISTRITO+"baja1.sql"
RUN &sql2
sql3=DISTRITO+"PPS.sql"
RUN &sql3
sql13=DISTRITO+"ip.sql"
RUN &sql13

sql14=DISTRITO+"PHONE.sql"
RUN &sql14

sql15=DISTRITO+"correo.sql"
RUN &sql15

USE dat_gral
ZAP
APPEND FROM dat TYPE DELIMITED WITH CHARACTER "|"

USE dat
ZAP
APPEND FROM  dat_gral


**IVETTE FLORES 11/11/2016
*UPDATE a SET a.saldo1=b.saldo1 from C:\C_486\dat a, b:\asignaciones\dats\dat486 b WHERE a.cuenta=b.cuenta
*UPDATE a SET a.saldo2=b.saldo2 from C:\C_486\dat a, b:\asignaciones\dats\dat486 b WHERE a.cuenta=b.cuenta
*UPDATE a SET a.saldo3=b.saldo3 from C:\C_486\dat a, b:\asignaciones\dats\dat486 b WHERE a.cuenta=b.cuenta
USE pps
ZAP
APPEND FROM pps TYPE DELIMITED WITH CHARACTER "|"
CLOSE TABLES

USE ip
ZAP
APPEND FROM ip TYPE DELIMITED WITH CHARACTER "|"


CLOSE TABLES


USE tel
ZAP
APPEND FROM PHONE TYPE DELIMITED WITH CHARACTER "|"
CLOSE TABLES

USE SMS
ZAP
APPEND FROM SMS TYPE DELIMITED WITH CHARACTER "|"
CLOSE TABLES


USE EMAIL
ZAP
APPEND FROM EM TYPE DELIMITED WITH CHARACTER "|"
CLOSE TABLES

UPDATE a SET a.FOLIO=b.FOLIO,a.ESTATUS=b.ESTATUS,A.SDO_ACT=B.SDO_ACT from TEL a, DAT b WHERE a.cuenta=b.cuenta
CLOSE TABLES
UPDATE a SET a.FE_SMS=b.FE_SMS from TEL a, SMS b WHERE a.cuenta=b.cuenta
CLOSE TABLES
UPDATE a SET a.FE_EMAIL=b.FE_EMAIL from TEL a, EMAIL b WHERE a.cuenta=b.cuenta
CLOSE TABLES

USE CORREO
ZAP
APPEND FROM CORREO TYPE DELIMITED WITH CHARACTER "|"
CLOSE TABLES


ConHnd2 = SQLSTRINGCONNECT("uid=sa;pwd=cyber_2012;server=192.168.50.53" + "" + ";driver={SQL Server};database=" + "agenda" + ";DSN='';Trusted_Connection=no")
sqlselect = "select cartera,gerente,FUNCION,SUBSTRING(contra,1,8) AS CONTRA,mes from contra  where cartera='BAJIO';"
SQLEXEC(ConHnd2,sqlselect)
COPY TO pwd_dat
SQLDISCONNECT(ConHnd2)
USE pwd_dat
STORE ALLTRIM(contra) TO CTRSN

arch="dat_"+STRTRAN(DTOC(DATE()),"/","")+"_"+STRTRAN(TIME(),":","")+".xls"
*archz="z:\dat_BANJIO_"+STRTRAN(DTOC(DATE()),"/","")+"_"+STRTRAN(TIME(),":","")
archz1="L:\MX_G1MCT_DTBJIG_"+STRTRAN(DTOC(DATE()),"/","")+"_"+STRTRAN(TIME(),":","")
archa="promesas_"+STRTRAN(DTOC(DATE()),"/","")+"_"+STRTRAN(TIME(),":","")+".xls"
archb="gestion_"+STRTRAN(DTOC(DATE()),"/","")+"_"+STRTRAN(TIME(),":","")+".xls"
archV="TELEFONOS"+STRTRAN(DTOC(DATE()),"/","")+"_"+STRTRAN(TIME(),":","")+".xls"
archC="CORREO"+STRTRAN(DTOC(DATE()),"/","")+"_"+STRTRAN(TIME(),":","")+".xls"

arch1="dat_BANJIO_"+STRTRAN(DTOC(DATE()),"/","")+"_"+STRTRAN(TIME(),":","")+".zip"
arch2="c:\c_486\dat_BANJIO_"+STRTRAN(DTOC(DATE()),"/","")+"_"+STRTRAN(TIME(),":","")+".zip"

archi="IP_"+STRTRAN(DTOC(DATE()),"/","")+"_"+STRTRAN(TIME(),":","")+".xls"

*CTRSN='DTI_'+SUBSTR(STRTRAN(DTOC(DATE()),"/",""),1,2)+SUBSTR(STRTRAN(DTOC(DATE()),"/",""),5,4)
CTRSN=contra

USE dat
COPY TO &arch foxplus
*COPY TO &archz foxplus
COPY TO &archz1 foxplus
USE pps
COPY TO &archa foxplus
USE sepp
COPY TO &archb foxplus
CLOSE TABLES
USE ip
COPY TO &archi foxplus
CLOSE TABLES

SELECT FOLIO,CUENTA,NOMBRE,ESTATUS,SDO_ACT,LADA,TEL,STATUS,FE_SMS,FE_EMAIL FROM TEL  INTO CURSOR NOFILTER
COPY TO &archV foxplus
CLOSE TABLES

SELECT * FROM CORREO  INTO CURSOR NOFILTER
COPY TO &archC foxplus
CLOSE TABLES
************************************
*STORE "SERTEC2016" TO CTRSN

SET PATH TO FULLPATH('C:\C_486')
	SET CLASSLIB TO 'C:\C_486\zip.vcx' ADDITIVE  
	oZip=CREATEOBJECT('Zip.Zip')
	WITH oZip
		.ArchivoZip=(arch1)
*		.ArchivoZip=('C:\resultado.ZIP')
		.ArchivosIncluir='&arch|&archa|&archi|&archV|&archC'
*		.ArchivosIncluir2='&NMEFLI'
		.Contraseña=CTRSN
		.Comprimir()

ENDWITH 
CLOSE TABLES
DO BANJIO                                        
*MESSAGEBOX("SE HAN ENVIADO CORREOS.",0,"BIEN HECHO")





