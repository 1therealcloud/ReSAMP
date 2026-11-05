.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetWindowPlacement@8:byte
public GetWindowPlacement
.text segment byte public use32 'CODE'
GetWindowPlacement:
jmp dword ptr ds:[__imp__GetWindowPlacement@8]
.text ends
end
