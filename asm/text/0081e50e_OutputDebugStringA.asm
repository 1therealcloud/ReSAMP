.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__OutputDebugStringA@4:byte
public OutputDebugStringA
.text segment byte public use32 'CODE'
OutputDebugStringA:
jmp dword ptr ds:[__imp__OutputDebugStringA@4]
.text ends
end
