.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__AdjustWindowRectEx@16:byte
public AdjustWindowRectEx
.text segment byte public use32 'CODE'
AdjustWindowRectEx:
jmp dword ptr ds:[__imp__AdjustWindowRectEx@16]
.text ends
end
