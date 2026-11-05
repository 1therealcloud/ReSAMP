.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_GetWindowLongA:byte
public GetWindowLongA
.text segment byte public use32 'CODE'
GetWindowLongA:
jmp dword ptr ds:[__imp_GetWindowLongA]
.text ends
end
