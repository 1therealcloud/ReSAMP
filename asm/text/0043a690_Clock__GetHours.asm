.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CClock18ms_nGameClockHoursE:byte
public Clock__GetHours
.text segment byte public use32 'CODE'
Clock__GetHours:
mov al, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
