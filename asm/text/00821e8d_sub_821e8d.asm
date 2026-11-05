.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aAsin:byte
extern unk_8e3130:byte
extern unk_8e313a:byte
extern unk_c9abfc:byte
extern unknown_libname_63:near
extern unknown_libname_65:near
extern unknown_libname_66:near
extern unknown_libname_69:near
extern unknown_libname_70:near
public sub_821e8d
public loc_821ea1
public loc_821eb6
public loc_821ed3
public loc_821efa
public loc_821f01
public loc_821f0f
public loc_821f1c
.text segment byte public use32 'CODE'
sub_821e8d:
push edx
wait
fnstcw word ptr [esp]
je short loc_821f01
cmp word ptr [esp], 027Fh
je short loc_821ea1
call near ptr unknown_libname_65
loc_821ea1:
cmp eax, 03FF00000h
jae short loc_821ed3
fld1
fadd st(0), st(1)
fld1
fsub st(0), st(2)
fmulp st(1), st(0)
fsqrt
fpatan
loc_821eb6:
cmp dword ptr ds:[unk_c9abfc], 0
jne near ptr unknown_libname_69
mov edx, 0Eh
lea ecx, ds:[aAsin]
jmp near ptr unknown_libname_70
loc_821ed3:
ja short loc_821f0f
mov eax, dword ptr [esp + 0Ch]
mov ecx, eax
and eax, 0FFFFFh
or eax, dword ptr [esp + 8]
jne short loc_821f0f
and ecx, 080000000h
fstp st(0)
fld tbyte ptr ds:[unk_8e313a]
je short loc_821eb6
fchs
jmp short loc_821eb6
loc_821efa:
call near ptr unknown_libname_66
jmp short loc_821f1c
loc_821f01:
test eax, 0FFFFFh
jne short loc_821efa
cmp dword ptr [esp + 8], 0
jne short loc_821efa
loc_821f0f:
fstp st(0)
fld tbyte ptr ds:[unk_8e3130]
mov eax, 1
loc_821f1c:
cmp dword ptr ds:[unk_c9abfc], 0
jne near ptr unknown_libname_69
mov edx, 0Eh
lea ecx, ds:[aAsin]
call near ptr unknown_libname_63
pop edx
ret
db 0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
