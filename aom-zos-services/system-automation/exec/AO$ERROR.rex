/*         AO$ERROR - Exception handling routine. */                    00010008
/*                                                                      00020007
   This is the default Error Routine for all user writen EXECS          00030007
*/                                                                      00040007
/* ------------------------------------------------------------------ */00050007
HandleException:                                                        00060007
                                                                        00070014
  $Time = translate('1234.56.78',date('S'),'12345678')"  "time('L')     00071026
  $Current.$TraceOpt = trace('O')                                       00080024
  Parse source . $Mode $ModN .                                          00090024
  $ModN = "++ "$ModN":"                                                 00100024
                                                                        00110007
  Drop $Type $Description $Location $Source                             00120025
  $Condition.           = ""                                            00130024
  $Condition.$Type      = condition("c")                                00140024
  $Condition.$Description = condition("d")                              00150024
  $Condition.$State     = condition("s")                                00160024
  $Condition.$Location  = SIGL                                          00170024
  $Condition.$Source    = strip(sourceline(SIGL),"t")                   00180024
  FF = 'ff'x                                                            00190016
                                                                        00200007
  pad = 16   /* Pad size */                                             00210007
  pc  = "."  /* Pad character */                                        00220007
                                                                        00230007
  Do i = 4 To 5                                                         00230226
     $Line = sourceline(i)                                              00230326
     If pos('/*%Copyright' 'Version', $Line) > 0 Then Do                00230426
        $Version = subword($Line,3,3)                                   00230526
        Leave                                                           00230726
        End                                                             00230826
     End                                                                00230926
                                                                        00231026
  Say $ModN left("Version",pad,pc) $Version                             00231426
  Say $ModN left("Invocation Mode",pad,pc) $Mode                        00240024
  Say $ModN left("Check method",pad,pc) "Exception condition detected." 00250024
  Say $ModN left("Exception type",pad,pc) $Condition.$Type              00260024
  Say $ModN left("Exception state",pad,pc) $Condition.$State            00270024
  Say $ModN left("Time of Error",pad,pc) $Time                          00271028
  Say $ModN left("Source line #",pad,pc) $Condition.$Location           00280024
  Say $ModN left("Source",pad,pc) $Condition.$Source                    00290024
                                                                        00300016
  Select                                                                00310007
     When $Condition.$Type = "ERROR",                                   00320024
        ! $Condition.$Type = "FAILURE",                                 00330024
     Then Do                                                            00340024
        Say $ModN left("Failed cmd",pad,pc) $Condition.$Description     00350024
        Say $ModN left("Return Code",pad,pc) RC                         00360024
        End                                                             00370014
                                                                        00380014
     When $Condition.$Type = "HALT",                                    00390024
     Then Do                                                            00400024
        Say $ModN left("Halt reqst",pad,pc) $Condition.$Description     00410024
        End                                                             00420014
                                                                        00430014
     When $Condition.$Type = "SYNTAX",                                  00440024
     Then Do                                                            00450024
        Say $ModN left("Error text",pad,pc) $Condition.$Description     00460024
        Say $ModN left("REXX error",pad,pc) RC !! "," errortext(RC)     00470024
        End                                                             00480014
                                                                        00490014
     When $Condition.$Type = "NOVALUE",                                 00500024
     Then Do                                                            00510024
        Say $ModN left("Variable",pad,pc) $Condition.$Description       00520024
        End                                                             00530014
                                                                        00540014
     Otherwise Do                                                       00550024
        Say $ModN left("Description",pad,pc) $Condition.$Description    00560024
                                                                        00570014
        If symbol("RC") = "VAR",                                        00580014
        Then Do                                                         00590024
           Say $ModN left("Return Code",pad,pc) RC                      00600024
           End                                                          00610016
        End                                                             00620014
     End /* select */                                                   00630014
                                                                        00640007
  $Current.$TraceOpt = trace($Current.$TraceOpt)                        00650024
  If $Mode = "FUNCTION" Then Return "ERROR"                             00660024
  Return 16                                                             00670014
                                                                        00680014
/* End of  AO$ERROR                                                */   00690011
