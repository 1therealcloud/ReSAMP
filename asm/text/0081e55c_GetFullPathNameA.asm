.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_GetFullPathNameA:byte
public GetFullPathNameA
.text segment byte public use32 'CODE'
GetFullPathNameA:
jmp dword ptr ds:[__imp_GetFullPathNameA]
.text ends
end
