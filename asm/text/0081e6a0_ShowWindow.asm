.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__ShowWindow@8:byte
public ShowWindow
.text segment byte public use32 'CODE'
ShowWindow:
jmp dword ptr ds:[__imp__ShowWindow@8]
.text ends
end
