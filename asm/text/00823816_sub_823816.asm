.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __unlock_file:near
public sub_823816
.text segment byte public use32 'CODE'
sub_823816:
push esi
call near ptr __unlock_file
pop ecx
ret
db 0CCh,0CCh
.text ends
end
