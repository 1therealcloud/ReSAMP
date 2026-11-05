.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __unlock_file:near
public sub_82631f
.text segment byte public use32 'CODE'
sub_82631f:
push dword ptr [ebp + 0Ch]
call near ptr __unlock_file
pop ecx
ret
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
