.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
public _ZN14CCollisionData20RemoveTrianglePlanesEv
public loc_40f6b3
.text segment byte public use32 'CODE'
_ZN14CCollisionData20RemoveTrianglePlanesEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 01Ch]
test eax, eax
je short loc_40f6b3
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_40f6b3:
mov dword ptr [esi + 01Ch], 0
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
