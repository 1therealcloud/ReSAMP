.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_887e80:byte
public sub_822d97
.text segment byte public use32 'CODE'
sub_822d97:
mov eax, ecx
and dword ptr [eax + 4], 0
and dword ptr [eax + 8], 0
mov dword ptr [eax], offset unk_887e80
ret
.text ends
end
