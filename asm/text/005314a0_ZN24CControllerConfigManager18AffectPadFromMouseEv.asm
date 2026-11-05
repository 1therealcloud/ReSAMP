.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN24CControllerConfigManager18GetIsMouseButtonUpE10RsKeyCodes:near
extern _ZN24CControllerConfigManager20GetIsMouseButtonDownE10RsKeyCodes:near
extern _ZN24CControllerConfigManager42AffectControllerStateOn_ButtonDown_DrivingEi15eControllerTypeR16CControllerState:near
extern _ZN24CControllerConfigManager44AffectControllerStateOn_ButtonDown_AllStatesEi15eControllerTypeR16CControllerState:near
extern _ZN24CControllerConfigManager50AffectControllerStateOn_ButtonDown_FirstPersonOnlyEi15eControllerTypeR16CControllerState:near
extern _ZN24CControllerConfigManager50AffectControllerStateOn_ButtonDown_ThirdPersonOnlyEi15eControllerTypeR16CControllerState:near
extern _ZN24CControllerConfigManager58AffectControllerStateOn_ButtonDown_FirstAndThirdPersonOnlyEi15eControllerTypeR16CControllerState:near
extern _ZN4CPad20m_bMapPadOneToPadTwoE:byte
extern _ZN4CPad6GetPadEi:near
extern unk_b6f081:byte
extern unk_b6f1a8:byte
extern unk_ba67a4:byte
public _ZN24CControllerConfigManager18AffectPadFromMouseEv
public loc_5314c5
public loc_5314d7
public loc_53154f
public loc_531587
public loc_53158c
public loc_5315b7
public loc_5315d1
public loc_5315d6
public loc_5315e4
public loc_5315ef
public loc_531603
public loc_53163d
public loc_531649
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager18AffectPadFromMouseEv:
sub esp, 0Ch
mov al, byte ptr ds:[_ZN4CPad20m_bMapPadOneToPadTwoE]
test al, al
push ebx
push ebp
push esi
push edi
mov ebp, ecx
mov byte ptr [esp + 012h], 0
jne short loc_5314c5
mov al, byte ptr ds:[unk_ba67a4]
test al, al
jne short loc_5314c5
mov byte ptr [esp + 012h], 1
loc_5314c5:
lea eax, [ebp + 0B80h]
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 018h], 03Bh
loc_5314d7:
mov ecx, dword ptr [esp + 014h]
mov edi, dword ptr [ecx]
push edi
mov ecx, ebp
call near ptr _ZN24CControllerConfigManager20GetIsMouseButtonDownE10RsKeyCodes
test al, al
je near ptr loc_5315ef
mov al, byte ptr [esp + 012h]
test al, al
je near ptr loc_5315ef
test edi, edi
je near ptr loc_5315ef
push 0
call near ptr _ZN4CPad6GetPadEi
push 0
push -1
mov ebx, eax
mov byte ptr [esp + 01Dh], 0
mov byte ptr [esp + 01Fh], 0
call near ptr _Z17FindPlayerVehicleib
add esp, 0Ch
test eax, eax
je short loc_53154f
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_53154f
cmp dword ptr [eax + 0530h], 032h
jne short loc_53154f
cmp word ptr [ebx + 010Eh], 0
mov byte ptr [esp + 011h], 1
je short loc_53154f
mov byte ptr [esp + 011h], 0
loc_53154f:
movzx edx, byte ptr ds:[unk_b6f081]
imul edx, edx, 0238h
mov ax, word ptr [edx + unk_b6f1a8]
db 066h,03Dh,010h,00h ; cmp ax, 0x10
je short loc_531587
db 066h,03Dh,07h,00h ; cmp ax, 7
je short loc_531587
db 066h,03Dh,08h,00h ; cmp ax, 8
je short loc_531587
db 066h,03Dh,033h,00h ; cmp ax, 0x33
je short loc_531587
db 066h,03Dh,022h,00h ; cmp ax, 0x22
je short loc_531587
db 066h,03Dh,02Eh,00h ; cmp ax, 0x2e
jne short loc_53158c
loc_531587:
mov byte ptr [esp + 013h], 1
loc_53158c:
push 0
call near ptr _ZN4CPad6GetPadEi
mov esi, eax
add esp, 4
add esi, 0D8h
test ebx, ebx
je short loc_5315ef
mov al, byte ptr [esp + 011h]
test al, al
push esi
push 2
mov ecx, ebp
push edi
je short loc_5315b7
call near ptr _ZN24CControllerConfigManager42AffectControllerStateOn_ButtonDown_DrivingEi15eControllerTypeR16CControllerState
jmp short loc_5315d6
loc_5315b7:
call near ptr _ZN24CControllerConfigManager58AffectControllerStateOn_ButtonDown_FirstAndThirdPersonOnlyEi15eControllerTypeR16CControllerState
mov al, byte ptr [esp + 013h]
test al, al
push esi
push 2
mov ecx, ebp
push edi
je short loc_5315d1
call near ptr _ZN24CControllerConfigManager50AffectControllerStateOn_ButtonDown_FirstPersonOnlyEi15eControllerTypeR16CControllerState
jmp short loc_5315e4
loc_5315d1:
call near ptr _ZN24CControllerConfigManager50AffectControllerStateOn_ButtonDown_ThirdPersonOnlyEi15eControllerTypeR16CControllerState
loc_5315d6:
cmp dword ptr [ebp + 0CC0h], edi
jne short loc_5315e4
mov word ptr [esi + 01Eh], 0FFh
loc_5315e4:
push esi
push 2
push edi
mov ecx, ebp
call near ptr _ZN24CControllerConfigManager44AffectControllerStateOn_ButtonDown_AllStatesEi15eControllerTypeR16CControllerState
loc_5315ef:
push edi
mov ecx, ebp
call near ptr _ZN24CControllerConfigManager18GetIsMouseButtonUpE10RsKeyCodes
test al, al
je short loc_531649
test edi, edi
mov bl, 1
jne short loc_531603
xor bl, bl
loc_531603:
push 0
call near ptr _ZN4CPad6GetPadEi
mov esi, eax
add esp, 4
add esi, 0D8h
test bl, bl
je short loc_531649
xor ebx, ebx
push ebx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
test eax, eax
je short loc_531649
mov al, byte ptr ds:[unk_ba67a4]
test al, al
jne short loc_531649
cmp dword ptr [ebp + 01140h], edi
jne short loc_53163d
mov word ptr [esi + 028h], bx
loc_53163d:
cmp dword ptr [ebp + 01020h], edi
jne short loc_531649
mov word ptr [esi + 02Ch], bx
loc_531649:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
add ecx, 020h
dec eax
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], eax
jne near ptr loc_5314d7
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
