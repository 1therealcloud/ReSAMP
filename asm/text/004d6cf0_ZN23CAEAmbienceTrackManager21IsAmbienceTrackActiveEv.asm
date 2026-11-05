.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN23CAEAmbienceTrackManager21IsAmbienceTrackActiveEv
.text segment byte public use32 'CODE'
_ZN23CAEAmbienceTrackManager21IsAmbienceTrackActiveEv:
cmp dword ptr [ecx + 8], 8
setne al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
