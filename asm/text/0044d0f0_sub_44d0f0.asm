.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
public sub_44d0f0
public loc_44d10f
public loc_44d123
public loc_44d137
public loc_44d14b
public loc_44d15f
public loc_44d173
.text segment byte public use32 'CODE'
sub_44d0f0:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
mov esi, ecx
mov eax, dword ptr [esi + edi*4 + 0804h]
xor ebx, ebx
cmp eax, ebx
je short loc_44d10f
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_44d10f:
mov eax, dword ptr [esi + edi*4 + 0924h]
cmp eax, ebx
je short loc_44d123
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_44d123:
mov eax, dword ptr [esi + edi*4 + 0A44h]
cmp eax, ebx
je short loc_44d137
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_44d137:
mov eax, dword ptr [esi + edi*4 + 0DA4h]
cmp eax, ebx
je short loc_44d14b
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_44d14b:
mov eax, dword ptr [esi + edi*4 + 0B64h]
cmp eax, ebx
je short loc_44d15f
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_44d15f:
mov eax, dword ptr [esi + edi*4 + 0C84h]
cmp eax, ebx
je short loc_44d173
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_44d173:
mov dword ptr [esi + edi*4 + 0804h], ebx
mov dword ptr [esi + edi*4 + 0924h], ebx
mov dword ptr [esi + edi*4 + 0A44h], ebx
mov dword ptr [esi + edi*4 + 0DA4h], ebx
mov dword ptr [esi + edi*4 + 0B64h], ebx
mov dword ptr [esi + edi*4 + 0C84h], ebx
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
