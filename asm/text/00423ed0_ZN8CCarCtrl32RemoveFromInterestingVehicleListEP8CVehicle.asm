.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern apCarsToKeep:byte
public _ZN8CCarCtrl32RemoveFromInterestingVehicleListEP8CVehicle
public loc_423ee0
public loc_423eea
.text segment byte public use32 'CODE'
_ZN8CCarCtrl32RemoveFromInterestingVehicleListEP8CVehicle:
mov edx, dword ptr [esp + 4]
mov eax, offset apCarsToKeep
mov ecx, 2
mov edi, edi
loc_423ee0:
cmp dword ptr [eax], edx
jne short loc_423eea
mov dword ptr [eax], 0
loc_423eea:
add eax, 4
dec ecx
jne short loc_423ee0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
