.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__RegisterClassA@4:byte
public RegisterClassA
.text segment byte public use32 'CODE'
RegisterClassA:
jmp dword ptr ds:[__imp__RegisterClassA@4]
.text ends
end
