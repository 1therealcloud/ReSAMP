.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__ov_time_seek:byte
public ov_time_seek
.text segment byte public use32 'CODE'
ov_time_seek:
jmp dword ptr ds:[__imp__ov_time_seek]
.text ends
end
