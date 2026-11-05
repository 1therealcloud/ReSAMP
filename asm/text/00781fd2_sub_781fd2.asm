.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781ed0:near
extern unk_87ae80:byte
public sub_781fd2
.text segment byte public use32 'CODE'
sub_781fd2:
mov dword ptr [ecx], offset unk_87ae80
jmp near ptr sub_781ed0
.text ends
end
