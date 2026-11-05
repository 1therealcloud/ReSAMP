.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_SetLastError:byte
public SetLastError
.text segment byte public use32 'CODE'
SetLastError:
jmp dword ptr ds:[__imp_SetLastError]
.text ends
end
