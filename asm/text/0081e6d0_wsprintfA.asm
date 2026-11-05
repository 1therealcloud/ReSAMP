.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__wsprintfA:byte
public wsprintfA
.text segment byte public use32 'CODE'
wsprintfA:
jmp dword ptr ds:[__imp__wsprintfA]
.text ends
end
