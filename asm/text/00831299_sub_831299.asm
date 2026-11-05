.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_8312ab:near
public sub_831299
public loc_8312aa
.text segment byte public use32 'CODE'
sub_831299:
call near ptr sub_8312ab
faddp st(1), st(0)
or bh, bh
jne short loc_8312aa
fld1
fadd st(1), st(0)
faddp st(1), st(0)
loc_8312aa:
ret
.text ends
end
