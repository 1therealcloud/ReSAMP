.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_823db1:near
extern unk_8e2c30:byte
public sub_823ed6
.text segment byte public use32 'CODE'
sub_823ed6:
push 1
call near ptr sub_823db1
pop ecx
ret
mov eax, offset unk_8e2c30
ret
.text ends
end
