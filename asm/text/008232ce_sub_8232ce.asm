.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __unlock_file:near
public sub_8232ce
.text segment byte public use32 'CODE'
sub_8232ce:
push dword ptr [ebp - 01Ch]
call near ptr __unlock_file
pop ecx
ret
.text ends
end
