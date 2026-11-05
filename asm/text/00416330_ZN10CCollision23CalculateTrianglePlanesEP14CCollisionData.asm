.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CCollisionData10GetLinkPtrEv:near
extern _ZN14CCollisionData20RemoveTrianglePlanesEv:near
extern _freeColLinks:byte
extern dummy_40F6C0:near
extern freeCollinksList:byte
extern sub_40f590:near
extern sub_4161f0:near
extern unk_96592c:byte
extern unk_96593c:byte
extern unk_96594c:byte
public _ZN10CCollision23CalculateTrianglePlanesEP14CCollisionData
public loc_416380
public loc_4163e4
public loc_4163f4
.text segment byte public use32 'CODE'
_ZN10CCollision23CalculateTrianglePlanesEP14CCollisionData:
push edi
mov edi, dword ptr [esp + 8]
cmp word ptr [edi + 4], 0
je near ptr loc_4163f4
mov eax, dword ptr [edi + 01Ch]
test eax, eax
je short loc_416380
mov ecx, edi
call near ptr _ZN14CCollisionData10GetLinkPtrEv
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr ds:[freeCollinksList]
mov dword ptr [eax + 8], ecx
mov edx, dword ptr ds:[freeCollinksList]
mov dword ptr [edx + 4], eax
mov dword ptr [eax + 4], offset unk_96592c
mov dword ptr ds:[freeCollinksList], eax
pop edi
ret
loc_416380:
push esi
lea eax, [esp + 0Ch]
push eax
mov ecx, offset unk_96592c
call near ptr sub_4161f0
mov esi, eax
test esi, esi
jne short loc_4163e4
mov esi, dword ptr ds:[unk_96593c]
mov ecx, dword ptr [esi]
call near ptr _ZN14CCollisionData20RemoveTrianglePlanesEv
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [esi + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi + 8]
mov dword ptr [eax + 8], ecx
mov edx, dword ptr ds:[unk_96594c]
mov dword ptr [esi + 8], edx
mov eax, dword ptr ds:[unk_96594c]
lea ecx, [esp + 0Ch]
mov dword ptr [eax + 4], esi
push ecx
mov dword ptr [esi + 4], offset _freeColLinks
mov ecx, offset unk_96592c
mov dword ptr ds:[unk_96594c], esi
call near ptr sub_4161f0
mov esi, eax
loc_4163e4:
mov ecx, edi
call near ptr sub_40f590
push esi
mov ecx, edi
call near ptr dummy_40F6C0
pop esi
loc_4163f4:
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
