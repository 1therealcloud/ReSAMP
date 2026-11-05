.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetModuleFileNameA@12:byte
public GetModuleFileNameA
.text segment byte public use32 'CODE'
GetModuleFileNameA:
jmp dword ptr ds:[__imp__GetModuleFileNameA@12]
.text ends
end
