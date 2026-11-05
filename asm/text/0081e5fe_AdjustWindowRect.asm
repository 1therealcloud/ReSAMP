.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__AdjustWindowRect@12:byte
public AdjustWindowRect
.text segment byte public use32 'CODE'
AdjustWindowRect:
jmp dword ptr ds:[__imp__AdjustWindowRect@12]
.text ends
end
