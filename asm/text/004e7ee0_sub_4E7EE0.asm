.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CClock19ms_nGameClockMonthsE:byte
public _sub_4E7EE0
.text segment byte public use32 'CODE'
_sub_4E7EE0:
mov al, byte ptr ds:[_ZN6CClock19ms_nGameClockMonthsE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
