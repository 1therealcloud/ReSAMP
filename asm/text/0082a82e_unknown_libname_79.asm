.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e317e:byte
public unknown_libname_79
.text segment byte public use32 'CODE'
unknown_libname_79:
fld st(0)
fabs
fld tbyte ptr ds:[unk_8e317e]
fcompp
wait
fnstsw word ptr [ebp - 0A0h]
wait
test byte ptr [ebp - 09Fh], 041h
db 075h,095h ; jne 0x82a7e0
fld st(0)
frndint
ftst
wait
fnstsw word ptr [ebp - 0A0h]
wait
mov dl, byte ptr [ebp - 09Fh]
fxch st(1)
fsub st(0), st(1)
ftst
wait
fnstsw word ptr [ebp - 0A0h]
fabs
f2xm1
ret
.text ends
end
