.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__SetCapture@4:byte
public SetCapture
.text segment byte public use32 'CODE'
SetCapture:
jmp dword ptr ds:[__imp__SetCapture@4]
.text ends
end
