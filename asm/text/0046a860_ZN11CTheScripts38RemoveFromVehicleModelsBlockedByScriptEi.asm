.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts28VehicleModelsBlockedByScriptE:byte
public _ZN11CTheScripts38RemoveFromVehicleModelsBlockedByScriptEi
public loc_46a870
public loc_46a87a
.text segment byte public use32 'CODE'
_ZN11CTheScripts38RemoveFromVehicleModelsBlockedByScriptEi:
mov edx, dword ptr [esp + 4]
mov eax, offset _ZN11CTheScripts28VehicleModelsBlockedByScriptE
mov ecx, 014h
mov edi, edi
loc_46a870:
cmp dword ptr [eax], edx
jne short loc_46a87a
mov dword ptr [eax], 0FFFFFFFFh
loc_46a87a:
add eax, 4
dec ecx
jne short loc_46a870
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
