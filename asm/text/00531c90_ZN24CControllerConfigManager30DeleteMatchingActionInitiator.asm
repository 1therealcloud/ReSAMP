.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CControllerConfigManager13GetActionTypeE18e_ControllerAction:near
extern _ZN24CControllerConfigManager28DeleteMatchingCommonControlsE18e_ControllerActioni15eControllerType:near
extern _ZN24CControllerConfigManager29DeleteMatchingVehicleControlsE18e_ControllerActioni15eControllerType:near
extern _ZN24CControllerConfigManager31DeleteMatching3rdPersonControlsE18e_ControllerActioni15eControllerType:near
extern _ZN24CControllerConfigManager32DeleteMatching1rstPersonControlsE18e_ControllerActioni15eControllerType:near
extern _ZN24CControllerConfigManager35DeleteMatching1rst3rdPersonControlsE18e_ControllerActioni15eControllerType:near
extern _ZN24CControllerConfigManager39DeleteMatchingVehicle_3rdPersonControlsE18e_ControllerActioni15eControllerType:near
public _ZN24CControllerConfigManager30DeleteMatchingActionInitiatorsE18e_ControllerActioni15eControllerType
public loc_531caa
public loc_531cb6
public loc_531cbc
public loc_531cde
public loc_531d03
public loc_531d32
public loc_531d41
public loc_531d70
public loc_531da9
public loc_531dd1
public loc_531de5
public loc_531de7
public loc_531dec
public loc_531dfc
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager30DeleteMatchingActionInitiatorsE18e_ControllerActioni15eControllerType:
push ebp
mov ebp, dword ptr [esp + 010h]
cmp ebp, 3
push edi
mov edi, ecx
db 0Fh,087h,046h,01h,00h,00h ; ja 0x531de7
push ebx
push esi
db 0FFh,024h,0ADh,0ECh,01Dh,053h,00h ; jmp dword ptr [ebp*4 + 0x531dec]
loc_531caa:
mov ebx, dword ptr [esp + 018h]
cmp ebx, 0420h
jmp short loc_531cbc
loc_531cb6:
mov ebx, dword ptr [esp + 018h]
test ebx, ebx
loc_531cbc:
db 0Fh,084h,023h,01h,00h,00h ; je 0x531de5
mov esi, dword ptr [esp + 014h]
push esi
mov ecx, edi
call near ptr _ZN24CControllerConfigManager13GetActionTypeE18e_ControllerAction
cmp eax, 5
db 0Fh,087h,0Eh,01h,00h,00h ; ja 0x531de5
db 0FFh,024h,085h,0FCh,01Dh,053h,00h ; jmp dword ptr [eax*4 + 0x531dfc]
loc_531cde:
push ebp
push ebx
push esi
mov ecx, edi
call near ptr _ZN24CControllerConfigManager28DeleteMatchingCommonControlsE18e_ControllerActioni15eControllerType
push ebp
push ebx
push esi
mov ecx, edi
call near ptr _ZN24CControllerConfigManager32DeleteMatching1rstPersonControlsE18e_ControllerActioni15eControllerType
push ebp
push ebx
push esi
mov ecx, edi
call near ptr _ZN24CControllerConfigManager35DeleteMatching1rst3rdPersonControlsE18e_ControllerActioni15eControllerType
pop esi
pop ebx
pop edi
pop ebp
ret 0Ch
loc_531d03:
push ebp
push ebx
push esi
mov ecx, edi
call near ptr _ZN24CControllerConfigManager28DeleteMatchingCommonControlsE18e_ControllerActioni15eControllerType
push ebp
push ebx
push esi
mov ecx, edi
call near ptr _ZN24CControllerConfigManager35DeleteMatching1rst3rdPersonControlsE18e_ControllerActioni15eControllerType
push ebp
push ebx
push esi
mov ecx, edi
call near ptr _ZN24CControllerConfigManager31DeleteMatching3rdPersonControlsE18e_ControllerActioni15eControllerType
push ebp
push ebx
mov ecx, edi
push esi
call near ptr _ZN24CControllerConfigManager39DeleteMatchingVehicle_3rdPersonControlsE18e_ControllerActioni15eControllerType
pop esi
pop ebx
pop edi
pop ebp
ret 0Ch
loc_531d32:
push ebp
push ebx
push esi
mov ecx, edi
call near ptr _ZN24CControllerConfigManager28DeleteMatchingCommonControlsE18e_ControllerActioni15eControllerType
jmp near ptr loc_531dd1
loc_531d41:
push ebp
push ebx
push esi
mov ecx, edi
call near ptr _ZN24CControllerConfigManager28DeleteMatchingCommonControlsE18e_ControllerActioni15eControllerType
push ebp
push ebx
push esi
mov ecx, edi
call near ptr _ZN24CControllerConfigManager35DeleteMatching1rst3rdPersonControlsE18e_ControllerActioni15eControllerType
push ebp
push ebx
push esi
mov ecx, edi
call near ptr _ZN24CControllerConfigManager31DeleteMatching3rdPersonControlsE18e_ControllerActioni15eControllerType
push ebp
push ebx
push esi
mov ecx, edi
call near ptr _ZN24CControllerConfigManager29DeleteMatchingVehicleControlsE18e_ControllerActioni15eControllerType
pop esi
pop ebx
pop edi
pop ebp
ret 0Ch
loc_531d70:
push ebp
push ebx
push esi
mov ecx, edi
call near ptr _ZN24CControllerConfigManager28DeleteMatchingCommonControlsE18e_ControllerActioni15eControllerType
push ebp
push ebx
push esi
mov ecx, edi
call near ptr _ZN24CControllerConfigManager32DeleteMatching1rstPersonControlsE18e_ControllerActioni15eControllerType
push ebp
push ebx
push esi
mov ecx, edi
call near ptr _ZN24CControllerConfigManager35DeleteMatching1rst3rdPersonControlsE18e_ControllerActioni15eControllerType
push ebp
push ebx
push esi
mov ecx, edi
call near ptr _ZN24CControllerConfigManager31DeleteMatching3rdPersonControlsE18e_ControllerActioni15eControllerType
push ebp
push ebx
mov ecx, edi
push esi
call near ptr _ZN24CControllerConfigManager39DeleteMatchingVehicle_3rdPersonControlsE18e_ControllerActioni15eControllerType
pop esi
pop ebx
pop edi
pop ebp
ret 0Ch
loc_531da9:
push ebp
push ebx
push esi
mov ecx, edi
call near ptr _ZN24CControllerConfigManager28DeleteMatchingCommonControlsE18e_ControllerActioni15eControllerType
push ebp
push ebx
push esi
mov ecx, edi
call near ptr _ZN24CControllerConfigManager32DeleteMatching1rstPersonControlsE18e_ControllerActioni15eControllerType
push ebp
push ebx
push esi
mov ecx, edi
call near ptr _ZN24CControllerConfigManager35DeleteMatching1rst3rdPersonControlsE18e_ControllerActioni15eControllerType
push ebp
push ebx
push esi
mov ecx, edi
call near ptr _ZN24CControllerConfigManager31DeleteMatching3rdPersonControlsE18e_ControllerActioni15eControllerType
loc_531dd1:
push ebp
push ebx
mov ecx, edi
push esi
call near ptr _ZN24CControllerConfigManager29DeleteMatchingVehicleControlsE18e_ControllerActioni15eControllerType
push ebp
push ebx
mov ecx, edi
push esi
call near ptr _ZN24CControllerConfigManager39DeleteMatchingVehicle_3rdPersonControlsE18e_ControllerActioni15eControllerType
loc_531de5:
pop esi
pop ebx
loc_531de7:
pop edi
pop ebp
ret 0Ch
loc_531dec:
dd offset loc_531caa
db 0AAh,01Ch,053h,00h,0B6h,01Ch,053h,00h,0B6h,01Ch,053h,00h
loc_531dfc:
dd offset loc_531cde
db 03h,01Dh,053h,00h,032h,01Dh,053h,00h,041h,01Dh,053h,00h,0A9h,01Dh,053h,00h
db 070h,01Dh,053h,00h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
