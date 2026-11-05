.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CPedGroupMembership12RemoveMemberEi:near
extern _eh_handler_5fc190:near
extern sub_5f7350:near
public CPedGroup_related__dtor
public loc_5fc1d0
public loc_5fc1dd
.text segment byte public use32 'CODE'
CPedGroup_related__dtor:
push -1
push offset _eh_handler_5fc190
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 0Ch], esi
lea ecx, [esi + 030h]
mov dword ptr [esp + 018h], 0
call near ptr sub_5f7350
lea ebx, [esi + 8]
mov dword ptr [esp + 018h], 0FFFFFFFFh
xor esi, esi
lea edi, [ebx + 4]
nop
loc_5fc1d0:
cmp dword ptr [edi], 0
je short loc_5fc1dd
push esi
mov ecx, ebx
call near ptr _ZN19CPedGroupMembership12RemoveMemberEi
loc_5fc1dd:
inc esi
add edi, 4
cmp esi, 8
jl short loc_5fc1d0
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
