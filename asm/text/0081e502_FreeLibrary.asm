.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__FreeLibrary@4:byte
public FreeLibrary
.text segment byte public use32 'CODE'
FreeLibrary:
jmp dword ptr ds:[__imp__FreeLibrary@4]
.text ends
end
