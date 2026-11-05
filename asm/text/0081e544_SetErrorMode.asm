.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_SetErrorMode:byte
public SetErrorMode
.text segment byte public use32 'CODE'
SetErrorMode:
jmp dword ptr ds:[__imp_SetErrorMode]
.text ends
end
