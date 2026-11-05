.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType:near
public _ZN24CControllerConfigManager29DeleteMatchingVehicleControlsE18e_ControllerActioni15eControllerType
public loc_5319e9
public loc_5319f5
public loc_5319fb
public loc_531a14
public loc_531a27
public loc_531a3a
public loc_531a4d
public loc_531a60
public loc_531a73
public loc_531a86
public loc_531a99
public loc_531aac
public loc_531abf
public loc_531ad2
public loc_531ae5
public loc_531af8
public loc_531b0b
public loc_531b1e
public loc_531b31
public loc_531b44
public loc_531b57
public loc_531b6a
public loc_531b7d
public loc_531b90
public loc_531ba3
public loc_531ba4
public loc_531bac
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager29DeleteMatchingVehicleControlsE18e_ControllerActioni15eControllerType:
push esi
mov esi, dword ptr [esp + 010h]
cmp esi, 3
push edi
mov edi, ecx
db 0Fh,087h,0C3h,01h,00h,00h ; ja 0x531ba4
push ebx
db 0FFh,024h,0B5h ; jmp dword ptr [esi*4 + 0x531bac]
dd offset loc_531bac
loc_5319e9:
mov ebx, dword ptr [esp + 014h]
cmp ebx, 0420h
jmp short loc_5319fb
loc_5319f5:
mov ebx, dword ptr [esp + 014h]
test ebx, ebx
loc_5319fb:
je near ptr loc_531ba3
cmp ebx, dword ptr [edi + esi*8 + 0DD0h]
jne short loc_531a14
push esi
push 013h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531a14:
cmp ebx, dword ptr [edi + esi*8 + 0DB0h]
jne short loc_531a27
push esi
push 012h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531a27:
cmp ebx, dword ptr [edi + esi*8 + 0DF0h]
jne short loc_531a3a
push esi
push 014h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531a3a:
cmp ebx, dword ptr [edi + esi*8 + 0E10h]
jne short loc_531a4d
push esi
push 015h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531a4d:
cmp ebx, dword ptr [edi + esi*8 + 0E30h]
jne short loc_531a60
push esi
push 016h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531a60:
cmp ebx, dword ptr [edi + esi*8 + 0E50h]
jne short loc_531a73
push esi
push 017h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531a73:
cmp ebx, dword ptr [edi + esi*8 + 0E70h]
jne short loc_531a86
push esi
push 018h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531a86:
cmp ebx, dword ptr [edi + esi*8 + 0E90h]
jne short loc_531a99
push esi
push 019h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531a99:
cmp ebx, dword ptr [edi + esi*8 + 0EB0h]
jne short loc_531aac
push esi
push 01Ah
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531aac:
cmp ebx, dword ptr [edi + esi*8 + 0ED0h]
jne short loc_531abf
push esi
push 01Bh
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531abf:
cmp ebx, dword ptr [edi + esi*8 + 0EF0h]
jne short loc_531ad2
push esi
push 01Ch
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531ad2:
cmp ebx, dword ptr [edi + esi*8 + 0F10h]
jne short loc_531ae5
push esi
push 01Dh
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531ae5:
cmp ebx, dword ptr [edi + esi*8 + 0F30h]
jne short loc_531af8
push esi
push 01Eh
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531af8:
cmp ebx, dword ptr [edi + esi*8 + 0F50h]
jne short loc_531b0b
push esi
push 01Fh
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531b0b:
cmp ebx, dword ptr [edi + esi*8 + 0FB0h]
jne short loc_531b1e
push esi
push 022h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531b1e:
cmp ebx, dword ptr [edi + esi*8 + 0FD0h]
jne short loc_531b31
push esi
push 023h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531b31:
cmp ebx, dword ptr [edi + esi*8 + 0FF0h]
jne short loc_531b44
push esi
push 024h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531b44:
cmp ebx, dword ptr [edi + esi*8 + 01010h]
jne short loc_531b57
push esi
push 025h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531b57:
cmp ebx, dword ptr [edi + esi*8 + 01030h]
jne short loc_531b6a
push esi
push 026h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531b6a:
cmp ebx, dword ptr [edi + esi*8 + 01050h]
jne short loc_531b7d
push esi
push 027h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531b7d:
cmp ebx, dword ptr [edi + esi*8 + 01070h]
jne short loc_531b90
push esi
push 028h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531b90:
cmp ebx, dword ptr [edi + esi*8 + 01090h]
jne short loc_531ba3
push esi
push 029h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531ba3:
pop ebx
loc_531ba4:
pop edi
pop esi
ret 0Ch
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_531bac:
dd offset loc_5319e9
dd offset loc_5319e9
dd offset loc_5319f5
dd offset loc_5319f5
nop
nop
nop
nop
.text ends
end
