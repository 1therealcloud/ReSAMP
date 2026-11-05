.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetThreadPriority@4:byte
public GetThreadPriority
.text segment byte public use32 'CODE'
GetThreadPriority:
jmp dword ptr ds:[__imp__GetThreadPriority@4]
.text ends
end
