.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__MessageBoxA@16:byte
public MessageBoxA
.text segment byte public use32 'CODE'
MessageBoxA:
jmp dword ptr ds:[__imp__MessageBoxA@16]
.text ends
end
