.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetClientRect@8:byte
public GetClientRect
.text segment byte public use32 'CODE'
GetClientRect:
jmp dword ptr ds:[__imp__GetClientRect@8]
.text ends
end
