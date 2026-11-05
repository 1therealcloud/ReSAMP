.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__TranslateMessage@4:byte
public TranslateMessage
.text segment byte public use32 'CODE'
TranslateMessage:
jmp dword ptr ds:[__imp__TranslateMessage@4]
.text ends
end
