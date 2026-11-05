.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN20CAERadioTrackManager23SetRadioAutoRetuneOnOffEh
.text segment byte public use32 'CODE'
_ZN20CAERadioTrackManager23SetRadioAutoRetuneOnOffEh:
mov al, byte ptr [esp + 4]
mov byte ptr [ecx + 7], al
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
