.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetKeyState@4:byte
public GetKeyState
.text segment byte public use32 'CODE'
GetKeyState:
jmp dword ptr ds:[__imp__GetKeyState@4]
.text ends
end
