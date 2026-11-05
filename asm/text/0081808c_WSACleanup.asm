.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__WSACleanup@0:byte
public WSACleanup
.text segment byte public use32 'CODE'
WSACleanup:
jmp dword ptr ds:[__imp__WSACleanup@0]
.text ends
end
