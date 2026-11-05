.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__WSAGetLastError@0:byte
public WSAGetLastError
.text segment byte public use32 'CODE'
WSAGetLastError:
jmp dword ptr ds:[__imp__WSAGetLastError@0]
.text ends
end
