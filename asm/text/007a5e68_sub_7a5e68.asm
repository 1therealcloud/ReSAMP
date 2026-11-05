.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7ad12b:near
extern unk_881678:byte
public sub_7a5e68
.text segment byte public use32 'CODE'
sub_7a5e68:
mov dword ptr [ecx], offset unk_881678
jmp near ptr sub_7ad12b
.text ends
end
