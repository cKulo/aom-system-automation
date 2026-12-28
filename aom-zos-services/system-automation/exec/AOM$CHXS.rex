/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*%Copyright Version 01.9  2006.08.22   20:38:45.564063 */              00003108
                                                                        00004000
/*                                                                      00005000
   Function      Cross System STC resource check Exit.                  00006000
                 This is called by AF/OPERATOR when it needs to         00007006
                 determine the state of the resource being managed.     00008000
                                                                        00009000
   Operation     ...                                                    00010000
                                                                        00040000
   Parameters    Resource name                                          00050000
                 Task name                                              00060000
                                                                        00070000
   Returns       START If the resource is active                        00080000
                 STOP  If the resource is inactive                      00090000
                                                                        00100000
*/                                                                      00110000
                                                                        00120000
/*%INCLUDE AO$EXC */                                                    00140000
/*%INCLUDE AO$TRACE */                                                  00150000
                                                                        00160000
True  = (1 == 1)  /* Evaluate Boolean control variables.            */  00170000
False = ^True                                                           00180000
                                                                        00190000
Process = True  /* False - Terminate processing in this function    */  00200000
                /* True  - Continue  processing in this function    */  00210000
                                                                        00220000
/*                                                                      00230000
 +-------------------------------------------------------------         00240000
 +  Validate program arguments.                                         00250000
 +-------------------------------------------------------------         00260000
*/                                                                      00270000
If arg() <> 2 Then Do                                                   00280000
   Parse Source . . ModN .                                              00290000
   Say ModN !! ": Number of parameters invalid."                        00300000
   Process        = False        /* Terminate processing.          */   00310000
   Resource_state = "STOP"       /* Default state.                 */   00320000
   End                                                                  00330000
                                                                        00340000
If Process Then Do                                                      00350000
    /*                                                                  00360000
     +---------------------------------------------------------         00370000
     +  Retrieve the resource and task name from program                00380000
     +  arguments.                                                      00390000
     +---------------------------------------------------------         00400000
    */                                                                  00410000
   Parse Upper Arg ResourceName ., Task .                               00420000
                                                                        00430000
   Alpha    = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"                              00440000
   Number   = "0123456789"                                              00450000
   National = "õ#$"                                                     00460000
                                                                        00470000
   If verify(Task, Alpha !! Number !! National) <> 0,                   00480000
    ! verify(left(Task,1), Alpha !! National) <> 0,                     00490000
    ! length(Task) > 8,                                                 00500000
    ! task = "",                                                        00510000
   Then Do                                                              00520000
      Parse Source . . ModN .                                           00530000
      Say ModN !! ": Task name '" !! Task !! "' is invalid."            00540000
      Process          = False    /* Terminate processing */            00550000
      Resource_state   = "STOP"   /* Default state */                   00560000
      End                                                               00570000
                                                                        00580000
   Drop Alpha Number National                                           00590000
   End                                                                  00600000
                                                                        00610000
If Process Then Do                /* If processing is to continue...*/  00620000
   Call GLBVGET 'AOSID', 'AOTTYPE', 'AOTEXT', 'AOTRAP'                  00620101
   Call SYSVGET 'AOSYSID', 'AOSMFID'                                    00620306
                                                                        00620406
   RC = SHARVGET("SYSTEM","šAFY_POOLSYS")                               00620506
   RC = SHARVGET("SYSTEM","šAFY_POOLPLX")                               00620606
                                                                        00620706
   RC = SHARVGET(šAFY_POOLPLX,"šAFY_RS."AOSMFID"."ResourceName)         00620806
   If RC = 0 Then Do                                                    00620906
      RsData = value("šAFY_RS."AOSMFID"."ResourceName)                  00621006
      Parse Var RsData 1 dlm 2 õACTUAL,                                 00621106
                        (dlm) õARM,                                     00621206
                        (dlm) õCHKEXITFLAG,                             00621306
                        (dlm) õIGNORE,                                  00621405
                        (dlm) õJOBNAME,                                 00621505
                        (dlm) õLASTRETRYDATE,                           00621605
                        (dlm) õLASTRETRYTEXT,                           00621705
                        (dlm) õLASTRETRYTIME,                           00621805
                        (dlm) õLOCK,                                    00621905
                        (dlm) õRCFUSER,                                 00622005
                        (dlm) õRECOVERY,                                00622105
                        (dlm) õRECVENA,                                 00622205
                        (dlm) õRETRYCOUNT,                              00622305
                        (dlm) õROUTE,                                   00622405
                        (dlm) õRSACTS,                                  00622505
                        (dlm) õRSALACT,                                 00622605
                        (dlm) õRSALACTP,                                00622705
                        (dlm) õRSALWAYS,                                00622805
                        (dlm) õRSCAL,                                   00622905
                        (dlm) õRSCEXIT,                                 00623005
                        (dlm) õRSCLASS,                                 00623105
                        (dlm) õRSDESC,                                  00623205
                        (dlm) õRSGROUP,                                 00623305
                        (dlm) õRSMESS,                                  00623405
                        (dlm) õRSNEXIT,                                 00623505
                        (dlm) õRSNEXIT_PARM,                            00623605
                        (dlm) õRSNGROUP,                                00623705
                        (dlm) õRSPREDS,                                 00623805
                        (dlm) õRSPREDWT,                                00623905
                        (dlm) õRSRCVR,                                  00624005
                        (dlm) õRSRETLIM,                                00624105
                        (dlm) õRSRETPRD,                                00624205
                        (dlm) õRSRNAME,                                 00624305
                        (dlm) õRSSCHED,                                 00624405
                        (dlm) õRSSTPWRN,                                00624505
                        (dlm) õRSSYSID,                                 00624605
                        (dlm) õRSTASK,                                  00624705
                        (dlm) õRSTYPE,                                  00624805
                        (dlm) õRSVER,                                   00624905
                        (dlm) õSCHED,                                   00625005
                        (dlm) õSCHEDENA,                                00625105
                        (dlm) õSMFID,                                   00625205
                        (dlm) õUNRECOVERABLE                            00625305
                                                                        00625405
      End                                                               00625505
                                                                        00625605
   IF AOTTYPE <> 'TOD' Then Do                                          00625805
      Parse Var AOTEXT rcf õACTIVITY .                                  00626005
      End                                                               00626105
   Else Do                                                              00626205
      Parse Var õRCFUSER 1 dlm 2 õCMD,                                  00626405
                          (dlm) õTOD                                    00626505
      Parse Var õCMD õACTIVITY .                                        00626605
      End                                                               00632805
   End                                                                  00632905
                                                                        00633005
If Process Then Do                /* If processing is to continue...*/  00633105
   Select                                                               00633205
      When Task = 'CADCOM' Then Do                                      00633305
        XCFGRP = 'ADXGRP01'                                             00633405
        XCFMBR = 'ADMUF01'                                              00633505
        End                                                             00633605
      Otherwise                                                         00633705
      Process = False                                                   00633805
      End                                                               00633905
   End                                                                  00634005
                                                                        00634105
If Process Then Do                /* If processing is to continue...*/  00635005
   Resource_state = "STOP"                                              00640005
   PLXQUERY.0 = 0                                                       00660408
   RC = PLXQUERY('GROUP', XCFGRP, XCFMBR)                               00660508
   If RC = 0 && PLXQUERY.0 > 1 Then Do                                  00660608
      Parse Var PLXQUERY.1 member status system jobname .               00660708
      Say "Resource" ResourceName "is" status "on system" system,       00660808
          "as" jobname                                                  00660908
      If status = "ACTIVE" Then Do                                      00661008
         If system = AOSYSID Then Resource_state = "START"              00661108
                             Else Resource_state = õACTUAL              00661208
/*       Select                                                         00661308
            When õACTIVITY = 'START' Then Do                            00661408
               If system = AOSYSID Then Resource_state = "START"        00661508
               /*Resource_state = "START"*/                             00661608
               Resource_state = õACTUAL                                 00661708
               End                                                      00661808
            When õACTIVITY = 'CHECK' Then Do                            00661908
               If system = AOSYSID Then Resource_state = "START"        00662008
               Else Do                                                  00662108
                  Parse Var õRCFUSER 1 dlm 2 õCMD,                      00662208
                                      (dlm) õTOD                        00662308
                  Parse Var õCMD Resource_state .                       00662408
                  End                                                   00662508
               End                                                      00662608
            When õACTIVITY = 'STOP' Then Do                             00662708
               Resource_state = "START"                                 00662905
               End                                                      00663005
            Otherwise                                                   00663105
            Resource_state = "START"                                    00663205
            End */                                                      00663305
            If Resource_state = '' Then Resource_state = "START"        00663405
         End                                                            00663505
      End                                                               00663605
   End                                                                  00663705
                                                                        00663805
Return Resource_state                                                   00663905
                                                                        00664005
/*%INCLUDE AO$ERROR */                                                  00665000
