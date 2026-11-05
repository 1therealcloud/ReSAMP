.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_GetOverlappedResult:byte
public GetOverlappedResult
.text segment byte public use32 'CODE'
GetOverlappedResult:
jmp dword ptr ds:[__imp_GetOverlappedResult]
.text ends
end
