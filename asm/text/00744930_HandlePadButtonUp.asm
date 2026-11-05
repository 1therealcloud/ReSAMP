.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ControlsManager:byte
extern _ZN24CControllerConfigManager20UpdateJoyButtonStateEi:near
extern _ZN24CControllerConfigManager31UpdateJoyInConfigMenus_ButtonUpEii:near
extern _ZN24CControllerConfigManager32AffectControllerStateOn_ButtonUpEi15eControllerType:near
extern _ZN4CPad20m_bMapPadOneToPadTwoE:byte
extern _ZN4CPad6GetPadEi:near
extern unk_b6f081:byte
extern unk_b6f1a8:byte
extern unk_b70cf3:byte
extern unk_ba67a4:byte
public _HandlePadButtonUp
public loc_744955
public loc_744975
public loc_74497a
public loc_744990
public loc_74499e
public loc_7449c3
public loc_7449c7
public loc_7449d3
.text segment byte public use32 'CODE'
_HandlePadButtonUp:
push ecx
mov ecx, dword ptr [eax]
push ebx
push esi
push edi
xor bl, bl
push ecx
mov byte ptr [esp + 013h], bl
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[_ZN4CPad20m_bMapPadOneToPadTwoE]
add esp, 4
test al, al
je short loc_7449c3
mov edi, 1
mov bl, 1
loc_744955:
movzx edx, byte ptr ds:[unk_b6f081]
imul edx, edx, 0238h
mov ax, word ptr [edx + unk_b6f1a8]
db 066h,03Dh,011h,00h ; cmp ax, 0x11
je short loc_744975
db 066h,03Dh,0Fh,00h ; cmp ax, 0xf
jne short loc_74497a
loc_744975:
mov byte ptr [esp + 0Fh], 1
loc_74497a:
push edi
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager20UpdateJoyButtonStateEi
mov esi, 2
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_744990:
mov cl, byte ptr [esi + unk_b70cf3]
xor eax, eax
test cl, cl
jne short loc_74499e
mov eax, esi
loc_74499e:
mov cl, byte ptr ds:[unk_ba67a4]
test cl, cl
jne short loc_7449c7
test bl, bl
jne short loc_7449c7
mov cl, byte ptr [esp + 0Fh]
test cl, cl
jne short loc_7449c7
push 3
push eax
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager32AffectControllerStateOn_ButtonUpEi15eControllerType
jmp short loc_7449d3
loc_7449c3:
xor edi, edi
jmp short loc_744955
loc_7449c7:
push edi
push eax
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager31UpdateJoyInConfigMenus_ButtonUpEii
loc_7449d3:
inc esi
cmp esi, 011h
jl short loc_744990
pop edi
pop esi
mov eax, 1
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
