.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__htons@4:byte
public htons
.text segment byte public use32 'CODE'
htons:
jmp dword ptr ds:[__imp__htons@4]
.text ends
end
