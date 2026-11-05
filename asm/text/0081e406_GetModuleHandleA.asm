.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetModuleHandleA@4:byte
public GetModuleHandleA
.text segment byte public use32 'CODE'
GetModuleHandleA:
jmp dword ptr ds:[__imp__GetModuleHandleA@4]
.text ends
end
