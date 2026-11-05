.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CCollision23CalculateTrianglePlanesEP14CCollisionData:near
public _ZN10CCollision23CalculateTrianglePlanesEP9CColModel
public loc_418594
.text segment byte public use32 'CODE'
_ZN10CCollision23CalculateTrianglePlanesEP9CColModel:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 02Ch]
test eax, eax
je short loc_418594
mov dword ptr [esp + 4], eax
jmp near ptr _ZN10CCollision23CalculateTrianglePlanesEP14CCollisionData
loc_418594:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
