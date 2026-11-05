.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_822e2f:near
extern unk_887da8:byte
public sub_8212ae
.text segment byte public use32 'CODE'
sub_8212ae:
mov dword ptr [ecx], offset unk_887da8
jmp near ptr sub_822e2f
.text ends
end
