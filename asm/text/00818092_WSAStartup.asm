.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__WSAStartup@8:byte
public WSAStartup
.text segment byte public use32 'CODE'
WSAStartup:
jmp dword ptr ds:[__imp__WSAStartup@8]
.text ends
end
