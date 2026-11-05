.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_SetFilePointer:byte
public SetFilePointer
.text segment byte public use32 'CODE'
SetFilePointer:
jmp dword ptr ds:[__imp_SetFilePointer]
.text ends
end
