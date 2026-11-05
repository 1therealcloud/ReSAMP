.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __unlock:near
public sub_82e995
.text segment byte public use32 'CODE'
sub_82e995:
push edi
call near ptr __unlock
pop ecx
ret
.text ends
end
