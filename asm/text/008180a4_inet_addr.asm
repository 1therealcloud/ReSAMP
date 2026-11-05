.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__inet_addr@4:byte
public inet_addr
.text segment byte public use32 'CODE'
inet_addr:
jmp dword ptr ds:[__imp__inet_addr@4]
.text ends
end
