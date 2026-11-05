.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_QueryPerformanceCounter:byte
public QueryPerformanceCounter
.text segment byte public use32 'CODE'
QueryPerformanceCounter:
jmp dword ptr ds:[__imp_QueryPerformanceCounter]
.text ends
end
