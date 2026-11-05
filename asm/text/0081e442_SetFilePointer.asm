.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__SetFilePointer@16:byte
public SetFilePointer
.text segment byte public use32 'CODE'
SetFilePointer:
jmp dword ptr ds:[__imp__SetFilePointer@16]
.text ends
end
