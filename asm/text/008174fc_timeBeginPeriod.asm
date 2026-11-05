.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_timeBeginPeriod:byte
public timeBeginPeriod
.text segment byte public use32 'CODE'
timeBeginPeriod:
jmp dword ptr ds:[__imp_timeBeginPeriod]
.text ends
end
