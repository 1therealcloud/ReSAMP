.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN17CVehicleModelInfo18HasAlphaMaterialCBEP10RpMaterialPv
public loc_4c77d3
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo18HasAlphaMaterialCBEP10RpMaterialPv:
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax + 7], 0FFh
je short loc_4c77d3
mov eax, dword ptr [esp + 8]
mov byte ptr [eax], 1
xor eax, eax
loc_4c77d3:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
