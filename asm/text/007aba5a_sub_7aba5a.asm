.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7ad12b:near
extern unk_881b00:byte
public sub_7aba5a
.text segment byte public use32 'CODE'
sub_7aba5a:
mov dword ptr [ecx], offset unk_881b00
jmp near ptr sub_7ad12b
.text ends
end
