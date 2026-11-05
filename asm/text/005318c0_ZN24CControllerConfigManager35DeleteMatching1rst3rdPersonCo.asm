.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType:near
extern unk_ba6818:byte
public _ZN24CControllerConfigManager35DeleteMatching1rst3rdPersonControlsE18e_ControllerActioni15eControllerType
public loc_5318d9
public loc_5318e5
public loc_5318eb
public loc_53190a
public loc_53190e
public loc_531918
public loc_53192b
public loc_53193e
public loc_531951
public loc_531964
public loc_531980
public loc_531993
public loc_5319a6
public loc_5319b9
public loc_5319ba
public loc_5319c0
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager35DeleteMatching1rst3rdPersonControlsE18e_ControllerActioni15eControllerType:
push esi
mov esi, dword ptr [esp + 010h]
cmp esi, 3
push edi
mov edi, ecx
db 0Fh,087h,0E9h,00h,00h,00h ; ja 0x5319ba
push ebx
db 0FFh,024h,0B5h ; jmp dword ptr [esi*4 + 0x5319c0]
dd offset loc_5319c0
loc_5318d9:
mov ebx, dword ptr [esp + 014h]
cmp ebx, 0420h
jmp short loc_5318eb
loc_5318e5:
mov ebx, dword ptr [esp + 014h]
test ebx, ebx
loc_5318eb:
je near ptr loc_5319b9
cmp ebx, dword ptr [edi + esi*8 + 0B90h]
jne short loc_531918
cmp dword ptr [esp + 010h], 010h
mov al, byte ptr ds:[unk_ba6818]
je short loc_53190a
cmp al, 1
je short loc_53190e
loc_53190a:
test al, al
jne short loc_531918
loc_53190e:
push esi
push 1
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531918:
cmp ebx, dword ptr [edi + esi*8 + 0B70h]
jne short loc_53192b
push esi
push 0
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_53192b:
cmp ebx, dword ptr [edi + esi*8 + 01110h]
jne short loc_53193e
push esi
push 02Dh
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_53193e:
cmp ebx, dword ptr [edi + esi*8 + 0BF0h]
jne short loc_531951
push esi
push 4
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531951:
cmp ebx, dword ptr [edi + esi*8 + 0C10h]
jne short loc_531964
push esi
push 5
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531964:
cmp byte ptr ds:[unk_ba6818], 1
jne short loc_5319b9
cmp ebx, dword ptr [edi + esi*8 + 0F70h]
jne short loc_531980
push esi
push 020h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531980:
cmp ebx, dword ptr [edi + esi*8 + 0F90h]
jne short loc_531993
push esi
push 021h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531993:
cmp ebx, dword ptr [edi + esi*8 + 011F0h]
jne short loc_5319a6
push esi
push 034h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_5319a6:
cmp ebx, dword ptr [edi + esi*8 + 011D0h]
jne short loc_5319b9
push esi
push 033h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_5319b9:
pop ebx
loc_5319ba:
pop edi
pop esi
ret 0Ch
nop
loc_5319c0:
dd offset loc_5318d9
dd offset loc_5318d9
dd offset loc_5318e5
dd offset loc_5318e5
.text ends
end
