/* REXX **************************************************************
 *                                                                   *
 *          1998 Candle Corporation. All rights reserved,            *
 *             international copyright secured.                      *
 *    This is an unpublished work protected by Candle Corporation    *
 *    as a trade secret, and is not to be used or disclosed except   *
 *    as provided in Candle Corporation's License Agreement.         *
 *                                                                   *
 *********************************************************************
 *                                                                   *
 * PROGRAM:     DEMOCOMM -- Demonstrate Non-Candle product           *
 *              communication With OG/MVS                            *
 *                                                                   *
 * DESCRIPTION  This program receives commands from an External      *
 *              application (design to work in conjunction With      *
 *              CLIENT_MAIN.REX and CLIENT_RECEIVER.REX) and         *
 *              processes them.  It will echo the received data to   *
 *              the given application and also Return output of      *
 *              the commands                                         *
 *                                                                   *
 *                                                                   *
 * NOTES:                                                            *
 *        1- the parameter received has had the spaces and single    *
 *           quotes translated to dashes and double quotes.  The     *
 *           program change it back before processing.               *
 *                                                                   *
 *        2- EXEC DEMOCOMM 'destappl,command-and-or-text'            *
 *                                                                   *
 *********************************************************************
 *                          Change Log                               *
 *                                                                   *
 * Chg#   Date     Who                Description                    *
 * ----+--------+--------+------------------------------------------ *
 * 000 |99/11/20|JBLAI  |Initial create                              *
 *********************************************************************/

/*                                                                */
/* Receive the destination linkid and the data                    */
/*                                                                */
Trace i
  Parse Arg PC +1 APPL (PC) DATA
/*                                                                */
/* The Data received contains padding characters                  */
/* We neet to get them back to real data                          */
/*                                                                */
Realdata = translate(DATA," '",'-"')
ECHOdata = "Data received:"!!Realdata

/*                                                                */
/* Send Receipt to application listener                           */
/*                                                                */
USRDATA = ECHODATA
RC = SENDDATA()

/*                                                                */
/* Execute the command received                                   */
/*                                                                */

/*                                                                */
/* EXEC XYZ ',testing,the,communication'                          */
/*                                                                */

Parse Var realdata type parm1 parm2
If type = 'EXEC'
   Then Do
          Interpret "RC = "parm1"("parm2")"
          Response = "Comm response:"!!RC
/*                                                                */
/* Send response from the EXEC                                    */
/*                                                                */
          USRDATA = RESPONSE
          RC = SENDDATA()
          Exit
        End

/*                                                                */
/* OPER 'command With its parms'                                  */
/* TYPE PARM1                                                     */
/*      assume option RESP on the oper command                    */
/*                                                                */

If type = 'OPER' Then Do
   Parse Var realdata type parm
   "OPER "PARM "RESP"

   RC = GLBVGET("Line#")

   Do Index = 1 TO Line#
      CurrentLine = "Line"Index
      RC = GLBVGET(CurrentLine)
      USRDATA = value(CurrentLine)
      RC = SENDDATA()
      End

   USRDATA = "EOD"
   RC = SENDDATA()
   Exit
   End

/*                                                                */
/* Other OG/MVS commands such as LINK DISPLAY, WTO, etc.          */
/*                                                                */
          RC = SYSVGET("AOSUBSYS")

          "OPER '"AOSUBSYS REALDATA"' RESP"

          RC = GLBVGET("Line#")

          Do Index = 1 TO Line#
             CurrentLine = "Line"Index
             RC = GLBVGET(CurrentLine)
/*                                                                */
/* Send response from the EXEC                                    */
/*                                                                */
             USRDATA = value(CurrentLine)
             RC = SENDDATA()
          End

          USRDATA = "EOD"
          RC = SENDDATA()

Exit
/*                                                                */
/* Send Data to the Receiver appl                                 */
/*                                                                */
SENDDATA:

    RC = COMSDRCV( appl, USRDATA, "USRDATA" )
    If RC <> 0 Then
       Say "Error encountered in COMSDRCV, RC = " RC
Return RC
