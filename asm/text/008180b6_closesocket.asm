.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__closesocket@4:byte
public closesocket
.text segment byte public use32 'CODE'
closesocket:
jmp dword ptr ds:[__imp__closesocket@4]
.text ends
end
