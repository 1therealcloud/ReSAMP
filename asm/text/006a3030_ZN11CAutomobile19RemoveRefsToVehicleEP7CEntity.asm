.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN11CAutomobile19RemoveRefsToVehicleEP7CEntity
public loc_6a3040
public loc_6a304a
.text segment byte public use32 'CODE'
_ZN11CAutomobile19RemoveRefsToVehicleEP7CEntity:
mov edx, dword ptr [esp + 4]
lea eax, [ecx + 08E8h]
mov ecx, 4
nop
loc_6a3040:
cmp dword ptr [eax], edx
jne short loc_6a304a
mov dword ptr [eax], 0
loc_6a304a:
add eax, 4
dec ecx
jne short loc_6a3040
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
