.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__MultiByteToWideChar@24:byte
public MultiByteToWideChar
.text segment byte public use32 'CODE'
MultiByteToWideChar:
jmp dword ptr ds:[__imp__MultiByteToWideChar@24]
.text ends
end
