.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__timeEndPeriod@4:byte
public timeEndPeriod
.text segment byte public use32 'CODE'
timeEndPeriod:
jmp dword ptr ds:[__imp__timeEndPeriod@4]
.text ends
end
