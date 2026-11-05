.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetMenu@4:byte
public GetMenu
.text segment byte public use32 'CODE'
GetMenu:
jmp dword ptr ds:[__imp__GetMenu@4]
.text ends
end
