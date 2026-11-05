.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10CPedGroups9ms_groupsE:byte
extern _ZN18CGroupEventHandler20ComputeGreetResponseEP9CPedGroupP4CPedS3_:near
extern _ZNK19CPedGroupMembership8IsMemberEPK4CPed:near
extern sub_5fa290:near
extern unk_c09928:byte
public sub_5fb2d0
public loc_5fb34a
public loc_5fb351
public loc_5fb373
public loc_5fb384
.text segment byte public use32 'CODE'
sub_5fb2d0:
mov eax, dword ptr [esp + 4]
push ebx
push ebp
movsx ebp, word ptr [eax + 0Eh]
push esi
mov esi, dword ptr [eax + 014h]
xor ebx, ebx
test esi, esi
push edi
je near ptr loc_5fb384
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
mov ecx, dword ptr [eax + 038h]
mov edi, dword ptr [esp + 01Ch]
imul ecx, ecx, 02D4h
add ecx, offset _ZN10CPedGroups9ms_groupsE
add esp, 4
cmp edi, ecx
je short loc_5fb34a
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
jne short loc_5fb34a
cmp esi, dword ptr [edi]
je short loc_5fb34a
push esi
lea ecx, [edi + 8]
call near ptr _ZNK19CPedGroupMembership8IsMemberEPK4CPed
test al, al
je short loc_5fb351
loc_5fb34a:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
loc_5fb351:
mov eax, ebp
sub eax, 05E2h
je short loc_5fb373
dec eax
jne short loc_5fb384
mov eax, dword ptr [esp + 01Ch]
push eax
push esi
push edi
call near ptr _ZN18CGroupEventHandler20ComputeGreetResponseEP9CPedGroupP4CPedS3_
add esp, 0Ch
pop edi
pop esi
pop ebp
mov ebx, eax
pop ebx
ret
loc_5fb373:
mov ecx, dword ptr [esp + 01Ch]
push ecx
push esi
push edi
call near ptr sub_5fa290
add esp, 0Ch
mov ebx, eax
loc_5fb384:
pop edi
pop esi
pop ebp
mov eax, ebx
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
