.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_AdjustWindowRectEx:byte
public AdjustWindowRectEx
.text segment byte public use32 'CODE'
AdjustWindowRectEx:
jmp dword ptr ds:[__imp_AdjustWindowRectEx]
.text ends
end
