.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__SetWindowLongA@12:byte
public SetWindowLongA
.text segment byte public use32 'CODE'
SetWindowLongA:
jmp dword ptr ds:[__imp__SetWindowLongA@12]
.text ends
end
