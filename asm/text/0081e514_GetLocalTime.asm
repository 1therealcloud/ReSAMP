.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_GetLocalTime:byte
public GetLocalTime
.text segment byte public use32 'CODE'
GetLocalTime:
jmp dword ptr ds:[__imp_GetLocalTime]
.text ends
end
