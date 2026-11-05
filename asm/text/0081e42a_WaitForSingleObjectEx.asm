.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_WaitForSingleObjectEx:byte
public WaitForSingleObjectEx
.text segment byte public use32 'CODE'
WaitForSingleObjectEx:
jmp dword ptr ds:[__imp_WaitForSingleObjectEx]
.text ends
end
