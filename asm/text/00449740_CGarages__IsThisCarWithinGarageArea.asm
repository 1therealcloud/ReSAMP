.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CGarage24IsEntityEntirelyInside3DEP7CEntityf:near
extern _ZN8CGarages8aGaragesE:byte
public CGarages__IsThisCarWithinGarageArea
.text segment byte public use32 'CODE'
CGarages__IsThisCarWithinGarageArea:
movsx ecx, word ptr [esp + 4]
mov eax, dword ptr [esp + 8]
imul ecx, ecx, 0D8h
push 0
push eax
add ecx, offset _ZN8CGarages8aGaragesE
call near ptr _ZN7CGarage24IsEntityEntirelyInside3DEP7CEntityf
ret
db 090h,090h
.text ends
end
