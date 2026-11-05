.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CHud__HelpMessageShown:near
extern _Z13FindPlayerPedi:near
extern _ZN11CMenuSystem16num_menus_in_useE:byte
extern _ZN4CHud24SetHelpMessageStatUpdateEhtff:near
extern _ZN4CPad6GetPadEi:near
extern _ZN6CStats12GetStatValueEt:near
extern _ZN6CStats12IsStatCappedEt:near
extern _ZN6CStats16bShowUpdateStatsE:byte
extern _ZN6CStats27FindMaxNumberOfGroupMembersEv:near
extern fOne:byte
extern unk_858c4c:byte
extern unk_b6f065:byte
extern unk_b794d4:byte
public _ZN6CStats30DisplayScriptStatUpdateMessageEhjf
public loc_55ba06
public loc_55ba2c
public loc_55ba31
public loc_55ba47
public loc_55ba66
public loc_55ba83
public loc_55ba88
public loc_55ba9e
public loc_55bae1
public loc_55bb06
public loc_55bb21
public loc_55bb28
public loc_55bb2c
public loc_55bb38
public loc_55bbcc
public loc_55bbdc
.text segment byte public use32 'CODE'
_ZN6CStats30DisplayScriptStatUpdateMessageEhjf:
push ecx
push esi
push 0
call near ptr _ZN4CPad6GetPadEi
mov cl, byte ptr [eax + 0117h]
add esp, 4
test cl, cl
db 0Fh,085h,087h,01h,00h,00h ; jne 0x55bb21
mov al, byte ptr ds:[_ZN6CStats16bShowUpdateStatsE]
test al, al
db 0Fh,084h,07Ah,01h,00h,00h ; je 0x55bb21
mov al, byte ptr ds:[unk_b6f065]
test al, al
db 0Fh,085h,06Dh,01h,00h,00h ; jne 0x55bb21
call near ptr CHud__HelpMessageShown
test al, al
db 0Fh,085h,060h,01h,00h,00h ; jne 0x55bb21
mov al, byte ptr ds:[unk_b794d4]
test al, al
db 0Fh,085h,053h,01h,00h,00h ; jne 0x55bb21
mov al, byte ptr ds:[_ZN11CMenuSystem16num_menus_in_useE]
test al, al
db 0Fh,085h,046h,01h,00h,00h ; jne 0x55bb21
mov esi, dword ptr [esp + 010h]
push esi
call near ptr _ZN6CStats12IsStatCappedEt
add esp, 4
test al, al
je short loc_55ba06
push esi
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[unk_858c4c]
add esp, 4
fnstsw ax
test ah, 1
db 0Fh,084h,022h,01h,00h,00h ; je 0x55bb28
loc_55ba06:
cmp esi, 0D2h
db 077h,058h ; ja 0x55ba66
db 074h,037h ; je 0x55ba47
lea eax, [esi - 015h]
cmp eax, 090h
db 0Fh,087h,0Ah,01h,00h,00h ; ja 0x55bb28
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x55bb38]
dd offset loc_55bb38
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x55bb2c]
dd offset loc_55bb2c
loc_55ba2c:
push 0447A0000h
loc_55ba31:
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 010h]
push ecx
push esi
push edx
call near ptr _ZN4CHud24SetHelpMessageStatUpdateEhtff
add esp, 010h
pop esi
pop ecx
ret
loc_55ba47:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 0Ch]
push 041200000h
push eax
push 0D2h
push ecx
call near ptr _ZN4CHud24SetHelpMessageStatUpdateEhtff
add esp, 010h
pop esi
pop ecx
ret
loc_55ba66:
lea eax, [esi - 0DFh]
cmp eax, 071h
db 0Fh,087h,0B3h,00h,00h,00h ; ja 0x55bb28
db 0Fh,0B6h,090h ; movzx edx, byte ptr [eax + 0x55bbdc]
dd offset loc_55bbdc
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x55bbcc]
dd offset loc_55bbcc
loc_55ba83:
push 042C80000h
loc_55ba88:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 010h]
push eax
push esi
push ecx
call near ptr _ZN4CHud24SetHelpMessageStatUpdateEhtff
add esp, 010h
pop esi
pop ecx
ret
loc_55ba9e:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_55bb28
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov edx, eax
call near ptr _ZN6CStats27FindMaxNumberOfGroupMembersEv
mov edx, dword ptr [edx + 0480h]
movzx ecx, byte ptr [edx + 043h]
cmp eax, ecx
jge short loc_55bae1
call near ptr _ZN6CStats27FindMaxNumberOfGroupMembersEv
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
push ecx
fstp dword ptr [esp]
db 0E9h,050h,0FFh,0FFh,0FFh ; jmp 0x55ba31
loc_55bae1:
push -1
call near ptr _Z13FindPlayerPedi
mov edx, dword ptr [eax + 0480h]
movzx eax, byte ptr [edx + 043h]
mov dword ptr [esp + 8], eax
add esp, 4
push ecx
fild dword ptr [esp + 8]
fstp dword ptr [esp]
db 0E9h,02Bh,0FFh,0FFh,0FFh ; jmp 0x55ba31
loc_55bb06:
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jnp short loc_55bb28
push 0447A0000h
jmp near ptr loc_55ba88
loc_55bb21:
mov byte ptr ds:[unk_b794d4], 0
loc_55bb28:
pop esi
pop ecx
ret
nop
loc_55bb2c:
dd offset loc_55bb06
dd offset loc_55ba2c
dd offset loc_55bb28
loc_55bb38:
db 00h,00h,00h,00h,00h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h
db 02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h
db 02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,01h,02h,02h,02h,02h
db 00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,02h,00h,02h,02h,02h
db 02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h
db 02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h
db 02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h
db 02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h
db 02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,00h,02h,02h,02h,00h
db 00h,08Dh,049h,00h
loc_55bbcc:
dd offset loc_55bb06
dd offset loc_55ba83
dd offset loc_55ba9e
dd offset loc_55bb28
loc_55bbdc:
db 00h,03h,00h,03h,03h,03h,00h,00h,03h,03h,00h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,01h,01h,01h
db 01h,01h,01h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,02h,090h,090h
.text ends
end
