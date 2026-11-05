.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_PostQuitMessage:byte
public PostQuitMessage
.text segment byte public use32 'CODE'
PostQuitMessage:
jmp dword ptr ds:[__imp_PostQuitMessage]
.text ends
end
