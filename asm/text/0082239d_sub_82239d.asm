.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aAcos:byte
extern unk_8e3130:byte
extern unk_c9abfc:byte
extern unknown_libname_63:near
extern unknown_libname_65:near
extern unknown_libname_66:near
extern unknown_libname_69:near
extern unknown_libname_70:near
public sub_82239d
public loc_8223b1
public loc_8223c8
public loc_8223e5
public loc_822406
public loc_82240a
public loc_822411
public loc_82241f
public loc_82242c
.text segment byte public use32 'CODE'
sub_82239d:
push edx
wait
fnstcw word ptr [esp]
je short loc_822411
cmp word ptr [esp], 027Fh
je short loc_8223b1
call near ptr unknown_libname_65
loc_8223b1:
cmp eax, 03FF00000h
jae short loc_8223e5
fld1
fadd st(0), st(1)
fld1
fsub st(0), st(2)
fmulp st(1), st(0)
fsqrt
fxch st(1)
fpatan
loc_8223c8:
cmp dword ptr ds:[unk_c9abfc], 0
jne near ptr unknown_libname_69
mov edx, 0Dh
lea ecx, ds:[aAcos]
jmp near ptr unknown_libname_70
loc_8223e5:
ja short loc_82241f
mov eax, dword ptr [esp + 0Ch]
mov ecx, eax
and eax, 0FFFFFh
or eax, dword ptr [esp + 8]
jne short loc_82241f
and ecx, 080000000h
fstp st(0)
je short loc_822406
fldpi
jmp short loc_8223c8
loc_822406:
fldz
jmp short loc_8223c8
loc_82240a:
call near ptr unknown_libname_66
jmp short loc_82242c
loc_822411:
test eax, 0FFFFFh
jne short loc_82240a
cmp dword ptr [esp + 8], 0
jne short loc_82240a
loc_82241f:
fstp st(0)
fld tbyte ptr ds:[unk_8e3130]
mov eax, 1
loc_82242c:
cmp dword ptr ds:[unk_c9abfc], 0
jne near ptr unknown_libname_69
mov edx, 0Dh
lea ecx, ds:[aAcos]
call near ptr unknown_libname_63
pop edx
ret
.text ends
end
