.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__WaitForSingleObjectEx@12:byte
public WaitForSingleObjectEx
.text segment byte public use32 'CODE'
WaitForSingleObjectEx:
jmp dword ptr ds:[__imp__WaitForSingleObjectEx@12]
.text ends
end
