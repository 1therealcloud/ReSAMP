.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __unlock_fhandle:near
public sub_82c09d
.text segment byte public use32 'CODE'
sub_82c09d:
push ebx
call near ptr __unlock_fhandle
pop ecx
ret
.text ends
end
