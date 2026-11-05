.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__connect@12:byte
public connect
.text segment byte public use32 'CODE'
connect:
jmp dword ptr ds:[__imp__connect@12]
.text ends
end
