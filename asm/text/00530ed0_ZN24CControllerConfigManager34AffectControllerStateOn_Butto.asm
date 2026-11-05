.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN24CControllerConfigManager42AffectControllerStateOn_ButtonDown_DrivingEi15eControllerTypeR16CControllerState:near
extern _ZN24CControllerConfigManager44AffectControllerStateOn_ButtonDown_AllStatesEi15eControllerTypeR16CControllerState:near
extern _ZN24CControllerConfigManager50AffectControllerStateOn_ButtonDown_FirstPersonOnlyEi15eControllerTypeR16CControllerState:near
extern _ZN24CControllerConfigManager50AffectControllerStateOn_ButtonDown_ThirdPersonOnlyEi15eControllerTypeR16CControllerState:near
extern _ZN24CControllerConfigManager58AffectControllerStateOn_ButtonDown_FirstAndThirdPersonOnlyEi15eControllerTypeR16CControllerState:near
extern _ZN4CPad6GetPadEi:near
extern unk_b6f081:byte
extern unk_b6f1a8:byte
public _ZN24CControllerConfigManager34AffectControllerStateOn_ButtonDownEi15eControllerType
public loc_530ee9
public loc_530ef3
public loc_530f03
public loc_530f10
public loc_530f6b
public loc_530fa3
public loc_530fa8
public loc_530fb4
public loc_530fc5
public loc_530fd9
public loc_530fed
public loc_530ff1
public loc_53100d
public loc_531034
public loc_531039
public loc_531048
public loc_531052
public loc_531053
public loc_53105c
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager34AffectControllerStateOn_ButtonDownEi15eControllerType:
push ecx
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
push edi
mov edi, dword ptr [esp + 018h]
test edi, edi
mov ebx, ecx
mov al, 1
je short loc_530ee9
cmp edi, 1
jne short loc_530ef3
loc_530ee9:
cmp ebp, 0420h
jne short loc_530ef3
xor al, al
loc_530ef3:
cmp edi, 3
jne short loc_530f03
test ebp, ebp
jne short loc_530f10
pop edi
pop ebp
pop ebx
pop ecx
ret 8
loc_530f03:
cmp edi, 2
jne short loc_530f10
test ebp, ebp
db 0Fh,084h,043h,01h,00h,00h ; je 0x531053
loc_530f10:
test al, al
db 0Fh,084h,03Bh,01h,00h,00h ; je 0x531053
push esi
push 0
call near ptr _ZN4CPad6GetPadEi
mov esi, eax
push 0
push -1
mov dword ptr [esp + 01Ch], esi
mov byte ptr [esp + 028h], 0
mov byte ptr [esp + 024h], 0
call near ptr _Z17FindPlayerVehicleib
add esp, 0Ch
test eax, eax
je short loc_530f6b
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_530f6b
cmp dword ptr [eax + 0530h], 032h
jne short loc_530f6b
cmp word ptr [esi + 010Eh], 0
mov byte ptr [esp + 01Ch], 1
je short loc_530f6b
mov byte ptr [esp + 01Ch], 0
loc_530f6b:
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
mov ax, word ptr [eax + unk_b6f1a8]
db 066h,03Dh,010h,00h ; cmp ax, 0x10
je short loc_530fa3
db 066h,03Dh,07h,00h ; cmp ax, 7
je short loc_530fa3
db 066h,03Dh,08h,00h ; cmp ax, 8
je short loc_530fa3
db 066h,03Dh,033h,00h ; cmp ax, 0x33
je short loc_530fa3
db 066h,03Dh,022h,00h ; cmp ax, 0x22
je short loc_530fa3
db 066h,03Dh,02Eh,00h ; cmp ax, 0x2e
jne short loc_530fa8
loc_530fa3:
mov byte ptr [esp + 018h], 1
loc_530fa8:
cmp edi, 3
db 077h,040h ; ja 0x530fed
db 0FFh,024h,0BDh ; jmp dword ptr [edi*4 + 0x53105c]
dd offset loc_53105c
loc_530fb4:
push 0
call near ptr _ZN4CPad6GetPadEi
mov esi, eax
add esp, 4
add esi, 078h
jmp short loc_530ff1
loc_530fc5:
push 0
call near ptr _ZN4CPad6GetPadEi
mov esi, eax
add esp, 4
add esi, 0D8h
jmp short loc_530ff1
loc_530fd9:
push 0
call near ptr _ZN4CPad6GetPadEi
mov esi, eax
add esp, 4
add esi, 0A8h
jmp short loc_530ff1
loc_530fed:
mov esi, dword ptr [esp + 01Ch]
loc_530ff1:
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_531052
mov al, byte ptr [esp + 01Ch]
test al, al
push esi
push edi
mov ecx, ebx
push ebp
je short loc_53100d
call near ptr _ZN24CControllerConfigManager42AffectControllerStateOn_ButtonDown_DrivingEi15eControllerTypeR16CControllerState
jmp short loc_531039
loc_53100d:
call near ptr _ZN24CControllerConfigManager58AffectControllerStateOn_ButtonDown_FirstAndThirdPersonOnlyEi15eControllerTypeR16CControllerState
mov al, byte ptr [esp + 018h]
test al, al
push esi
push edi
mov ecx, ebx
push ebp
je short loc_531034
call near ptr _ZN24CControllerConfigManager50AffectControllerStateOn_ButtonDown_FirstPersonOnlyEi15eControllerTypeR16CControllerState
push esi
push edi
push ebp
call near ptr _ZN24CControllerConfigManager44AffectControllerStateOn_ButtonDown_AllStatesEi15eControllerTypeR16CControllerState
pop esi
pop edi
pop ebp
pop ebx
pop ecx
ret 8
loc_531034:
call near ptr _ZN24CControllerConfigManager50AffectControllerStateOn_ButtonDown_ThirdPersonOnlyEi15eControllerTypeR16CControllerState
loc_531039:
cmp dword ptr [ebx + edi*8 + 0CB0h], ebp
jne short loc_531048
mov word ptr [esi + 01Eh], 0FFh
loc_531048:
push esi
push edi
push ebp
mov ecx, ebx
call near ptr _ZN24CControllerConfigManager44AffectControllerStateOn_ButtonDown_AllStatesEi15eControllerTypeR16CControllerState
loc_531052:
pop esi
loc_531053:
pop edi
pop ebp
pop ebx
pop ecx
ret 8
mov edi, edi
loc_53105c:
dd offset loc_530fb4
dd offset loc_530fb4
dd offset loc_530fc5
dd offset loc_530fd9
nop
nop
nop
nop
.text ends
end
