.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_DestroyWindow:byte
public DestroyWindow
.text segment byte public use32 'CODE'
DestroyWindow:
jmp dword ptr ds:[__imp_DestroyWindow]
.text ends
end
