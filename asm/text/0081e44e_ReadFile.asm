.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__ReadFile@20:byte
public ReadFile
.text segment byte public use32 'CODE'
ReadFile:
jmp dword ptr ds:[__imp__ReadFile@20]
.text ends
end
