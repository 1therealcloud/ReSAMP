.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_OutputDebugStringA:byte
public OutputDebugStringA
.text segment byte public use32 'CODE'
OutputDebugStringA:
jmp dword ptr ds:[__imp_OutputDebugStringA]
.text ends
end
