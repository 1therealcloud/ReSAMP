.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__LocalFree@4:byte
public LocalFree
.text segment byte public use32 'CODE'
LocalFree:
jmp dword ptr ds:[__imp__LocalFree@4]
.text ends
end
