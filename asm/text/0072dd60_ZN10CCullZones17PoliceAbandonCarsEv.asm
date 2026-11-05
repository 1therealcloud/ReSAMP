.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CCullZones19CurrentFlags_PlayerE:byte
public _ZN10CCullZones17PoliceAbandonCarsEv
.text segment byte public use32 'CODE'
_ZN10CCullZones17PoliceAbandonCarsEv:
mov eax, dword ptr ds:[_ZN10CCullZones19CurrentFlags_PlayerE]
shr eax, 8
and al, 1
ret
db 090h,090h,090h,090h,090h
.text ends
end
