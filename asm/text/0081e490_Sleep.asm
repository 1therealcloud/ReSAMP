.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__Sleep@4:byte
public Sleep
.text segment byte public use32 'CODE'
Sleep:
jmp dword ptr ds:[__imp__Sleep@4]
.text ends
end
