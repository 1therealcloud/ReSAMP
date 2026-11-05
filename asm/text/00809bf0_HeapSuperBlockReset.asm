.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _HeapFreeBlocksNewEntry:near
public _HeapSuperBlockReset
public loc_809c65
public loc_809c6c
.text segment byte public use32 'CODE'
_HeapSuperBlockReset:
mov eax, dword ptr [esp + 0Ch]
push esi
push eax
call near ptr _HeapFreeBlocksNewEntry
xor esi, esi
add esp, 4
cmp eax, esi
je short loc_809c6c
mov ecx, dword ptr [esp + 8]
push ebx
push ebp
push edi
mov edx, dword ptr [ecx]
mov ecx, dword ptr [ecx + 4]
lea ebp, [ecx + edx*1 - 020h]
mov dword ptr [edx], esi
mov dword ptr [edx + 4], esi
mov dword ptr [edx + 8], esi
mov dword ptr [edx + 0Ch], esi
mov ecx, 8
mov esi, edx
mov edi, ebp
lea ebx, [edx + 020h]
rep movsd
mov dword ptr [edx + 4], ebx
mov dword ptr [ebx], edx
mov dword ptr [ebx + 4], ebp
mov dword ptr [ebp], ebx
sub ebp, ebx
mov dword ptr [ebx + 0Ch], eax
sub ebp, 020h
pop edi
mov dword ptr [ebx + 8], ebp
mov dword ptr [eax + 4], ebx
mov ecx, dword ptr [ebx + 8]
pop ebp
mov dword ptr [eax], ecx
mov eax, dword ptr [esp + 010h]
test eax, eax
pop ebx
je short loc_809c65
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax]
mov dword ptr [ecx + eax*1 - 01Ch], edx
lea eax, [ecx + eax*1 - 020h]
mov dword ptr [edx], eax
loc_809c65:
mov eax, 1
pop esi
ret
loc_809c6c:
xor eax, eax
pop esi
ret
.text ends
end
