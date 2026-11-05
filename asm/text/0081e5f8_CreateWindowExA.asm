.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__CreateWindowExA@48:byte
public CreateWindowExA
.text segment byte public use32 'CODE'
CreateWindowExA:
jmp dword ptr ds:[__imp__CreateWindowExA@48]
.text ends
end
