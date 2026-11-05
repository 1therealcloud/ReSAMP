.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__recv@16:byte
public recv
.text segment byte public use32 'CODE'
recv:
jmp dword ptr ds:[__imp__recv@16]
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
