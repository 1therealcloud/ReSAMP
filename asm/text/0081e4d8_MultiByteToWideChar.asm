.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_MultiByteToWideChar:byte
public MultiByteToWideChar
.text segment byte public use32 'CODE'
MultiByteToWideChar:
jmp dword ptr ds:[__imp_MultiByteToWideChar]
.text ends
end
