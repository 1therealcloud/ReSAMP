.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_8312ab
public loc_8312b9
.text segment byte public use32 'CODE'
sub_8312ab:
fld st(0)
fld1
or bh, bh
jne short loc_8312b9
fadd st(0), st(1)
fchs
fxch st(1)
loc_8312b9:
fdivrp st(1), st(0)
ret
db 0CCh,0CCh,0CCh,0CCh
.text ends
end
