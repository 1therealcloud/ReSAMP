.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern apCarsToKeep:byte
extern unk_969088:byte
public _ZN8CCarCtrl27ClearInterestingVehicleListEv
.text segment byte public use32 'CODE'
_ZN8CCarCtrl27ClearInterestingVehicleListEv:
xor eax, eax
mov dword ptr ds:[apCarsToKeep], eax
mov dword ptr ds:[unk_969088], eax
ret
db 090h,090h,090h
.text ends
end
