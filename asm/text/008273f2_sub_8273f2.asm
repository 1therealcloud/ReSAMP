.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_8273f2
.text segment byte public use32 'CODE'
sub_8273f2:
inc edx
db 0EBh,0A8h ; jmp 0x82739d
db 08Bh,07Dh,0Ch,08Bh,075h,08h
.text ends
end
