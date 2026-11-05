.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern ControlsManager:byte
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN12CMenuManager12SaveSettingsEv:near
extern _ZN24CControllerConfigManager23GetIsActionAButtonComboE18e_ControllerAction:near
extern _ZN24CControllerConfigManager30DeleteMatchingActionInitiatorsE18e_ControllerActioni15eControllerType:near
extern _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType:near
extern _ZN24CControllerConfigManager36GetControllerKeyAssociatedWithActionE18e_ControllerAction15eControllerType:near
extern _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType:near
public _ZN12CMenuManager21CheckCodesForControlsEi
public loc_57db74
public loc_57db78
public loc_57dbb0
public loc_57dbd3
public loc_57dc21
public loc_57dcb5
public loc_57dcd2
public loc_57dcf1
public loc_57dd2e
public loc_57dd50
public loc_57dd70
public loc_57dd7b
public loc_57dda9
public loc_57ddad
public loc_57ddd3
.text segment byte public use32 'CODE'
_ZN12CMenuManager21CheckCodesForControlsEi:
push ecx
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
test ebp, ebp
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esi + 01B0Ch]
mov byte ptr [esp + 012h], 0
mov byte ptr [esp + 013h], 0
mov byte ptr [esi + 01AE8h], 0
jne near ptr loc_57dcd2
mov eax, dword ptr [esi + 0F0h]
mov eax, dword ptr [eax]
cmp eax, 03E8h
jne near ptr loc_57dc21
push 03F800000h
push ebp
push 4
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
mov byte ptr [esp + 012h], 1
loc_57db74:
mov ebx, dword ptr [esp + 018h]
loc_57db78:
mov al, byte ptr [esi + 01AE8h]
test al, al
mov al, byte ptr [esp + 012h]
jne near ptr loc_57dda9
test al, al
jne near ptr loc_57ddad
mov al, byte ptr [esp + 013h]
test al, al
jne near ptr loc_57ddd3
mov al, byte ptr [esi + 01B0Bh]
test al, al
je short loc_57dbd3
xor ebp, ebp
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_57dbb0:
mov edx, dword ptr [esi + 01B0Ch]
push ebp
push edx
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
inc ebp
cmp ebp, 4
jl short loc_57dbb0
mov ebp, dword ptr [esp + 018h]
mov byte ptr [esi + 01B0Bh], 0
loc_57dbd3:
push ebx
push edi
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
test ebp, ebp
jne near ptr loc_57dd2e
mov eax, dword ptr [esi + 0F0h]
mov ecx, dword ptr [eax]
push ebp
push ecx
push edi
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager30DeleteMatchingActionInitiatorsE18e_ControllerActioni15eControllerType
mov edx, dword ptr [esi + 0F0h]
mov eax, dword ptr [edx]
push 1
push eax
push edi
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager30DeleteMatchingActionInitiatorsE18e_ControllerActioni15eControllerType
mov eax, dword ptr [esi + 0F0h]
mov ecx, dword ptr [eax]
push ebx
push ecx
jmp near ptr loc_57dd70
loc_57dc21:
test eax, eax
je near ptr loc_57dcb5
cmp eax, 03E9h
je near ptr loc_57dcb5
cmp eax, 03EAh
je short loc_57dcb5
cmp eax, 03EBh
je short loc_57dcb5
cmp eax, 03F1h
je short loc_57dcb5
cmp eax, 041Dh
je short loc_57dcb5
cmp eax, 0408h
je short loc_57dcb5
cmp eax, 041Eh
je short loc_57dcb5
cmp eax, 041Ch
je short loc_57dcb5
push 03F800000h
push 0
push 1
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
xor ebx, ebx
push ebx
push edi
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager36GetControllerKeyAssociatedWithActionE18e_ControllerAction15eControllerType
cmp eax, 0420h
je near ptr loc_57db78
push ebx
push edi
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager36GetControllerKeyAssociatedWithActionE18e_ControllerAction15eControllerType
mov ecx, dword ptr [esi + 0F0h]
cmp eax, dword ptr [ecx]
je near ptr loc_57db78
mov ebx, 1
jmp near ptr loc_57db78
loc_57dcb5:
push 03F800000h
push 0
push 4
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
mov byte ptr [esp + 013h], 1
jmp near ptr loc_57db74
loc_57dcd2:
cmp ebp, 2
jne short loc_57dcf1
push 03F800000h
push 0
push 1
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
mov ebx, ebp
jmp near ptr loc_57db78
loc_57dcf1:
cmp ebp, 3
jne near ptr loc_57db74
push 03F800000h
push 0
push 1
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
push edi
mov ecx, offset ControlsManager
mov ebx, ebp
call near ptr _ZN24CControllerConfigManager23GetIsActionAButtonComboE18e_ControllerAction
test al, al
je near ptr loc_57db78
mov byte ptr [esi + 01AE8h], 1
jmp near ptr loc_57db78
loc_57dd2e:
cmp ebp, 2
jne short loc_57dd50
mov ecx, dword ptr [esi + 01AE0h]
push ebp
push ecx
push edi
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager30DeleteMatchingActionInitiatorsE18e_ControllerActioni15eControllerType
mov edx, dword ptr [esi + 01AE0h]
push ebx
push edx
jmp short loc_57dd70
loc_57dd50:
cmp ebp, 3
jne short loc_57dd7b
mov edx, dword ptr [esi + 01AE4h]
push ebp
push edx
push edi
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager30DeleteMatchingActionInitiatorsE18e_ControllerActioni15eControllerType
mov eax, dword ptr [esi + 01AE4h]
push ebx
push eax
loc_57dd70:
mov ecx, offset ControlsManager
push edi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_57dd7b:
mov ecx, esi
mov dword ptr [esi + 0F0h], 0
mov byte ptr [esi + 01B09h], 0
mov dword ptr [esi + 038h], 0FFFFFFFFh
mov byte ptr [esi + 01B08h], 0
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 4
loc_57dda9:
test al, al
je short loc_57ddd3
loc_57ddad:
mov byte ptr [esi + 01B0Bh], 0
mov dword ptr [esi + 0F0h], 0
mov byte ptr [esi + 01B09h], 0
mov dword ptr [esi + 038h], 0FFFFFFFFh
mov byte ptr [esi + 01B08h], 0
loc_57ddd3:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
