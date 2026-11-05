.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __unlock_file:near
public sub_823a84
.text segment byte public use32 'CODE'
sub_823a84:
push dword ptr [ebp - 01Ch]
call near ptr __unlock_file
pop ecx
ret
.text ends
end
