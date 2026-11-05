.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CControllerConfigManager50AffectControllerStateOn_ButtonUp_All_Player_StatesEi15eControllerTypeR16CControllerState:near
extern _ZN4CPad6GetPadEi:near
extern unk_ba67a4:byte
public _ZN24CControllerConfigManager32AffectControllerStateOn_ButtonUpEi15eControllerType
public loc_53108c
public loc_531096
public loc_5310a3
public loc_5310b0
public loc_5310b5
public loc_5310bc
public loc_5310cd
public loc_5310e1
public loc_5310f5
public loc_5310f9
public loc_531120
public loc_531128
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager32AffectControllerStateOn_ButtonUpEi15eControllerType:
push ecx
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
test edi, edi
mov dword ptr [esp + 010h], ecx
mov bl, 1
je short loc_53108c
cmp edi, 1
jne short loc_531096
loc_53108c:
cmp ebp, 0420h
jne short loc_531096
xor bl, bl
loc_531096:
cmp edi, 3
jne short loc_5310a3
test ebp, ebp
jne short loc_5310b5
xor bl, bl
jmp short loc_5310b5
loc_5310a3:
cmp edi, 2
jne short loc_5310b0
test ebp, ebp
jne short loc_5310b5
xor bl, bl
jmp short loc_5310b5
loc_5310b0:
cmp edi, 3
db 077h,040h ; ja 0x5310f5
loc_5310b5:
db 0FFh,024h,0BDh,028h,011h,053h,00h ; jmp dword ptr [edi*4 + 0x531128]
loc_5310bc:
push 0
call near ptr _ZN4CPad6GetPadEi
mov esi, eax
add esp, 4
add esi, 078h
jmp short loc_5310f9
loc_5310cd:
push 0
call near ptr _ZN4CPad6GetPadEi
mov esi, eax
add esp, 4
add esi, 0D8h
jmp short loc_5310f9
loc_5310e1:
push 0
call near ptr _ZN4CPad6GetPadEi
mov esi, eax
add esp, 4
add esi, 0A8h
jmp short loc_5310f9
loc_5310f5:
mov esi, dword ptr [esp + 01Ch]
loc_5310f9:
test bl, bl
je short loc_531120
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
test eax, eax
je short loc_531120
mov al, byte ptr ds:[unk_ba67a4]
test al, al
jne short loc_531120
mov ecx, dword ptr [esp + 010h]
push esi
push edi
push ebp
call near ptr _ZN24CControllerConfigManager50AffectControllerStateOn_ButtonUp_All_Player_StatesEi15eControllerTypeR16CControllerState
loc_531120:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 8
loc_531128:
dd offset loc_5310bc
db 0BCh,010h,053h,00h,0CDh,010h,053h,00h,0E1h,010h,053h,00h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
