.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_822e2f:near
extern unk_887eac:byte
public sub_822efa
.text segment byte public use32 'CODE'
sub_822efa:
mov dword ptr [ecx], offset unk_887eac
jmp near ptr sub_822e2f
.text ends
end
