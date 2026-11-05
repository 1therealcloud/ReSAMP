.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZN10CMemoryMgr6MallocEj:near
public _sub_4AAB80
public loc_4aabbb
public loc_4aabc0
public loc_4aabcf
public loc_4aabe6
.text segment byte public use32 'CODE'
_sub_4AAB80:
push esi
mov esi, dword ptr [esp + 8]
test esi, esi
push edi
mov edi, ecx
je short loc_4aabcf
mov eax, dword ptr [edi + 074h]
test eax, eax
jne short loc_4aabc0
push 0
push 014h
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
test eax, eax
je short loc_4aabbb
mov dword ptr [eax + 010h], 0
mov dword ptr [edi + 074h], eax
mov ecx, 5
mov edi, eax
rep movsd
pop edi
pop esi
ret 4
loc_4aabbb:
xor eax, eax
mov dword ptr [edi + 074h], eax
loc_4aabc0:
mov edi, dword ptr [edi + 074h]
mov ecx, 5
rep movsd
pop edi
pop esi
ret 4
loc_4aabcf:
mov eax, dword ptr [edi + 074h]
test eax, eax
je short loc_4aabe6
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
mov dword ptr [edi + 074h], 0
loc_4aabe6:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
