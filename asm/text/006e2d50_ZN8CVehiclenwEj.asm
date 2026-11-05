.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CPoolI8CVehicle5CHeliE3NewEv:near
extern _ZN6CPools15ms_pVehiclePoolE:byte
public _ZN8CVehiclenwEj
.text segment byte public use32 'CODE'
_ZN8CVehiclenwEj:
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
jmp near ptr _ZN5CPoolI8CVehicle5CHeliE3NewEv
db 090h,090h,090h,090h,090h
.text ends
end
