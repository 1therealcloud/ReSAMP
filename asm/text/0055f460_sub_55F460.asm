.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CClock20ms_nGameClockSecondsE:byte
public _sub_55F460
.text segment byte public use32 'CODE'
_sub_55F460:
mov al, byte ptr ds:[_ZN6CClock20ms_nGameClockSecondsE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
