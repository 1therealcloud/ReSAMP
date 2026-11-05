.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType:near
public _ZN24CControllerConfigManager39DeleteMatchingVehicle_3rdPersonControlsE18e_ControllerActioni15eControllerType
public loc_531bd0
public loc_531bdf
public loc_531bea
public loc_531bf2
public loc_531c03
public loc_531c08
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager39DeleteMatchingVehicle_3rdPersonControlsE18e_ControllerActioni15eControllerType:
mov eax, dword ptr [esp + 0Ch]
cmp eax, 3
db 077h,03Ah ; ja 0x531c03
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x531c08]
dd offset loc_531c08
loc_531bd0:
mov edx, dword ptr [esp + 8]
cmp edx, 0420h
jne short loc_531bf2
ret 0Ch
loc_531bdf:
mov edx, dword ptr [esp + 8]
test edx, edx
jne short loc_531bf2
ret 0Ch
loc_531bea:
mov edx, dword ptr [esp + 8]
test edx, edx
je short loc_531c03
loc_531bf2:
cmp edx, dword ptr [ecx + eax*8 + 0CB0h]
jne short loc_531c03
push eax
push 0Ah
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531c03:
ret 0Ch
mov edi, edi
loc_531c08:
dd offset loc_531bd0
dd offset loc_531bd0
dd offset loc_531bea
dd offset loc_531bdf
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
