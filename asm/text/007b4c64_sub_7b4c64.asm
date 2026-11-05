.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b4819:near
public sub_7b4c64
.text segment byte public use32 'CODE'
sub_7b4c64:
push 011h
call near ptr sub_7b4819
ret
.text ends
end
