.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CGroupEventHandler22ComputeMemberResponsesERK6CEventP9CPedGroupP4CPed:near
extern _ZNK4CPed8IsPlayerEv:near
extern sub_5f90a0:near
extern sub_5fa130:near
extern sub_5fb590:near
extern sub_601c90:near
public sub_5fbe70
public loc_5fbea8
public loc_5fbee6
public loc_5fbeea
public loc_5fbefb
public loc_5fbf14
public loc_5fbf20
public loc_5fbf2c
public loc_5fbf40
.text segment byte public use32 'CODE'
sub_5fbe70:
mov ecx, dword ptr [esp + 4]
push ebx
push esi
mov esi, dword ptr [ecx + 014h]
xor eax, eax
test esi, esi
push edi
db 074h,066h ; je 0x5fbee6
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 3
db 075h,05Bh ; jne 0x5fbee6
movsx edx, word ptr [ecx + 0Eh]
add edx, 0FFFFFA22h
cmp edx, 9
db 077h,04Ch ; ja 0x5fbee6
db 0Fh,0B6h,092h ; movzx edx, byte ptr [edx + 0x5fbf40]
dd offset loc_5fbf40
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x5fbf2c]
dd offset loc_5fbf2c
loc_5fbea8:
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
mov edi, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 014h]
je short loc_5fbeea
test edi, edi
je short loc_5fbeea
mov ecx, dword ptr [edi + 047Ch]
push esi
call near ptr sub_601c90
test al, al
je short loc_5fbeea
mov al, byte ptr [ebx + 02D0h]
test al, al
jne short loc_5fbeea
push 0
push edi
push esi
push ebx
call near ptr sub_5fa130
add esp, 010h
loc_5fbee6:
pop edi
pop esi
pop ebx
ret
loc_5fbeea:
push 0
push edi
push esi
push ebx
call near ptr sub_5fb590
add esp, 010h
pop edi
pop esi
pop ebx
ret
loc_5fbefb:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 014h]
push 0
push eax
push esi
push ecx
call near ptr sub_5fa130
add esp, 010h
pop edi
pop esi
pop ebx
ret
loc_5fbf14:
pop edi
pop esi
pop ebx
mov dword ptr [esp + 4], ecx
jmp near ptr _ZN18CGroupEventHandler22ComputeMemberResponsesERK6CEventP9CPedGroupP4CPed
loc_5fbf20:
pop edi
pop esi
pop ebx
mov dword ptr [esp + 4], ecx
jmp near ptr sub_5f90a0
loc_5fbf2c:
dd offset loc_5fbea8
dd offset loc_5fbefb
dd offset loc_5fbf14
dd offset loc_5fbf20
dd offset loc_5fbee6
loc_5fbf40:
db 00h,04h,04h,01h,04h,04h,04h,04h,02h,03h,090h,090h,090h,090h,090h,090h
.text ends
end
