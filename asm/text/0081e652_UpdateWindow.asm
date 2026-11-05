.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__UpdateWindow@4:byte
public UpdateWindow
.text segment byte public use32 'CODE'
UpdateWindow:
jmp dword ptr ds:[__imp__UpdateWindow@4]
.text ends
end
