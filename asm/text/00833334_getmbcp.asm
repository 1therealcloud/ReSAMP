.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9c088:byte
extern unk_c9c1a4:byte
public __getmbcp
.text segment byte public use32 'CODE'
__getmbcp:
mov eax, dword ptr ds:[unk_c9c088]
neg eax
sbb eax, eax
and eax, dword ptr ds:[unk_c9c1a4]
ret
.text ends
end
