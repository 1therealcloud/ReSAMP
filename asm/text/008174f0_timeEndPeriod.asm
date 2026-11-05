.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_timeEndPeriod:byte
public timeEndPeriod
.text segment byte public use32 'CODE'
timeEndPeriod:
jmp dword ptr ds:[__imp_timeEndPeriod]
.text ends
end
