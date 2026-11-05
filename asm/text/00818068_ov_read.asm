.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_ov_read:byte
public ov_read
.text segment byte public use32 'CODE'
ov_read:
jmp dword ptr ds:[__imp_ov_read]
.text ends
end
