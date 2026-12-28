//B48835AD JOB ,'KULOVITS',NOTIFY=&SYSUID, USER=C49583A,                00010001
//             CLASS=2,                                                 00020000
//             MSGCLASS=T                                               00030000
//*                                                                     00040000
//CEMT     EXEC AOMBTCH ,DEBUG=DEBUG                                    00130004
//SYSIN    DD *                                                         00150000
T1  CEMT I FILE(*)                                                      00203004
/*                                                                      00204002
//                                                                      00205002
T5  CEMT S PROG(LPDHELP) NEW                                            00210001
