.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_GetKeyState:byte
public GetKeyState
.text segment byte public use32 'CODE'
GetKeyState:
jmp dword ptr ds:[__imp_GetKeyState]
.text ends
end
