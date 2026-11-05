.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _TriStripMeshGenerate:near
public _RpBuildMeshGeneratePreprocessTriStrip
.text segment byte public use32 'CODE'
_RpBuildMeshGeneratePreprocessTriStrip:
mov eax, dword ptr [esp + 4]
push 1
push 1
push eax
call near ptr _TriStripMeshGenerate
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
