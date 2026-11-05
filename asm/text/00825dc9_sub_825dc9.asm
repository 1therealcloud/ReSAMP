.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e382a:byte
public sub_825dc9
.text segment byte public use32 'CODE'
sub_825dc9:
mov edx, offset unk_8e382a
db 0EBh,0EDh ; jmp 0x825dbd
.text ends
end
