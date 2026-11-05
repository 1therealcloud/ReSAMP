.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts23SuppressedVehicleModelsE:byte
public _ZN11CTheScripts33RemoveFromSuppressedCarModelArrayEi
public loc_46a7f0
public loc_46a7fa
.text segment byte public use32 'CODE'
_ZN11CTheScripts33RemoveFromSuppressedCarModelArrayEi:
mov edx, dword ptr [esp + 4]
mov eax, offset _ZN11CTheScripts23SuppressedVehicleModelsE
mov ecx, 028h
mov edi, edi
loc_46a7f0:
cmp dword ptr [eax], edx
jne short loc_46a7fa
mov dword ptr [eax], 0FFFFFFFFh
loc_46a7fa:
add eax, 4
dec ecx
jne short loc_46a7f0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
