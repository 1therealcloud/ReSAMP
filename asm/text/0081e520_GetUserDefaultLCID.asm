.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetUserDefaultLCID@0:byte
public GetUserDefaultLCID
.text segment byte public use32 'CODE'
GetUserDefaultLCID:
jmp dword ptr ds:[__imp__GetUserDefaultLCID@0]
.text ends
end
