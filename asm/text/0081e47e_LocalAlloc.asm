.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__LocalAlloc@8:byte
public LocalAlloc
.text segment byte public use32 'CODE'
LocalAlloc:
jmp dword ptr ds:[__imp__LocalAlloc@8]
.text ends
end
