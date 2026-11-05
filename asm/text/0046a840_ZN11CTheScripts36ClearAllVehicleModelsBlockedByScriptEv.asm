.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts28VehicleModelsBlockedByScriptE:byte
public _ZN11CTheScripts36ClearAllVehicleModelsBlockedByScriptEv
.text segment byte public use32 'CODE'
_ZN11CTheScripts36ClearAllVehicleModelsBlockedByScriptEv:
push edi
mov ecx, 014h
or eax, 0FFFFFFFFh
mov edi, offset _ZN11CTheScripts28VehicleModelsBlockedByScriptE
rep stosd
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
