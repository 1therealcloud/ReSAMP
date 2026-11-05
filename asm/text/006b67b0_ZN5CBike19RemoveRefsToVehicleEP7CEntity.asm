.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN5CBike19RemoveRefsToVehicleEP7CEntity
public loc_6b67c0
public loc_6b67ca
.text segment byte public use32 'CODE'
_ZN5CBike19RemoveRefsToVehicleEP7CEntity:
mov edx, dword ptr [esp + 4]
lea eax, [ecx + 07C0h]
mov ecx, 4
nop
loc_6b67c0:
cmp dword ptr [eax], edx
jne short loc_6b67ca
mov dword ptr [eax], 0
loc_6b67ca:
add eax, 4
dec ecx
jne short loc_6b67c0
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
