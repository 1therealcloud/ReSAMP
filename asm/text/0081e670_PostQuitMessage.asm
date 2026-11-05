.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__PostQuitMessage@4:byte
public PostQuitMessage
.text segment byte public use32 'CODE'
PostQuitMessage:
jmp dword ptr ds:[__imp__PostQuitMessage@4]
.text ends
end
