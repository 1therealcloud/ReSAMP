.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CModelBase__clear_0
.text segment byte public use32 'CODE'
CModelBase__clear_0:
mov eax, dword ptr [ecx]
jmp dword ptr [eax + 01Ch]
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
