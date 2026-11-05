.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpMeshWrite:near
public _writeGeometryMesh
.text segment byte public use32 'CODE'
_writeGeometryMesh:
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 4]
lea ecx, [eax + 020h]
push ecx
push edx
push eax
mov eax, dword ptr [eax + 054h]
push eax
call near ptr __rpMeshWrite
add esp, 010h
ret
db 090h,090h,090h,090h,090h
.text ends
end
