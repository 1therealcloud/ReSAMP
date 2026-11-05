.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetSystemInfo@4:byte
public GetSystemInfo
.text segment byte public use32 'CODE'
GetSystemInfo:
jmp dword ptr ds:[__imp__GetSystemInfo@4]
.text ends
end
