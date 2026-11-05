.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__SendMessageA@16:byte
public SendMessageA
.text segment byte public use32 'CODE'
SendMessageA:
jmp dword ptr ds:[__imp__SendMessageA@16]
.text ends
end
