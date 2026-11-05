.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_CreateFileMappingA:byte
public CreateFileMappingA
.text segment byte public use32 'CODE'
CreateFileMappingA:
jmp dword ptr ds:[__imp_CreateFileMappingA]
.text ends
end
