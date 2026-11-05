.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rpSkinGetMeshBoneRLECount
.text segment byte public use32 'CODE'
__rpSkinGetMeshBoneRLECount:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 034h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
