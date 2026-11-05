.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__SizeofResource@8:byte
public SizeofResource
.text segment byte public use32 'CODE'
SizeofResource:
jmp dword ptr ds:[__imp__SizeofResource@8]
.text ends
end
