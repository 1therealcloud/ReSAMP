.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CCollision20RemoveTrianglePlanesEP14CCollisionData:near
extern _ZN10CMemoryMgr4FreeEPv:near
public _ZN14CCollisionData22RemoveCollisionVolumesEv
public loc_40f086
public loc_40f096
public loc_40f0a6
public loc_40f0b6
public loc_40f0c6
public loc_40f0d6
public loc_40f0e6
.text segment byte public use32 'CODE'
_ZN14CCollisionData22RemoveCollisionVolumesEv:
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
xor ebx, ebx
cmp eax, ebx
je short loc_40f086
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_40f086:
mov eax, dword ptr [esi + 010h]
cmp eax, ebx
je short loc_40f096
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_40f096:
mov eax, dword ptr [esi + 0Ch]
cmp eax, ebx
je short loc_40f0a6
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_40f0a6:
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
je short loc_40f0b6
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_40f0b6:
mov eax, dword ptr [esi + 018h]
cmp eax, ebx
je short loc_40f0c6
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_40f0c6:
mov eax, dword ptr [esi + 02Ch]
cmp eax, ebx
je short loc_40f0d6
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_40f0d6:
mov eax, dword ptr [esi + 028h]
cmp eax, ebx
je short loc_40f0e6
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_40f0e6:
push esi
call near ptr _ZN10CCollision20RemoveTrianglePlanesEP14CCollisionData
add esp, 4
mov word ptr [esi], bx
mov byte ptr [esi + 6], bl
mov word ptr [esi + 2], bx
mov word ptr [esi + 4], bx
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi + 0Ch], ebx
mov dword ptr [esi + 014h], ebx
mov dword ptr [esi + 018h], ebx
mov dword ptr [esi + 02Ch], ebx
mov dword ptr [esi + 028h], ebx
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
