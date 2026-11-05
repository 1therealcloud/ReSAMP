.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__WaitForSingleObject@8:byte
public WaitForSingleObject
.text segment byte public use32 'CODE'
WaitForSingleObject:
jmp dword ptr ds:[__imp__WaitForSingleObject@8]
.text ends
end
