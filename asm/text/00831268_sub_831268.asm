.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_8312ab:near
extern unknown_libname_46:near
extern unknown_libname_79:near
public sub_831268
public loc_831287
public loc_831294
.text segment byte public use32 'CODE'
sub_831268:
fldl2e
fmulp st(1), st(0)
xor ebx, ebx
call near ptr unknown_libname_79
not bl
test byte ptr [ebp - 09Fh], 1
je short loc_831287
call near ptr sub_8312ab
fxch st(1)
fstp st(0)
loc_831287:
test dl, 040h
jne short loc_831294
not bh
fld1
faddp st(1), st(0)
fscale
loc_831294:
jmp near ptr unknown_libname_46
.text ends
end
