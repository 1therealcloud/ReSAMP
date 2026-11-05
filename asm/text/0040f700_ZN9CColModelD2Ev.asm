.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CCollision20RemoveTrianglePlanesEP14CCollisionData:near
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZN14CCollisionData22RemoveCollisionVolumesEv:near
extern _ZdlPv:near
public _ZN9CColModelD2Ev
public loc_40f729
public loc_40f73a
.text segment byte public use32 'CODE'
_ZN9CColModelD2Ev:
push esi
mov esi, ecx
mov al, byte ptr [esi + 029h]
test al, 4
je short loc_40f73a
mov ecx, dword ptr [esi + 02Ch]
test ecx, ecx
je short loc_40f73a
test al, 2
je short loc_40f729
push ecx
call near ptr _ZN10CCollision20RemoveTrianglePlanesEP14CCollisionData
mov eax, dword ptr [esi + 02Ch]
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 8
pop esi
ret
loc_40f729:
call near ptr _ZN14CCollisionData22RemoveCollisionVolumesEv
mov ecx, dword ptr [esi + 02Ch]
push ecx
call near ptr _ZdlPv
add esp, 4
loc_40f73a:
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
