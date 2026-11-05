.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CCollision20RemoveTrianglePlanesEP14CCollisionData:near
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZN14CCollisionData22RemoveCollisionVolumesEv:near
extern _ZdlPv:near
public _ZN9CColModel22RemoveCollisionVolumesEv
public loc_40fa0b
public loc_40fa23
.text segment byte public use32 'CODE'
_ZN9CColModel22RemoveCollisionVolumesEv:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 02Ch]
test ecx, ecx
je short loc_40fa23
test byte ptr [esi + 029h], 2
je short loc_40fa0b
push ecx
call near ptr _ZN10CCollision20RemoveTrianglePlanesEP14CCollisionData
mov eax, dword ptr [esi + 02Ch]
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 8
mov dword ptr [esi + 02Ch], 0
pop esi
ret
loc_40fa0b:
call near ptr _ZN14CCollisionData22RemoveCollisionVolumesEv
mov ecx, dword ptr [esi + 02Ch]
push ecx
call near ptr _ZdlPv
add esp, 4
mov dword ptr [esi + 02Ch], 0
loc_40fa23:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
