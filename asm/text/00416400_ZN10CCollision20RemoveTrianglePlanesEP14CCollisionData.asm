.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CCollisionData10GetLinkPtrEv:near
extern _ZN14CCollisionData20RemoveTrianglePlanesEv:near
extern _freeColLinks:byte
extern unk_96594c:byte
public _ZN10CCollision20RemoveTrianglePlanesEP14CCollisionData
public loc_41644b
.text segment byte public use32 'CODE'
_ZN10CCollision20RemoveTrianglePlanesEP14CCollisionData:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 01Ch]
test eax, eax
je short loc_41644b
mov ecx, esi
call near ptr _ZN14CCollisionData10GetLinkPtrEv
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr ds:[unk_96594c]
mov dword ptr [eax + 8], ecx
mov edx, dword ptr ds:[unk_96594c]
mov dword ptr [edx + 4], eax
mov dword ptr [eax + 4], offset _freeColLinks
mov ecx, esi
mov dword ptr ds:[unk_96594c], eax
pop esi
jmp near ptr _ZN14CCollisionData20RemoveTrianglePlanesEv
loc_41644b:
pop esi
ret
db 090h,090h,090h
.text ends
end
