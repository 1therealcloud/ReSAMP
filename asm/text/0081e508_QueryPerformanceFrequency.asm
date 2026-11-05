.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_QueryPerformanceFrequency:byte
public QueryPerformanceFrequency
.text segment byte public use32 'CODE'
QueryPerformanceFrequency:
jmp dword ptr ds:[__imp_QueryPerformanceFrequency]
.text ends
end
