.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_ClientToScreen:byte
public ClientToScreen
.text segment byte public use32 'CODE'
ClientToScreen:
jmp dword ptr ds:[__imp_ClientToScreen]
.text ends
end
