.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__timeGetTime@0:byte
public timeGetTime
.text segment byte public use32 'CODE'
timeGetTime:
jmp dword ptr ds:[__imp__timeGetTime@0]
.text ends
end
