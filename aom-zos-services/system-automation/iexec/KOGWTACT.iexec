/* REXX */
/*********************************************************************/
/*                                                                   */
/*                                                                   */
/*                      Candle   Corporation                         */
/*                       Copyright (C) 1997-2002                     */
/*                             U.S.A.                                */
/*      All Rights Reserved. Use permissible by license only.        */
/*                                                                   */
/*                     OG/MVS SENUREXX Files                         */
/*                                                                   */
/*    These SENUREXX files serve as models or reference sources for  */
/*    the design and implementation of OG/MVS REXX execs. As they    */
/*    were developed by a variety of users, they may need            */
/*    modification and thorough testing in your environment.         */
/*                                                                   */
/*********************************************************************/
/*                                                                   */
/*                                                                   */
/*   NAME        KOGWTACT                       STATUS    SENUREXX   */
/*                                                                   */
/*   SITE        Candle Corporation             CREATED   96/03/28   */
/*                                                                   */
/*   AUTHOR      Candle Corporation                                  */
/*                                                                   */
/*   FUNCTION                                                        */
/*           Sample action exec to issue a WTO                       */
/*                                                                   */
/*   OPERATION                                                       */
/*           Issue WTO message.  The message is created by           */
/*           concatenating the passed arguments into a single        */
/*           string.                                                 */
/*                                                                   */
/*   PARAMETERS                                                      */
/*           One or more substring from which the message            */
/*           will be contructed.                                     */
/*                                                                   */
/*   RET CODES                                                       */
/*           0 = successful issue of WTO                             */
/*               See OG/MVS documentation for other codes            */
/*                                                                   */
/*   EXEC BY     N/A                                                 */
/*                                                                   */
/*   EXECUTES    N/A                                                 */
/*                                                                   */
/*   SYSTEM      OG/MVS                                              */
/*                                                                   */
/*   NOTES                                                           */
/*                                                                   */
/*********************************************************************/
/*                          Change Log                               */
/*                                                                   */
/*   Date    Init.                    Description                    */
/* ---------+-----+------------------------------------------------- */
/* 96/03/28 ! TKH !Created.    QOG2465 Initial release.              */
/*********************************************************************/
msg=""
DO i=1 to ARG()
   msg=msg!!ARG(i)
END

/*  Issue message with descriptor code 2, hilighted scrollable msg   */
Address afhost,
  "WTO '"!!msg!!"' DESC(2) NOMSGID"

Return RC                      /* return code from WTO command issue */

