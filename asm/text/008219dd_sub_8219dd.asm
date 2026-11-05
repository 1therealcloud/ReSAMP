.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __unlock_file2:near
public sub_8219dd
.text segment byte public use32 'CODE'
sub_8219dd:
push esi
push 1
call near ptr __unlock_file2
pop ecx
pop ecx
ret
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
