.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c03970:byte
public _ZN14CGrassRenderer17SetPlantModelsTabEjPP8RpAtomic
public loc_5daccc
.text segment byte public use32 'CODE'
_ZN14CGrassRenderer17SetPlantModelsTabEjPP8RpAtomic:
mov eax, dword ptr [esp + 4]
cmp eax, 4
jb short loc_5daccc
xor al, al
ret
loc_5daccc:
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax*4 + unk_c03970], ecx
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
