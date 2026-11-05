.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__CoInitialize@4:byte
public CoInitialize
.text segment byte public use32 'CODE'
CoInitialize:
jmp dword ptr ds:[__imp__CoInitialize@4]
.text ends
end
