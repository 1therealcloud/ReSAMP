.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN23CAEAmbienceTrackManager21IsAmbienceRadioActiveEv
.text segment byte public use32 'CODE'
_ZN23CAEAmbienceTrackManager21IsAmbienceRadioActiveEv:
mov al, byte ptr [ecx + 3]
test al, al
setge al
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
