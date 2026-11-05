.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpMeshSize:near
public _sizeGeometryMesh
.text segment byte public use32 'CODE'
_sizeGeometryMesh:
mov eax, dword ptr [esp + 4]
push eax
mov eax, dword ptr [eax + 054h]
push eax
call near ptr __rpMeshSize
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
