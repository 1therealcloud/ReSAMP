.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__ov_open_callbacks:byte
public ov_open_callbacks
.text segment byte public use32 'CODE'
ov_open_callbacks:
jmp dword ptr ds:[__imp__ov_open_callbacks]
.text ends
end
