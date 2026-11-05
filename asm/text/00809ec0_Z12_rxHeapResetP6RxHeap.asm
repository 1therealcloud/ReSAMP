.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _HeapSuperBlockReset:near
public _Z12_rxHeapResetP6RxHeap
public loc_809ed6
public loc_809eee
public loc_809ef7
public loc_809f09
public loc_809f0f
public loc_809f18
.text segment byte public use32 'CODE'
_Z12_rxHeapResetP6RxHeap:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
mov eax, dword ptr [ebx + 4]
xor edi, edi
mov dword ptr [ebx + 014h], edi
mov esi, dword ptr [eax + 8]
test esi, esi
je short loc_809ef7
loc_809ed6:
push ebx
push edi
push esi
call near ptr _HeapSuperBlockReset
add esp, 0Ch
test eax, eax
je short loc_809f09
test edi, edi
jne short loc_809eee
mov ecx, dword ptr [esi]
mov dword ptr [ebx + 8], ecx
loc_809eee:
mov edi, esi
mov esi, dword ptr [esi + 8]
test esi, esi
jne short loc_809ed6
loc_809ef7:
mov esi, dword ptr [ebx + 4]
push ebx
push edi
push esi
call near ptr _HeapSuperBlockReset
add esp, 0Ch
test eax, eax
jne short loc_809f0f
loc_809f09:
pop edi
pop esi
xor eax, eax
pop ebx
ret
loc_809f0f:
test edi, edi
jne short loc_809f18
mov edx, dword ptr [esi]
mov dword ptr [ebx + 8], edx
loc_809f18:
pop edi
mov dword ptr [ebx + 018h], 0
pop esi
mov eax, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
