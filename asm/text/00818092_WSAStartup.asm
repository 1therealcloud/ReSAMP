.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_WSAStartup:byte
public WSAStartup
.text segment byte public use32 'CODE'
WSAStartup:
jmp dword ptr ds:[__imp_WSAStartup]
.text ends
end
