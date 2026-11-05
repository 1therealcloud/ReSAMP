.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__SetLastError@4:byte
public SetLastError
.text segment byte public use32 'CODE'
SetLastError:
jmp dword ptr ds:[__imp__SetLastError@4]
.text ends
end
