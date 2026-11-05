.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e3160:byte
public sub_82a821
.text segment byte public use32 'CODE'
sub_82a821:
or cl, cl
db 075h,0AFh ; jne 0x82a7d4
fstp st(0)
fld tbyte ptr ds:[unk_8e3160]
ret
.text ends
end
