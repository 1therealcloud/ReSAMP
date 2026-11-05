.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZN14CCollisionData4CopyERKS_:near
extern _Znwj:near
public _ZN9CColModel17MakeMultipleAllocEv
public loc_40f793
public loc_40f795
public loc_40f7b8
.text segment byte public use32 'CODE'
_ZN9CColModel17MakeMultipleAllocEv:
push edi
mov edi, ecx
test byte ptr [edi + 029h], 2
je short loc_40f7b8
push esi
push 030h
call near ptr _Znwj
xor ecx, ecx
add esp, 4
cmp eax, ecx
je short loc_40f793
mov dl, byte ptr [eax + 7]
and dl, 0F8h
mov word ptr [eax], cx
mov word ptr [eax + 2], cx
mov word ptr [eax + 4], cx
mov byte ptr [eax + 6], cl
mov byte ptr [eax + 7], dl
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
mov dword ptr [eax + 01Ch], ecx
mov dword ptr [eax + 020h], ecx
mov dword ptr [eax + 024h], ecx
mov dword ptr [eax + 028h], ecx
mov dword ptr [eax + 02Ch], ecx
mov esi, eax
jmp short loc_40f795
loc_40f793:
xor esi, esi
loc_40f795:
mov eax, dword ptr [edi + 02Ch]
push eax
mov ecx, esi
call near ptr _ZN14CCollisionData4CopyERKS_
mov ecx, dword ptr [edi + 02Ch]
push ecx
call near ptr _ZN10CMemoryMgr4FreeEPv
mov al, byte ptr [edi + 029h]
add esp, 4
and al, 0FDh
mov dword ptr [edi + 02Ch], esi
mov byte ptr [edi + 029h], al
pop esi
loc_40f7b8:
pop edi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
