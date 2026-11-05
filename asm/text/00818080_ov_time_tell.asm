.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_ov_time_tell:byte
public ov_time_tell
.text segment byte public use32 'CODE'
ov_time_tell:
jmp dword ptr ds:[__imp_ov_time_tell]
.text ends
end
