.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__SetWindowTextA@8:byte
public SetWindowTextA
.text segment byte public use32 'CODE'
SetWindowTextA:
jmp dword ptr ds:[__imp__SetWindowTextA@8]
.text ends
end
