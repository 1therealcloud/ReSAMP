.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZN10CMemoryMgr6MallocEj:near
public _sub_4AABF0
public loc_4aac19
public loc_4aac1b
public loc_4aac1e
public loc_4aac31
public loc_4aac44
.text segment byte public use32 'CODE'
_sub_4AABF0:
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 8]
mov ecx, dword ptr [eax + 020h]
xor esi, esi
cmp ecx, esi
je short loc_4aac31
cmp dword ptr [edi + 074h], esi
jne short loc_4aac1e
push esi
push 014h
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
cmp eax, esi
je short loc_4aac19
mov dword ptr [eax + 010h], esi
jmp short loc_4aac1b
loc_4aac19:
xor eax, eax
loc_4aac1b:
mov dword ptr [edi + 074h], eax
loc_4aac1e:
mov edx, dword ptr [edi + 8]
mov edi, dword ptr [edi + 074h]
mov esi, dword ptr [edx + 020h]
mov ecx, 5
rep movsd
pop edi
pop esi
ret
loc_4aac31:
mov eax, dword ptr [edi + 074h]
cmp eax, esi
je short loc_4aac44
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
mov dword ptr [edi + 074h], esi
loc_4aac44:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
