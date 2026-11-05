.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CGroupEventHandler22ComputeMemberResponsesERK6CEventP9CPedGroupP4CPed:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK7CWeapon11IsTypeMeleeEv:near
extern sub_5fa130:near
extern sub_5fb590:near
extern sub_5fb670:near
extern sub_601bc0:near
public sub_5fbf50
public loc_5fbfd1
public loc_5fbfd2
public loc_5fbfe7
public loc_5fbfff
public loc_5fc017
public loc_5fc02f
public loc_5fc044
public loc_5fc045
public loc_5fc04c
.text segment byte public use32 'CODE'
sub_5fbf50:
push ecx
mov eax, dword ptr [esp + 8]
movsx ecx, word ptr [eax + 0Eh]
push ebp
push esi
mov esi, dword ptr [eax + 014h]
xor ebp, ebp
test esi, esi
mov dword ptr [esp + 8], ecx
db 0Fh,084h,0D9h,00h,00h,00h ; je 0x5fc045
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 3
db 0Fh,085h,0CAh,00h,00h,00h ; jne 0x5fc045
push edi
mov edi, dword ptr [esp + 018h]
mov al, byte ptr [edi + 02D0h]
test al, al
jne short loc_5fbfd2
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_5fbfd2
push ebx
mov ebx, dword ptr [edi + 028h]
test ebx, ebx
je short loc_5fbfd1
movsx eax, byte ptr [ebx + 0718h]
imul eax, eax, 01Ch
lea ecx, [eax + ebx*1 + 05A0h]
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
test al, al
jne short loc_5fbfd1
mov ecx, dword ptr [ebx + 047Ch]
push esi
call near ptr sub_601bc0
test al, al
jne short loc_5fbfd1
mov ecx, dword ptr [esp + 018h]
mov word ptr [ecx + 0Eh], 05DEh
loc_5fbfd1:
pop ebx
loc_5fbfd2:
mov eax, dword ptr [esp + 0Ch]
add eax, 0FFFFFA22h
cmp eax, 8
db 077h,064h ; ja 0x5fc044
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5fc04c]
dd offset loc_5fc04c
loc_5fbfe7:
mov edx, dword ptr [esp + 01Ch]
push 1
push edx
push esi
push edi
call near ptr sub_5fb590
add esp, 010h
pop edi
pop esi
mov ebp, eax
pop ebp
pop ecx
ret
loc_5fbfff:
mov eax, dword ptr [esp + 01Ch]
push 1
push eax
push esi
push edi
call near ptr sub_5fb670
add esp, 010h
pop edi
pop esi
mov ebp, eax
pop ebp
pop ecx
ret
loc_5fc017:
mov ecx, dword ptr [esp + 01Ch]
push 1
push ecx
push esi
push edi
call near ptr sub_5fa130
add esp, 010h
pop edi
pop esi
mov ebp, eax
pop ebp
pop ecx
ret
loc_5fc02f:
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 014h]
push edx
push edi
push eax
call near ptr _ZN18CGroupEventHandler22ComputeMemberResponsesERK6CEventP9CPedGroupP4CPed
add esp, 0Ch
mov ebp, eax
loc_5fc044:
pop edi
loc_5fc045:
pop esi
mov eax, ebp
pop ebp
pop ecx
ret
nop
loc_5fc04c:
dd offset loc_5fbfe7
dd offset loc_5fbfff
dd offset loc_5fc044
dd offset loc_5fc017
dd offset loc_5fc044
dd offset loc_5fc044
dd offset loc_5fc044
dd offset loc_5fc044
dd offset loc_5fc02f
.text ends
end
