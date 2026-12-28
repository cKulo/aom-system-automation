/* REXX */                                                              00010000
                                                                        00020000
/* trace i */                                                           00030000
                                                                        00031000
parse upper arg name                                                    00032000
if name = '' then return 8                                              00033000
                                                                        00034000
 "REXXC     'AOM.LIB.EXEC("name")'",                                    00035000
     "CEXEC('AOM.LIB.CEXEC.N("name")')",                                00036000
     "IEXEC('AOM.LIB.IEXEC.N("name")')",                                00037000
    "OBJECT('AOM.LIB.OBJ.N("name")')",                                  00038000
     "PRINT('AOM.LIB.LIST.N("name")')",                                 00039000
   "CONDENSE SLINE XREF TERM TRACE"                                     00040000
