.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__socket@12:byte
public socket
.text segment byte public use32 'CODE'
socket:
jmp dword ptr ds:[__imp__socket@12]
.text ends
end
