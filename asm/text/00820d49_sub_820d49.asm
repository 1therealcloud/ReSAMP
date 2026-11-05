.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_820d49
.text segment byte public use32 'CODE'
sub_820d49:
xor eax, eax
cmp ecx, dword ptr [edx + 034h]
sete al
ret
.text ends
end
