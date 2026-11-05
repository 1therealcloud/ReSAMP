.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_WideCharToMultiByte:byte
public WideCharToMultiByte
.text segment byte public use32 'CODE'
WideCharToMultiByte:
jmp dword ptr ds:[__imp_WideCharToMultiByte]
.text ends
end
