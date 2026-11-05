.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_SetCapture:byte
public SetCapture
.text segment byte public use32 'CODE'
SetCapture:
jmp dword ptr ds:[__imp_SetCapture]
.text ends
end
