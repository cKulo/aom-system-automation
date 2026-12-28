//B48835AD JOB ,'KULOVITS',NOTIFY=&SYSUID,                              00001000
//             CLASS=S,                                                 00002001
//             MSGCLASS=T                                               00003000
//*                                                                     00004000
//AOM      EXEC AOMBTCH,TRACE=TRACE                                     00005000
//SYSIN    DD *                                                         00006000
RSM 'RCF START TCICS4'                                                  00007100
APPLID T4                                                               00007200
IF LASTCC = 0 THEN DO                                                   00007300
   EXEC LSOFT 'STATUS SPOOL T4'                                         00007600
   END                                                                  00007700
/*                                                                      00007800
/*                                                                      00008000
//                                                                      00009000
