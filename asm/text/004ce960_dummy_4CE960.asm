.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr6MallocEj:near
public dummy_4CE960
public loc_4ce983
public loc_4ce992
.text segment byte public use32 'CODE'
dummy_4CE960:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
lea eax, [edi*4]
push 0
push eax
mov esi, ecx
call near ptr _ZN10CMemoryMgr6MallocEj
mov dword ptr [esi + 0Ch], eax
add esp, 8
xor eax, eax
test edi, edi
jle short loc_4ce992
loc_4ce983:
mov ecx, dword ptr [esi + 0Ch]
mov dword ptr [ecx + eax*4], 0
inc eax
cmp eax, edi
jl short loc_4ce983
loc_4ce992:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
