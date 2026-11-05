.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType:near
extern unk_ba6818:byte
public _ZN24CControllerConfigManager31DeleteMatching3rdPersonControlsE18e_ControllerActioni15eControllerType
public loc_531749
public loc_531755
public loc_53175b
public loc_531774
public loc_531787
public loc_53179a
public loc_5317ad
public loc_5317c0
public loc_5317d3
public loc_5317e6
public loc_5317f9
public loc_53180c
public loc_53181f
public loc_531832
public loc_531845
public loc_53185e
public loc_531862
public loc_53186c
public loc_53187f
public loc_53189b
public loc_53189c
public loc_5318a4
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager31DeleteMatching3rdPersonControlsE18e_ControllerActioni15eControllerType:
push esi
mov esi, dword ptr [esp + 010h]
cmp esi, 3
push edi
mov edi, ecx
db 0Fh,087h,05Bh,01h,00h,00h ; ja 0x53189c
push ebx
db 0FFh,024h,0B5h ; jmp dword ptr [esi*4 + 0x5318a4]
dd offset loc_5318a4
loc_531749:
mov ebx, dword ptr [esp + 014h]
cmp ebx, 0420h
jmp short loc_53175b
loc_531755:
mov ebx, dword ptr [esp + 014h]
test ebx, ebx
loc_53175b:
je near ptr loc_53189b
cmp ebx, dword ptr [edi + esi*8 + 0C30h]
jne short loc_531774
push esi
push 6
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531774:
cmp ebx, dword ptr [edi + esi*8 + 0C50h]
jne short loc_531787
push esi
push 7
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531787:
cmp ebx, dword ptr [edi + esi*8 + 01190h]
jne short loc_53179a
push esi
push 031h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_53179a:
cmp ebx, dword ptr [edi + esi*8 + 011B0h]
jne short loc_5317ad
push esi
push 032h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_5317ad:
cmp ebx, dword ptr [edi + esi*8 + 01170h]
jne short loc_5317c0
push esi
push 030h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_5317c0:
cmp ebx, dword ptr [edi + esi*8 + 01150h]
jne short loc_5317d3
push esi
push 02Fh
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_5317d3:
cmp ebx, dword ptr [edi + esi*8 + 0BD0h]
jne short loc_5317e6
push esi
push 3
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_5317e6:
cmp ebx, dword ptr [edi + esi*8 + 0BB0h]
jne short loc_5317f9
push esi
push 2
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_5317f9:
cmp ebx, dword ptr [edi + esi*8 + 0CF0h]
jne short loc_53180c
push esi
push 0Ch
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_53180c:
cmp ebx, dword ptr [edi + esi*8 + 0D10h]
jne short loc_53181f
push esi
push 0Dh
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_53181f:
cmp ebx, dword ptr [edi + esi*8 + 0D30h]
jne short loc_531832
push esi
push 0Eh
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531832:
cmp ebx, dword ptr [edi + esi*8 + 0D50h]
jne short loc_531845
push esi
push 0Fh
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531845:
cmp ebx, dword ptr [edi + esi*8 + 0D70h]
jne short loc_53186c
cmp dword ptr [esp + 010h], 1
mov al, byte ptr ds:[unk_ba6818]
je short loc_53185e
cmp al, 1
je short loc_531862
loc_53185e:
test al, al
jne short loc_53186c
loc_531862:
push esi
push 010h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_53186c:
cmp ebx, dword ptr [edi + esi*8 + 0D90h]
jne short loc_53187f
push esi
push 011h
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_53187f:
cmp byte ptr ds:[unk_ba6818], 1
jne short loc_53189b
cmp ebx, dword ptr [edi + esi*8 + 010F0h]
jne short loc_53189b
push esi
push 02Ch
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_53189b:
pop ebx
loc_53189c:
pop edi
pop esi
ret 0Ch
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5318a4:
dd offset loc_531749
dd offset loc_531749
dd offset loc_531755
dd offset loc_531755
nop
nop
nop
nop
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
