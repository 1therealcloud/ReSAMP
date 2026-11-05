.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CAnimBlendHierarchy_GetAnimSequences
.text segment byte public use32 'CODE'
CAnimBlendHierarchy_GetAnimSequences:
mov eax, dword ptr [ecx + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
