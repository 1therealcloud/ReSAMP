.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__lstrlenA@4:byte
public lstrlenA
.text segment byte public use32 'CODE'
lstrlenA:
jmp dword ptr ds:[__imp__lstrlenA@4]
.text ends
end
