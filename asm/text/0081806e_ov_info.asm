.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_ov_info:byte
public ov_info
.text segment byte public use32 'CODE'
ov_info:
jmp dword ptr ds:[__imp_ov_info]
.text ends
end
