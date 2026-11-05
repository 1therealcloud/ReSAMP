.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_AdjustWindowRect:byte
public AdjustWindowRect
.text segment byte public use32 'CODE'
AdjustWindowRect:
jmp dword ptr ds:[__imp_AdjustWindowRect]
.text ends
end
