.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_822e2f:near
extern unk_887ea0:byte
public sub_822e83
.text segment byte public use32 'CODE'
sub_822e83:
mov dword ptr [ecx], offset unk_887ea0
jmp near ptr sub_822e2f
.text ends
end
