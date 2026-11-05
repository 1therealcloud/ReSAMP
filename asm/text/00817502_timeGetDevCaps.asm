.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__timeGetDevCaps@8:byte
public timeGetDevCaps
.text segment byte public use32 'CODE'
timeGetDevCaps:
jmp dword ptr ds:[__imp__timeGetDevCaps@8]
.text ends
end
