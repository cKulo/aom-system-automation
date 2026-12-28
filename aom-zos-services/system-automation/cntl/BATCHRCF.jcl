//B48835AC JOB ,'KULOVITS',NOTIFY=&SYSUID,       USER=Z99999B,          00010000
//             CLASS=S,                                                 00020000
//             MSGCLASS=T                                               00030000
//*                                                                     00040000
//IKJEFT01 EXEC PGM=IKJEFT01,DYNAMNBR=50,REGION=4M                      00053001
//SYSEXEC  DD DSN=AOM.LIB.CEXEC,DISP=SHR                                00055000
//         DD DSN=AOM.LIB.EXEC,DISP=SHR                                 00056000
//SYSTSPRT DD SYSOUT=*                                                  00058000
//SYSTSIN  DD *                                                         00059101
 AOM$AOB RSM CMD('RCF START TCICS4') ENVIRONMENT(SY3)                   00070001
