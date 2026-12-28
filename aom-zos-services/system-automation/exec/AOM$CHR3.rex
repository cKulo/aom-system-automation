/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
                                                                        00004000
/*                                                                      00005000
   Function      SAP R/3 resource check exit.  Scans ASCBs              00006004
                 with taskname !! "CI" and returns either               00007004
                 START or STOP based on the resource status.            00008004
                 This is called by AF/OPERATOR when it needs            00009004
                 to determine the state of the resource                 00010004
                 being managed.                                         00011004
                                                                        00020000
   Operation                                                            00030000
                 If ACTIVE     then return 'START'                      00040000
                 If not ACTIVE then return 'STOP'                       00050000
                                                                        00060000
   Parameters    Resource name                                          00070000
                 Task name                                              00080000
                                                                        00090000
   Returns        START if the resource is active                       00100000
                  STOP  if the resource is inactive                     00110000
                                                                        00120000
*/                                                                      00130000
                                                                        00140000
Do                                                                      00150000
/*%INCLUDE AO$EXC */                                                    00160000
/*%INCLUDE AO$TRACE */                                                  00170000
                                                                        00180000
  True  = (1 == 1)  /* Evaluate Boolean control variables.            */00190000
  False = ^True                                                         00200000
                                                                        00210000
  Process = True  /* False - Terminate processing in this function    */00220000
                  /* True  - Continue  processing in this function    */00230000
                                                                        00240000
  /*                                                                    00250000
   +-------------------------------------------------------------       00260000
   +  Validate program arguments.                                       00270000
   +-------------------------------------------------------------       00280000
  */                                                                    00290000
  If arg() <> 2 then Do                                                 00300000
    Parse source . . ModN .                                             00310000
    Say ModN !! ": Number of parameters invalid."                       00320000
    Process        = False        /* Terminate processing.          */  00330000
    Resource_state = "STOP"       /* Default state.                 */  00340000
    End                                                                 00350000
                                                                        00360000
/*   UNIX System Service not supported under this environment           00360104
  If ^active("OMVS") Then Do                                            00361002
    Say ModN !! ": Unix System Services not active"                     00363002
    Process        = False                                              00364003
    Resource_state = "STOP"                                             00365003
    End                                                                 00366002
*/                                                                      00366103
                                                                        00367002
  If Process then Do                                                    00370000
      /*                                                                00380000
       +---------------------------------------------------------       00390000
       +  Retrieve the resource and task name from program              00400000
       +  arguments.                                                    00410000
       +---------------------------------------------------------       00420000
      */                                                                00430000
    Parse upper arg Resource ., Task .                                  00440000
                                                                        00450000
    Alpha    = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"                             00460000
    Number   = "0123456789"                                             00470000
    National = "õ#$"                                                    00480000
                                                                        00490000
    If verify(Task, Alpha !! Number !! National) <> 0,                  00500000
     ! verify(left(Task,1), Alpha !! National) <> 0,                    00510000
     ! length(Task) > 8,                                                00520000
     ! task = "",                                                       00530000
    then Do                                                             00540000
      Parse source . . ModN .                                           00550000
      Say ModN !! ": Task name '" !! Task !! "' is invalid."            00560000
      Process          = False    /* Terminate processing */            00570000
      Resource_state   = "STOP"   /* Default state */                   00580000
      End                                                               00590000
                                                                        00600000
    Drop Alpha Number National                                          00610000
    End                                                                 00620000
                                                                        00630000
  If Process Then Do                /* If processing is to continue...*/00640003
     Resource_state   = "STOP"                                          00640100
/*                                                                      00640203
     If syscalls('ON') > 4 Then Do                                      00640303
        Say 'OMVS Initialization failure in AOM$CHR3'                   00640403
        End                                                             00640500
     Else Do                                                            00640700
        Select                                                          00640900
           When Task = "X01" Then Do                                    00641000
              address syscall                                           00641101
              "access '/usr/sap/X01/DVEBMGS00/work/kill.sap'" f_ok      00641201
              If RETVAL = 0 Then Resource_state   = "START"             00641301
                            Else Resource_state   = "STOP"              00641501
              End                                                       00641601
           When Task = "Y01" Then Do                                    00641701
              address syscall                                           00641801
              "access '/usr/sap/Y01/DVEBMGS01/work/kill.sap'" f_ok      00641901
              If RETVAL = 0 Then Resource_state   = "START"             00642001
                            Else Resource_state   = "STOP"              00642101
              End                                                       00642201
           Otherwise                                                    00642701
           End                                                          00642801
        End                                                             00644000
*/                                                                      00644103
     ASCB = RxASCB(Task"CI*")                                           00644203
     If length(ASCB) > 1 Then Resource_state   = "START"                00644404
                         Else Resource_state   = "STOP"                 00644503
     End                                                                00662003
                                                                        00663000
  Return Resource_state                                                 00664000
End                                                                     00665000
                                                                        00666000
/*%INCLUDE AO$ERROR */                                                  00667000
