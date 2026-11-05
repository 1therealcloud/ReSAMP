.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__LoadResource@8:byte
public LoadResource
.text segment byte public use32 'CODE'
LoadResource:
jmp dword ptr ds:[__imp__LoadResource@8]
.text ends
end
