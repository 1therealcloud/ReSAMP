.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__SetErrorMode@4:byte
public SetErrorMode
.text segment byte public use32 'CODE'
SetErrorMode:
jmp dword ptr ds:[__imp__SetErrorMode@4]
.text ends
end
