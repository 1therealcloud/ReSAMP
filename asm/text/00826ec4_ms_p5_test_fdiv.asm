.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85a310:byte
extern unk_8882a8:byte
extern unk_8882b0:byte
public __ms_p5_test_fdiv
public loc_826f00
.text segment byte public use32 'CODE'
__ms_p5_test_fdiv:
push ebp
mov ebp, esp
sub esp, 018h
fld qword ptr ds:[unk_8882b0]
fstp qword ptr [ebp - 8]
fld qword ptr ds:[unk_8882a8]
fstp qword ptr [ebp - 010h]
fld qword ptr [ebp - 010h]
fdiv qword ptr [ebp - 8]
fmul qword ptr [ebp - 8]
fsubr qword ptr [ebp - 010h]
fstp qword ptr [ebp - 018h]
fld qword ptr [ebp - 018h]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 041h
jne short loc_826f00
xor eax, eax
inc eax
leave
ret
loc_826f00:
xor eax, eax
leave
ret
.text ends
end
