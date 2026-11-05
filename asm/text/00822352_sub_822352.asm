.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2ba0:byte
public sub_822352
public loc_822376
public loc_822377
.text segment byte public use32 'CODE'
sub_822352:
fld st(0)
frndint
fcomp st(1)
mov cl, 0
wait
fnstsw ax
sahf
jne short loc_822377
fmul qword ptr ds:[unk_8e2ba0]
inc cl
fld st(0)
frndint
fcompp
wait
fnstsw ax
sahf
jne short loc_822376
inc cl
loc_822376:
ret
loc_822377:
fstp st(0)
ret
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
