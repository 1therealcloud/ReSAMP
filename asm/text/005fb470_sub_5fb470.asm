.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CTaskAllocator_870E78__constructor:near
extern _TaskAllocatorPool__allocate:near
extern _ZN10CPedGroups10GetGroupIdEP9CPedGroup:near
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _eh_handler_5fb470:near
extern sub_5f99f0:near
public sub_5fb470
public loc_5fb4c4
public loc_5fb4e3
public loc_5fb51e
public loc_5fb520
.text segment byte public use32 'CODE'
sub_5fb470:
mov eax, dword ptr fs:[0]
mov edx, dword ptr [esp + 4]
push -1
push offset _eh_handler_5fb470
push eax
mov dword ptr fs:[0], esp
mov ecx, dword ptr [edx + 014h]
push esi
mov esi, dword ptr [edx + 018h]
xor eax, eax
sub ecx, eax
push edi
je short loc_5fb4c4
sub ecx, 2
jne near ptr loc_5fb520
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
push eax
push ecx
push edx
call near ptr sub_5f99f0
add esp, 0Ch
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret
loc_5fb4c4:
test esi, esi
je short loc_5fb520
push esi
or edi, 0FFFFFFFFh
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
test eax, eax
je short loc_5fb4e3
push eax
call near ptr _ZN10CPedGroups10GetGroupIdEP9CPedGroup
add esp, 4
mov edi, eax
loc_5fb4e3:
push 020h
call near ptr _TaskAllocatorPool__allocate
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_5fb51e
mov edx, dword ptr [esi + 0598h]
push edx
push edi
push esi
mov ecx, eax
call near ptr _CTaskAllocator_870E78__constructor
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret
loc_5fb51e:
xor eax, eax
loc_5fb520:
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
