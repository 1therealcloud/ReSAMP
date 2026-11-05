.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_CreateFileW:byte
public CreateFileW
.text segment byte public use32 'CODE'
CreateFileW:
jmp dword ptr ds:[__imp_CreateFileW]
.text ends
end
