.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _BuildMeshGenerateExhaustiveTriStrip:near
public _RpBuildMeshGenerateExhaustiveIgnoreWindingTriStrip
.text segment byte public use32 'CODE'
_RpBuildMeshGenerateExhaustiveIgnoreWindingTriStrip:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
push 0
push eax
push ecx
call near ptr _BuildMeshGenerateExhaustiveTriStrip
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
