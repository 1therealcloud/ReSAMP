.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b4819:near
public sub_7b4d0e
.text segment byte public use32 'CODE'
sub_7b4d0e:
push 010h
call near ptr sub_7b4819
ret
.text ends
end
