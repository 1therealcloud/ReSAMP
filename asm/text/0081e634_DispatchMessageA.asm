.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__DispatchMessageA@4:byte
public DispatchMessageA
.text segment byte public use32 'CODE'
DispatchMessageA:
jmp dword ptr ds:[__imp__DispatchMessageA@4]
.text ends
end
