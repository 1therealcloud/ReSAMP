.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z33forceLinearFilteringMatTexturesCBP10RpMaterialPv
public loc_734d71
.text segment byte public use32 'CODE'
_Z33forceLinearFilteringMatTexturesCBP10RpMaterialPv:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax]
test ecx, ecx
je short loc_734d71
mov dl, byte ptr [esp + 8]
mov byte ptr [ecx + 050h], dl
loc_734d71:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
