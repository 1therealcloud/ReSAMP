.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetSystemDefaultLCID@0:byte
public GetSystemDefaultLCID
.text segment byte public use32 'CODE'
GetSystemDefaultLCID:
jmp dword ptr ds:[__imp__GetSystemDefaultLCID@0]
.text ends
end
