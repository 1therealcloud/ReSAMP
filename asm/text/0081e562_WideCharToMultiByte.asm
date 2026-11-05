.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__WideCharToMultiByte@32:byte
public WideCharToMultiByte
.text segment byte public use32 'CODE'
WideCharToMultiByte:
jmp dword ptr ds:[__imp__WideCharToMultiByte@32]
.text ends
end
