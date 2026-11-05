.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__CoCreateInstance@20:byte
public CoCreateInstance
.text segment byte public use32 'CODE'
CoCreateInstance:
jmp dword ptr ds:[__imp__CoCreateInstance@20]
.text ends
end
