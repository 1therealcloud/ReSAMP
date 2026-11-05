.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8884a4:byte
extern unk_8884ac:byte
extern unk_8884b4:byte
extern unk_8884bc:byte
extern unk_8884c4:byte
extern unk_8884cc:byte
extern unknown_libname_62:near
extern unknown_libname_63:near
public unknown_libname_72
public loc_828fed
public loc_829012
public loc_82901e
public loc_829025
public loc_829028
public loc_82902a
public loc_829053
.text segment byte public use32 'CODE'
unknown_libname_72:
sub esp, 8
fst qword ptr [esp]
mov eax, dword ptr [esp + 4]
add esp, 8
and eax, 07FF00000h
je short loc_82902a
loc_828fed:
cmp eax, 07FF00000h
je short loc_829053
mov ax, word ptr [esp]
cmp ax, 027Fh
je short loc_829028
and ax, 020h
jne short loc_829025
wait
fnstsw ax
and ax, 020h
je short loc_829025
mov eax, 8
loc_829012:
cmp edx, 01Dh
je short loc_82901e
call near ptr unknown_libname_63
pop edx
ret
loc_82901e:
call near ptr unknown_libname_62
pop edx
ret
loc_829025:
fldcw word ptr [esp]
loc_829028:
pop edx
ret
loc_82902a:
fld qword ptr ds:[unk_8884bc]
fxch st(1)
fscale
fstp st(1)
fld st(0)
fabs
fcomp qword ptr ds:[unk_8884ac]
wait
fnstsw ax
sahf
mov eax, 4
jae short loc_829012
fmul qword ptr ds:[unk_8884cc]
jmp short loc_829012
loc_829053:
fld qword ptr ds:[unk_8884b4]
fxch st(1)
fscale
fstp st(1)
fld st(0)
fabs
fcomp qword ptr ds:[unk_8884a4]
wait
fnstsw ax
sahf
mov eax, 3
jbe short loc_829012
fmul qword ptr ds:[unk_8884c4]
jmp short loc_829012
.text ends
end
