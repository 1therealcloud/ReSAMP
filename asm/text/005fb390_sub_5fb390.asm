.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10CPedGroups9ms_groupsE:byte
extern _ZNK19CPedGroupMembership8IsMemberEPK4CPed:near
extern random:near
extern sub_5f9bd0:near
extern sub_5fa020:near
extern unk_c09928:byte
public sub_5fb390
public loc_5fb3b2
public loc_5fb437
public loc_5fb43e
public loc_5fb469
.text segment byte public use32 'CODE'
sub_5fb390:
mov eax, dword ptr [esp + 4]
push ebx
push ebp
movsx ebp, word ptr [eax + 0Eh]
push esi
mov esi, dword ptr [eax + 014h]
xor ebx, ebx
test esi, esi
push edi
je near ptr loc_5fb437
mov edi, dword ptr [esp + 018h]
xor eax, eax
lea ecx, [edi + 0Ch]
loc_5fb3b2:
cmp dword ptr [ecx], esi
je near ptr loc_5fb469
inc eax
add ecx, 4
cmp eax, 7
jl short loc_5fb3b2
cmp dword ptr [edi + 028h], esi
je near ptr loc_5fb469
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
add ecx, offset _ZN10CPedGroups9ms_groupsE
add esp, 4
cmp edi, ecx
je short loc_5fb469
push -1
call near ptr _Z13FindPlayerPedi
mov edx, dword ptr [eax + 0480h]
mov ecx, dword ptr [edx + 038h]
imul ecx, ecx, 02D4h
add esp, 4
push esi
add ecx, offset unk_c09928
call near ptr _ZNK19CPedGroupMembership8IsMemberEPK4CPed
test al, al
jne short loc_5fb469
mov eax, ebp
sub eax, 05E0h
je short loc_5fb43e
sub eax, 4
jne short loc_5fb437
mov eax, dword ptr [esp + 01Ch]
push eax
push esi
push edi
call near ptr sub_5fa020
add esp, 0Ch
mov ebx, eax
loc_5fb437:
pop edi
pop esi
pop ebp
mov eax, ebx
pop ebx
ret
loc_5fb43e:
push 01388h
push 0BB8h
call near ptr random
mov ecx, dword ptr [esp + 024h]
push 03E8h
push eax
push ecx
push esi
push edi
call near ptr sub_5f9bd0
add esp, 01Ch
pop edi
pop esi
pop ebp
mov ebx, eax
pop ebx
ret
loc_5fb469:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
.text ends
end
