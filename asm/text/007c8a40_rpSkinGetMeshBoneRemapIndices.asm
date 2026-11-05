.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rpSkinGetMeshBoneRemapIndices
.text segment byte public use32 'CODE'
__rpSkinGetMeshBoneRemapIndices:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 030h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
