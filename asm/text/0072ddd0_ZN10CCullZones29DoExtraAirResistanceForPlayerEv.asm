.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CCullZones19CurrentFlags_PlayerE:byte
public _ZN10CCullZones29DoExtraAirResistanceForPlayerEv
.text segment byte public use32 'CODE'
_ZN10CCullZones29DoExtraAirResistanceForPlayerEv:
mov eax, dword ptr ds:[_ZN10CCullZones19CurrentFlags_PlayerE]
shr eax, 0Eh
and al, 1
ret
db 090h,090h,090h,090h,090h
.text ends
end
