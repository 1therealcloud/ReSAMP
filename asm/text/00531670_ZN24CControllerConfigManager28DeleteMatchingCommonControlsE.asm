.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType:near
public _ZN24CControllerConfigManager28DeleteMatchingCommonControlsE18e_ControllerActioni15eControllerType
public loc_531689
public loc_531695
public loc_53169b
public loc_5316b0
public loc_5316c3
public loc_5316d6
public loc_5316e9
public loc_5316fc
public loc_53170f
public loc_531710
public loc_531718
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager28DeleteMatchingCommonControlsE18e_ControllerActioni15eControllerType:
push esi
mov esi, dword ptr [esp + 010h]
cmp esi, 3
push edi
mov edi, ecx
db 0Fh,087h,08Fh,00h,00h,00h ; ja 0x531710
push ebx
db 0FFh,024h,0B5h ; jmp dword ptr [esi*4 + 0x531718]
dd offset loc_531718
loc_531689:
mov ebx, dword ptr [esp + 014h]
cmp ebx, 0420h
jmp short loc_53169b
loc_531695:
mov ebx, dword ptr [esp + 014h]
test ebx, ebx
loc_53169b:
je short loc_53170f
cmp ebx, dword ptr [edi + esi*8 + 0CD0h]
jne short loc_5316b0
push esi
push 0Bh
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_5316b0:
cmp ebx, dword ptr [edi + esi*8 + 01130h]
jne short loc_5316c3
push esi
push 02Eh
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_5316c3:
cmp ebx, dword ptr [edi + esi*8 + 01250h]
jne short loc_5316d6
push esi
push 037h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_5316d6:
cmp ebx, dword ptr [edi + esi*8 + 01230h]
jne short loc_5316e9
push esi
push 036h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_5316e9:
cmp ebx, dword ptr [edi + esi*8 + 01270h]
jne short loc_5316fc
push esi
push 038h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_5316fc:
cmp ebx, dword ptr [edi + esi*8 + 01290h]
jne short loc_53170f
push esi
push 039h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_53170f:
pop ebx
loc_531710:
pop edi
pop esi
ret 0Ch
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_531718:
dd offset loc_531689
dd offset loc_531689
dd offset loc_531695
dd offset loc_531695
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
