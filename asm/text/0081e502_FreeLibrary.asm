.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_FreeLibrary:byte
public FreeLibrary
.text segment byte public use32 'CODE'
FreeLibrary:
jmp dword ptr ds:[__imp_FreeLibrary]
.text ends
end
