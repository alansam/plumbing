#!/usr/bin/env rexx
/* --- Rexx ------------------------------------------------------- */
-- . ... 1 ... ... 2 ... ... 3 ... ... 4 ... ... 5 ... ... 6 ... ... 7 ... ... 8
/*
 +-----------------------------------------------------------------
 +
 +  © Copyright Alan Sampson 2026
 +
 +-----------------------------------------------------------------
 +
 +  Exec:         datefile00.rex
 +  Created by:   alansampson on 2026/11/28 18:46:22.
 +  Description:
 +
 +-----------------------------------------------------------------

  Add Use information here.
?*
?* Prefix all display lines with a "??" in columns 1-2.
?* Formal comments should be prefixed with "?*".
?* To terminate, place a "?!" in columns 1-2.
?*
?? datefile00.rex
??
?? >-- rexx datefile00.rex --------------------------><
??                          +- : Parms -+
??
??     Parms:
??  +-------------------------------------:
??  +-(--------------------------------+
??      +- ? ----+ +-DEBUG -+ +- ) -+
??      +- HELP -+
??
??  Parms:
??    ? or HELP
??      Show this usage information.
??
??    DEBUG
??      Enable REXX interactive debug.
??
??
??
??
?!

 ------------------------------------------------------------------
 */
Do  /* --- Main --- */

  Boolean = "true false"
  True = (1 == 1)
  False = \True

  Parse arg pgmArgs
  pgmArgs = strip(pgmArgs, "B", "'")

  Parse upper var pgmArgs argStr '(' parmStr ')'
  If wordpos("DEBUG", parmStr) \= 0,
  then,
    Trace "?i"; Nop

  If wordpos("?", parmStr) \= 0,
   | wordpos("HELP", parmStr) \= 0,
  then,
    Call displayUseInformation

  /* Load RexxUtil function package */
  Call RxFuncAdd 'SysLoadFuncs', 'rexxutil', 'SysLoadFuncs'
  Call SysLoadFuncs

  /* -- Enter REXX code here -- */

  say commando

  do label _plumbing

    commando = '' ,
      'pipe' ,
      '"' ||,
      '(dp stall 1000 debug 0 )' ,
        '< ./data/date_tests00.a1 |' ,
        'spec 1-* 4 |' ,
        'console ?' ,
        '-- fin' ||,
      '"'

    address command
      commando

  end _plumbing

  /* Discard function packages */
  Call SysDropFuncs

  Return
End  /* --- Main --- */
Exit

/*%Page
 +-----------------------------------------------------------------
 +  Subroutines
 +-----------------------------------------------------------------
 */
displayUseInformation:
Procedure,
  expose (Boolean)
Do  /* --- Subroutine --- */

  Do _i = 1 to sourceline()
    Parse value sourceline(_i) with _? 3 _text
    Select
      When _? = "??",  /* Help text line  */
      then,
        Say _text

      When _? = "?*",  /* Help comment    */
      then,
        Iterate _i

      When _? = "?!",  /* Help terminator */
      then,
        Leave _i

      Otherwise,
        Iterate _i
    End  /* select */
  End _i
  Drop _i

  Exit 0
End  /* --- Subroutine --- */
Exit

/*
 +-----------------------------------------------------------------
 +  End of module
 +-----------------------------------------------------------------
 */
