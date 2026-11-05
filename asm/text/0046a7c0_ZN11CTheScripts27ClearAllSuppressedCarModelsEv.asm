.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts23SuppressedVehicleModelsE:byte
public _ZN11CTheScripts27ClearAllSuppressedCarModelsEv
.text segment byte public use32 'CODE'
_ZN11CTheScripts27ClearAllSuppressedCarModelsEv:
push edi
mov ecx, 028h
or eax, 0FFFFFFFFh
mov edi, offset _ZN11CTheScripts23SuppressedVehicleModelsE
rep stosd
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
