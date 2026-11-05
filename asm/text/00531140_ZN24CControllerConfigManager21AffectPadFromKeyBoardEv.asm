.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN24CControllerConfigManager20GetIsKeyboardKeyDownE10RsKeyCodes:near
extern _ZN24CControllerConfigManager42AffectControllerStateOn_ButtonDown_DrivingEi15eControllerTypeR16CControllerState:near
extern _ZN24CControllerConfigManager44AffectControllerStateOn_ButtonDown_AllStatesEi15eControllerTypeR16CControllerState:near
extern _ZN24CControllerConfigManager50AffectControllerStateOn_ButtonDown_FirstPersonOnlyEi15eControllerTypeR16CControllerState:near
extern _ZN24CControllerConfigManager50AffectControllerStateOn_ButtonDown_ThirdPersonOnlyEi15eControllerTypeR16CControllerState:near
extern _ZN24CControllerConfigManager58AffectControllerStateOn_ButtonDown_FirstAndThirdPersonOnlyEi15eControllerTypeR16CControllerState:near
extern _ZN4CPad20m_bMapPadOneToPadTwoE:byte
extern _ZN4CPad6GetPadEi:near
extern _gtaTranslateShiftKey:near
extern unk_b6f081:byte
extern unk_b6f1a8:byte
extern unk_ba67a4:byte
public _ZN24CControllerConfigManager21AffectPadFromKeyBoardEv
public loc_531174
public loc_531186
public loc_5311fd
public loc_531235
public loc_53123a
public loc_531262
public loc_53127c
public loc_531281
public loc_53128f
public loc_53129e
public loc_53131a
public loc_531352
public loc_531357
public loc_53137f
public loc_531399
public loc_53139e
public loc_5313ac
public loc_5313b7
public loc_5313d3
public loc_531417
public loc_53141f
public loc_531437
public loc_53146f
public loc_531475
public loc_53147d
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager21AffectPadFromKeyBoardEv:
sub esp, 014h
push ebx
push ebp
push esi
push edi
lea eax, [esp + 020h]
push 0
push eax
mov ebp, ecx
mov byte ptr [esp + 019h], 0
call near ptr _gtaTranslateShiftKey
mov al, byte ptr ds:[_ZN4CPad20m_bMapPadOneToPadTwoE]
add esp, 8
test al, al
jne short loc_531174
mov al, byte ptr ds:[unk_ba67a4]
test al, al
jne short loc_531174
mov byte ptr [esp + 011h], 1
loc_531174:
lea ecx, [ebp + 0B78h]
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 01Ch], 03Bh
loc_531186:
mov edx, dword ptr [esp + 018h]
mov esi, dword ptr [edx - 8]
push esi
mov ecx, ebp
mov dword ptr [esp + 018h], esi
call near ptr _ZN24CControllerConfigManager20GetIsKeyboardKeyDownE10RsKeyCodes
test al, al
je near ptr loc_53129e
mov al, byte ptr [esp + 011h]
test al, al
je near ptr loc_53129e
cmp esi, 0420h
je near ptr loc_53129e
push 0
call near ptr _ZN4CPad6GetPadEi
push 0
xor bl, bl
push -1
mov edi, eax
mov byte ptr [esp + 01Eh], bl
call near ptr _Z17FindPlayerVehicleib
add esp, 0Ch
test eax, eax
je short loc_5311fd
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_5311fd
cmp dword ptr [eax + 0530h], 032h
jne short loc_5311fd
cmp word ptr [edi + 010Eh], 0
mov bl, 1
je short loc_5311fd
xor bl, bl
loc_5311fd:
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
mov ax, word ptr [eax + unk_b6f1a8]
db 066h,03Dh,010h,00h ; cmp ax, 0x10
je short loc_531235
db 066h,03Dh,07h,00h ; cmp ax, 7
je short loc_531235
db 066h,03Dh,08h,00h ; cmp ax, 8
je short loc_531235
db 066h,03Dh,033h,00h ; cmp ax, 0x33
je short loc_531235
db 066h,03Dh,022h,00h ; cmp ax, 0x22
je short loc_531235
db 066h,03Dh,02Eh,00h ; cmp ax, 0x2e
jne short loc_53123a
loc_531235:
mov byte ptr [esp + 012h], 1
loc_53123a:
push 0
call near ptr _ZN4CPad6GetPadEi
mov esi, eax
add esp, 4
add esi, 078h
test edi, edi
je short loc_53129e
test bl, bl
mov edi, dword ptr [esp + 014h]
push esi
push 0
mov ecx, ebp
push edi
je short loc_531262
call near ptr _ZN24CControllerConfigManager42AffectControllerStateOn_ButtonDown_DrivingEi15eControllerTypeR16CControllerState
jmp short loc_531281
loc_531262:
call near ptr _ZN24CControllerConfigManager58AffectControllerStateOn_ButtonDown_FirstAndThirdPersonOnlyEi15eControllerTypeR16CControllerState
mov al, byte ptr [esp + 012h]
test al, al
push esi
push 0
mov ecx, ebp
push edi
je short loc_53127c
call near ptr _ZN24CControllerConfigManager50AffectControllerStateOn_ButtonDown_FirstPersonOnlyEi15eControllerTypeR16CControllerState
jmp short loc_53128f
loc_53127c:
call near ptr _ZN24CControllerConfigManager50AffectControllerStateOn_ButtonDown_ThirdPersonOnlyEi15eControllerTypeR16CControllerState
loc_531281:
cmp dword ptr [ebp + 0CB0h], edi
jne short loc_53128f
mov word ptr [esi + 01Eh], 0FFh
loc_53128f:
mov ecx, dword ptr [esp + 014h]
push esi
push 0
push ecx
mov ecx, ebp
call near ptr _ZN24CControllerConfigManager44AffectControllerStateOn_ButtonDown_AllStatesEi15eControllerTypeR16CControllerState
loc_53129e:
mov edx, dword ptr [esp + 018h]
mov edi, dword ptr [edx]
push edi
mov ecx, ebp
call near ptr _ZN24CControllerConfigManager20GetIsKeyboardKeyDownE10RsKeyCodes
test al, al
je near ptr loc_5313b7
mov al, byte ptr [esp + 011h]
test al, al
je near ptr loc_5313b7
cmp edi, 0420h
je near ptr loc_5313b7
push 0
call near ptr _ZN4CPad6GetPadEi
push 0
push -1
mov ebx, eax
mov byte ptr [esp + 01Eh], 0
mov byte ptr [esp + 01Fh], 0
call near ptr _Z17FindPlayerVehicleib
add esp, 0Ch
test eax, eax
je short loc_53131a
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_53131a
cmp dword ptr [eax + 0530h], 032h
jne short loc_53131a
cmp word ptr [ebx + 010Eh], 0
mov byte ptr [esp + 012h], 1
je short loc_53131a
mov byte ptr [esp + 012h], 0
loc_53131a:
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
mov ax, word ptr [eax + unk_b6f1a8]
db 066h,03Dh,010h,00h ; cmp ax, 0x10
je short loc_531352
db 066h,03Dh,07h,00h ; cmp ax, 7
je short loc_531352
db 066h,03Dh,08h,00h ; cmp ax, 8
je short loc_531352
db 066h,03Dh,033h,00h ; cmp ax, 0x33
je short loc_531352
db 066h,03Dh,022h,00h ; cmp ax, 0x22
je short loc_531352
db 066h,03Dh,02Eh,00h ; cmp ax, 0x2e
jne short loc_531357
loc_531352:
mov byte ptr [esp + 013h], 1
loc_531357:
push 0
call near ptr _ZN4CPad6GetPadEi
mov esi, eax
add esp, 4
add esi, 078h
test ebx, ebx
je short loc_5313b7
mov al, byte ptr [esp + 012h]
test al, al
push esi
push 1
mov ecx, ebp
push edi
je short loc_53137f
call near ptr _ZN24CControllerConfigManager42AffectControllerStateOn_ButtonDown_DrivingEi15eControllerTypeR16CControllerState
jmp short loc_53139e
loc_53137f:
call near ptr _ZN24CControllerConfigManager58AffectControllerStateOn_ButtonDown_FirstAndThirdPersonOnlyEi15eControllerTypeR16CControllerState
mov al, byte ptr [esp + 013h]
test al, al
push esi
push 1
mov ecx, ebp
push edi
je short loc_531399
call near ptr _ZN24CControllerConfigManager50AffectControllerStateOn_ButtonDown_FirstPersonOnlyEi15eControllerTypeR16CControllerState
jmp short loc_5313ac
loc_531399:
call near ptr _ZN24CControllerConfigManager50AffectControllerStateOn_ButtonDown_ThirdPersonOnlyEi15eControllerTypeR16CControllerState
loc_53139e:
cmp dword ptr [ebp + 0CB8h], edi
jne short loc_5313ac
mov word ptr [esi + 01Eh], 0FFh
loc_5313ac:
push esi
push 1
push edi
mov ecx, ebp
call near ptr _ZN24CControllerConfigManager44AffectControllerStateOn_ButtonDown_AllStatesEi15eControllerTypeR16CControllerState
loc_5313b7:
mov esi, dword ptr [esp + 014h]
push esi
mov ecx, ebp
call near ptr _ZN24CControllerConfigManager20GetIsKeyboardKeyDownE10RsKeyCodes
test al, al
jne short loc_53141f
cmp esi, 0420h
mov bl, 1
jne short loc_5313d3
xor bl, bl
loc_5313d3:
push 0
call near ptr _ZN4CPad6GetPadEi
mov esi, eax
add esp, 4
add esi, 078h
test bl, bl
je near ptr loc_53147d
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
test eax, eax
je near ptr loc_53147d
mov al, byte ptr ds:[unk_ba67a4]
test al, al
jne short loc_53147d
mov eax, dword ptr [esp + 014h]
cmp dword ptr [ebp + 01130h], eax
jne short loc_531417
mov word ptr [esi + 028h], 0
loc_531417:
cmp dword ptr [ebp + 01010h], eax
jmp short loc_531475
loc_53141f:
push edi
mov ecx, ebp
call near ptr _ZN24CControllerConfigManager20GetIsKeyboardKeyDownE10RsKeyCodes
test al, al
jne short loc_53147d
cmp edi, 0420h
mov bl, 1
jne short loc_531437
xor bl, bl
loc_531437:
push 0
call near ptr _ZN4CPad6GetPadEi
mov esi, eax
add esp, 4
add esi, 078h
test bl, bl
je short loc_53147d
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
test eax, eax
je short loc_53147d
mov al, byte ptr ds:[unk_ba67a4]
test al, al
jne short loc_53147d
cmp dword ptr [ebp + 01138h], edi
jne short loc_53146f
mov word ptr [esi + 028h], 0
loc_53146f:
cmp dword ptr [ebp + 01018h], edi
loc_531475:
jne short loc_53147d
mov word ptr [esi + 02Ch], 0
loc_53147d:
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 01Ch]
add ecx, 020h
dec eax
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 01Ch], eax
jne near ptr loc_531186
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
db 090h
.text ends
end
