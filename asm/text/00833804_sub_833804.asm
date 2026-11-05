.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __unlock_file:near
public sub_833804
.text segment byte public use32 'CODE'
sub_833804:
push dword ptr [ebp + 0Ch]
call near ptr __unlock_file
pop ecx
ret
.text ends
end
