.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_LocalFree:byte
public LocalFree
.text segment byte public use32 'CODE'
LocalFree:
jmp dword ptr ds:[__imp_LocalFree]
.text ends
end
