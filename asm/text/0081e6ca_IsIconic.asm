.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__IsIconic@4:byte
public IsIconic
.text segment byte public use32 'CODE'
IsIconic:
jmp dword ptr ds:[__imp__IsIconic@4]
.text ends
end
