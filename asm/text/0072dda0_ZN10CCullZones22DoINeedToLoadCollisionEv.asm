.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CCullZones19CurrentFlags_PlayerE:byte
public _ZN10CCullZones22DoINeedToLoadCollisionEv
.text segment byte public use32 'CODE'
_ZN10CCullZones22DoINeedToLoadCollisionEv:
mov al, byte ptr ds:[_ZN10CCullZones19CurrentFlags_PlayerE]
shr al, 6
and al, 1
ret
db 090h,090h,090h,090h,090h
.text ends
end
