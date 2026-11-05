.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__CreateFileW@28:byte
public CreateFileW
.text segment byte public use32 'CODE'
CreateFileW:
jmp dword ptr ds:[__imp__CreateFileW@28]
.text ends
end
