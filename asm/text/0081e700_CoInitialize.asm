.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_CoInitialize:byte
public CoInitialize
.text segment byte public use32 'CODE'
CoInitialize:
jmp dword ptr ds:[__imp_CoInitialize]
.text ends
end
