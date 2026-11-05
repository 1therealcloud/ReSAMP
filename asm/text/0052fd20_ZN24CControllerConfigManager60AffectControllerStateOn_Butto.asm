.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN24CControllerConfigManager60AffectControllerStateOn_ButtonDown_VehicleAndThirdPersonOnlyEi15eControllerTypeR16CControllerState
public loc_52fd3b
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager60AffectControllerStateOn_ButtonDown_VehicleAndThirdPersonOnlyEi15eControllerTypeR16CControllerState:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [ecx + eax*8 + 0CB0h]
cmp ecx, dword ptr [esp + 4]
jne short loc_52fd3b
mov edx, dword ptr [esp + 0Ch]
mov word ptr [edx + 01Eh], 0FFh
loc_52fd3b:
ret 0Ch
db 090h,090h
.text ends
end
