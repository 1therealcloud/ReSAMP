.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__ov_clear:byte
public ov_clear
.text segment byte public use32 'CODE'
ov_clear:
jmp dword ptr ds:[__imp__ov_clear]
.text ends
end
