.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_831268:near
extern sub_831299:near
extern sub_8312ab:near
extern unk_8e3160:byte
extern unk_8e37e0:byte
extern unknown_libname_46:near
extern unknown_libname_61:near
extern unknown_libname_78:near
public unknown_libname_82
public unknown_libname_83
public loc_831227
public loc_83124b
public loc_831250
.text segment byte public use32 'CODE'
unknown_libname_82:
mov byte ptr [ebp - 090h], 0FFh
call near ptr sub_831268
or bl, bl
je short loc_83124b
call near ptr sub_8312ab
fsubp st(1), st(0)
jmp short loc_831227
fld st(0)
fabs
fld tbyte ptr ds:[unk_8e37e0]
fcompp
wait
fnstsw word ptr [ebp - 0A0h]
wait
test byte ptr [ebp - 09Fh], 041h
db 075h,064h ; jne 0x83125a
call near ptr sub_831268
or bl, bl
db 074h,05Bh ; je 0x83125a
fld st(0)
call near ptr sub_831299
fxch st(1)
call near ptr sub_8312ab
fsubp st(1), st(0)
fdivrp st(1), st(0)
ret
unknown_libname_83:
mov byte ptr [ebp - 090h], 0FFh
call near ptr sub_831268
or bl, bl
db 074h,033h ; je 0x831255
call near ptr sub_831299
loc_831227:
fld1
fchs
fxch st(1)
fscale
jmp near ptr unknown_libname_46
fstp st(0)
fld tbyte ptr ds:[unk_8e3160]
jmp near ptr unknown_libname_61
fstp st(0)
fld tbyte ptr ds:[unk_8e3160]
ret
ret
loc_83124b:
call near ptr unknown_libname_78
loc_831250:
jmp near ptr unknown_libname_61
.text ends
end
