.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr6MallocEj:near
public _ZN14FxMemoryPool_c4InitEv
public loc_4a9c5e
.text segment byte public use32 'CODE'
_ZN14FxMemoryPool_c4InitEv:
push esi
push edi
mov esi, ecx
push 0
push 0100000h
mov dword ptr [esi + 4], 0100000h
mov dword ptr [esi + 8], 0
call near ptr _ZN10CMemoryMgr6MallocEj
mov edi, eax
add esp, 8
test edi, edi
mov dword ptr [esi], edi
jne short loc_4a9c5e
pop edi
xor al, al
pop esi
ret
loc_4a9c5e:
mov ecx, dword ptr [esi + 4]
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
pop edi
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
