.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e3884:byte
extern unknown_libname_120:near
public unknown_libname_121
public loc_831f6e
public loc_831fc9
public loc_831fe9
public loc_831ff7
.text segment byte public use32 'CODE'
unknown_libname_121:
push edx
sub esp, 030h
fstp tbyte ptr [esp + 018h]
fstp tbyte ptr [esp]
xor edx, edx
mov eax, dword ptr [esp + 6]
test eax, 07FFF0000h
je short loc_831f6e
call near ptr unknown_libname_120
add esp, 030h
pop edx
ret
loc_831f6e:
fld tbyte ptr [esp]
fld tbyte ptr [esp + 018h]
mov eax, dword ptr [esp]
or eax, dword ptr [esp + 4]
je short loc_831ff7
fxch st(1)
fstp tbyte ptr [esp + 0Ch]
fld tbyte ptr [esp]
fxch st(1)
or edx, 2
fnstcw word ptr [esp + 024h]
mov eax, dword ptr [esp + 024h]
or eax, 033Fh
mov dword ptr [esp + 028h], eax
fldcw word ptr [esp + 028h]
mov eax, dword ptr [esp + 020h]
and eax, 07FFFh
cmp eax, 07FBEh
ja short loc_831fc9
or edx, 1
fmul qword ptr ds:[unk_8e3884]
fstp tbyte ptr [esp + 018h]
fmul qword ptr ds:[unk_8e3884]
fstp tbyte ptr [esp]
jmp short loc_831fe9
loc_831fc9:
fnstcw word ptr [esp + 024h]
mov eax, dword ptr [esp + 024h]
or eax, 0300h
mov dword ptr [esp + 028h], eax
fldcw word ptr [esp + 028h]
fstp st(0)
fmul qword ptr ds:[unk_8e3884]
fstp tbyte ptr [esp]
loc_831fe9:
fldcw word ptr [esp + 024h]
call near ptr unknown_libname_120
add esp, 030h
pop edx
ret
loc_831ff7:
fprem
add esp, 030h
pop edx
ret
.text ends
end
