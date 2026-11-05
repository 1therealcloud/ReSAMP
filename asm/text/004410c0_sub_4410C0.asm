.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CClock20ms_nGameClockMinutesE:byte
public _sub_4410C0
.text segment byte public use32 'CODE'
_sub_4410C0:
mov al, byte ptr ds:[_ZN6CClock20ms_nGameClockMinutesE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
