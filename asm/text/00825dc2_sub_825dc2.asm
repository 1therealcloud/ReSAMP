.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e380a:byte
public sub_825dc2
.text segment byte public use32 'CODE'
sub_825dc2:
mov edx, offset unk_8e380a
db 0EBh,0F4h ; jmp 0x825dbd
.text ends
end
