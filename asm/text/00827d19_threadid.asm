.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetCurrentThreadId@0:byte
public ___threadid
.text segment byte public use32 'CODE'
___threadid:
jmp dword ptr ds:[__imp__GetCurrentThreadId@0]
.text ends
end
