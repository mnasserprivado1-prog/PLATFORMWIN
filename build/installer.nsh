!include "MUI2.nsh"
!include "nsDialogs.nsh"

Var ThanksDialog
Var ThanksManal
Var ThanksNoura

Page custom ThanksPageCreate ThanksPageLeave

Function ThanksPageCreate
  nsDialogs::Create 1018
  Pop $ThanksDialog
  ${If} $ThanksDialog == error
    Abort
  ${EndIf}

  ${NSD_CreateLabel} 0 0 100% 28u "SPECIAL THANKS"
  Pop $0

  ${NSD_CreateLabel} 0 34u 100% 22u "Please join us in thanking:"
  Pop $0

  ${NSD_CreateCheckbox} 0 66u 100% 22u "DR MANAL SALAH"
  Pop $ThanksManal
  ${NSD_SetState} $ThanksManal ${BST_CHECKED}

  ${NSD_CreateCheckbox} 0 94u 100% 22u "DR NOURA RAMDAN"
  Pop $ThanksNoura
  ${NSD_SetState} $ThanksNoura ${BST_CHECKED}

  nsDialogs::Show
FunctionEnd

Function ThanksPageLeave
FunctionEnd
