.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetOverlappedResult@16:byte
public GetOverlappedResult
.text segment byte public use32 'CODE'
GetOverlappedResult:
jmp dword ptr ds:[__imp__GetOverlappedResult@16]
.text ends
end
