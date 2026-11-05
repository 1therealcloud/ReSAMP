.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__DestroyWindow@4:byte
public DestroyWindow
.text segment byte public use32 'CODE'
DestroyWindow:
jmp dword ptr ds:[__imp__DestroyWindow@4]
.text ends
end
