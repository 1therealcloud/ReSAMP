.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_82a871:near
extern unk_c9ac00:byte
extern unknown_libname_119:near
extern unknown_libname_46:near
extern unknown_libname_52:near
extern unknown_libname_79:near
public unknown_libname_73
public loc_82a6ee
public loc_82a70f
public loc_82a714
public loc_82a71b
public loc_82a721
public loc_82a726
public loc_82a738
.text segment byte public use32 'CODE'
unknown_libname_73:
mov byte ptr [ebp - 090h], 0FEh
xor ch, ch
fldl2e
fmulp st(1), st(0)
loc_82a6ee:
call near ptr unknown_libname_79
fld1
faddp st(1), st(0)
test byte ptr [ebp - 09Fh], 1
je short loc_82a714
fld1
cmp dword ptr ds:[unk_c9ac00], 1
je short loc_82a70f
fdivrp st(1), st(0)
jmp short loc_82a714
loc_82a70f:
call near ptr unknown_libname_119
loc_82a714:
test dl, 040h
jne short loc_82a71b
fscale
loc_82a71b:
or ch, ch
je short loc_82a721
fchs
loc_82a721:
jmp near ptr unknown_libname_46
loc_82a726:
call near ptr sub_82a871
or eax, eax
db 074h,014h ; je 0x82a743
xor ch, ch
cmp eax, 2
je short loc_82a738
not ch
loc_82a738:
fxch st(1)
fabs
db 0EBh,09Fh ; jmp 0x82a6dd
jmp near ptr unknown_libname_52
.text ends
end
