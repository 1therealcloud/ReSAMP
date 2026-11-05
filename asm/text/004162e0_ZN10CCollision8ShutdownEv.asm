.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CCollisionData20RemoveTrianglePlanesEv:near
extern _ZdaPv:near
extern _freeCollisionFilePool:near
extern colLinksSpool:byte
extern unk_96592c:byte
extern unk_96593c:byte
public _ZN10CCollision8ShutdownEv
public loc_4162f0
public loc_4162fb
public loc_416306
.text segment byte public use32 'CODE'
_ZN10CCollision8ShutdownEv:
push esi
mov esi, dword ptr ds:[unk_96593c]
cmp esi, offset unk_96592c
je short loc_416306
nop
loc_4162f0:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_4162fb
call near ptr _ZN14CCollisionData20RemoveTrianglePlanesEv
loc_4162fb:
mov esi, dword ptr [esi + 4]
cmp esi, offset unk_96592c
jne short loc_4162f0
loc_416306:
mov eax, dword ptr ds:[colLinksSpool]
push eax
call near ptr _ZdaPv
add esp, 4
mov dword ptr ds:[colLinksSpool], 0
pop esi
jmp near ptr _freeCollisionFilePool
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
