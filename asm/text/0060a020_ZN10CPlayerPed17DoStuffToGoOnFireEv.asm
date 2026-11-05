.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _ZN7CCamera21ClearPlayerWeaponModeEv:near
public _ZN10CPlayerPed17DoStuffToGoOnFireEv
public loc_60a033
.text segment byte public use32 'CODE'
_ZN10CPlayerPed17DoStuffToGoOnFireEv:
cmp dword ptr [ecx + 0530h], 0Ch
jne short loc_60a033
mov ecx, offset TheCamera
jmp near ptr _ZN7CCamera21ClearPlayerWeaponModeEv
loc_60a033:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
