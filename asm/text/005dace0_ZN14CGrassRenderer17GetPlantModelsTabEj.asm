.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c03970:byte
public _ZN14CGrassRenderer17GetPlantModelsTabEj
public loc_5dacec
.text segment byte public use32 'CODE'
_ZN14CGrassRenderer17GetPlantModelsTabEj:
mov eax, dword ptr [esp + 4]
cmp eax, 4
jb short loc_5dacec
xor eax, eax
ret
loc_5dacec:
mov eax, dword ptr [eax*4 + unk_c03970]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
