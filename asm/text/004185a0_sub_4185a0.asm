.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CCollision20RemoveTrianglePlanesEP14CCollisionData:near
public sub_4185a0
public loc_4185b4
.text segment byte public use32 'CODE'
sub_4185a0:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 02Ch]
test eax, eax
je short loc_4185b4
mov dword ptr [esp + 4], eax
jmp near ptr _ZN10CCollision20RemoveTrianglePlanesEP14CCollisionData
loc_4185b4:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
