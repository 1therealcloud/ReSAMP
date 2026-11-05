.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_780e74:near
extern unk_87addc:byte
public sub_780eea
.text segment byte public use32 'CODE'
sub_780eea:
call near ptr sub_780e74
mov dword ptr [ecx], offset unk_87addc
mov eax, ecx
ret
.text ends
end
