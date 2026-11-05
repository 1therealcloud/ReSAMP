.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_SystemParametersInfoA:byte
public SystemParametersInfoA
.text segment byte public use32 'CODE'
SystemParametersInfoA:
jmp dword ptr ds:[__imp_SystemParametersInfoA]
.text ends
end
