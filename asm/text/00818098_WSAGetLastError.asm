.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_WSAGetLastError:byte
public WSAGetLastError
.text segment byte public use32 'CODE'
WSAGetLastError:
jmp dword ptr ds:[__imp_WSAGetLastError]
.text ends
end
