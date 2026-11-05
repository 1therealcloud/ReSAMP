.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ControlsManager:byte
extern _ZN24CControllerConfigManager20UpdateJoyButtonStateEi:near
extern _ZN24CControllerConfigManager33UpdateJoyInConfigMenus_ButtonDownEii:near
extern _ZN24CControllerConfigManager34AffectControllerStateOn_ButtonDownEi15eControllerType:near
extern _ZN4CPad20m_bMapPadOneToPadTwoE:byte
extern _ZN4CPad6GetPadEi:near
extern unk_b70cf3:byte
extern unk_ba67a4:byte
public _HandlePadButtonDown
public loc_7448d0
public loc_7448e0
public loc_7448ef
public loc_74490c
public loc_744910
public loc_74491c
.text segment byte public use32 'CODE'
_HandlePadButtonDown:
mov ecx, dword ptr [eax]
push ebx
push esi
push edi
push ecx
xor bl, bl
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[_ZN4CPad20m_bMapPadOneToPadTwoE]
add esp, 4
test al, al
je short loc_74490c
mov edi, 1
mov bl, 1
loc_7448d0:
push edi
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager20UpdateJoyButtonStateEi
mov esi, 1
loc_7448e0:
mov cl, byte ptr [esi + unk_b70cf3]
xor eax, eax
cmp cl, 1
jne short loc_7448ef
mov eax, esi
loc_7448ef:
mov cl, byte ptr ds:[unk_ba67a4]
test cl, cl
jne short loc_744910
test bl, bl
jne short loc_744910
push 3
push eax
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager34AffectControllerStateOn_ButtonDownEi15eControllerType
jmp short loc_74491c
loc_74490c:
xor edi, edi
jmp short loc_7448d0
loc_744910:
push edi
push eax
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager33UpdateJoyInConfigMenus_ButtonDownEii
loc_74491c:
inc esi
cmp esi, 011h
jl short loc_7448e0
pop edi
pop esi
mov eax, 1
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
