.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9ac00:byte
extern unknown_libname_119:near
extern unknown_libname_46:near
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
db 0E8h,046h,01h,00h,00h,0Bh,0C0h,074h,014h,032h,0EDh,083h,0F8h,02h,074h,02h
db 0F6h,0D5h
loc_82a738:
db 0D9h,0C9h,0D9h,0E1h,0EBh,09Fh,0E9h,088h,0E6h,0FFh,0FFh
.text ends
end
