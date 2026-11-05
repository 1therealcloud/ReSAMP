.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e3850:byte
extern unk_8e3860:byte
extern unk_8e3864:byte
extern unk_8e3868:byte
public unknown_libname_106
public loc_831548
public loc_831563
public loc_831572
public loc_8315c3
public loc_8315da
public loc_8315e4
public loc_8315e7
public loc_831628
public loc_831630
public loc_831650
.text segment byte public use32 'CODE'
unknown_libname_106:
fld tbyte ptr [esp + 010h]
fld tbyte ptr [esp + 4]
loc_831548:
mov eax, dword ptr [esp + 8]
add eax, eax
jae near ptr loc_8315da
xor eax, 0E000000h
test eax, 0E000000h
je short loc_831563
fdivp st(1), st(0)
ret
loc_831563:
shr eax, 01Ch
cmp byte ptr [eax + unk_8e3850], 0
jne short loc_831572
fdivp st(1), st(0)
ret
loc_831572:
mov eax, dword ptr [esp + 0Ch]
and eax, 07FFFh
je short loc_8315e4
cmp eax, 07FFFh
je short loc_8315e4
fnstcw word ptr [esp + 01Ch]
mov eax, dword ptr [esp + 01Ch]
or eax, 033Fh
and eax, 0F3FFh
mov dword ptr [esp + 020h], eax
fldcw word ptr [esp + 020h]
mov eax, dword ptr [esp + 018h]
and eax, 07FFFh
cmp eax, 1
je short loc_8315c3
fmul dword ptr ds:[unk_8e3860]
fxch st(1)
fmul dword ptr ds:[unk_8e3860]
fxch st(1)
fldcw word ptr [esp + 01Ch]
fdivp st(1), st(0)
ret
loc_8315c3:
fmul dword ptr ds:[unk_8e3864]
fxch st(1)
fmul dword ptr ds:[unk_8e3864]
fxch st(1)
fldcw word ptr [esp + 01Ch]
fdivp st(1), st(0)
ret
loc_8315da:
mov eax, dword ptr [esp + 4]
or eax, dword ptr [esp + 8]
jne short loc_8315e7
loc_8315e4:
fdivp st(1), st(0)
ret
loc_8315e7:
mov eax, dword ptr [esp + 0Ch]
and eax, 07FFFh
jne short loc_8315e4
fnstcw word ptr [esp + 01Ch]
mov eax, dword ptr [esp + 01Ch]
or eax, 033Fh
and eax, 0F3FFh
mov dword ptr [esp + 020h], eax
fldcw word ptr [esp + 020h]
mov eax, dword ptr [esp + 018h]
and eax, 07FFFh
je short loc_831628
cmp eax, 07FFFh
je short loc_831650
mov eax, dword ptr [esp + 014h]
add eax, eax
jae short loc_831650
jmp short loc_831630
loc_831628:
mov eax, dword ptr [esp + 014h]
add eax, eax
jb short loc_831650
loc_831630:
fxch st(1)
fstp st(0)
fld st(0)
fmul dword ptr ds:[unk_8e3868]
fstp tbyte ptr [esp + 4]
fld tbyte ptr [esp + 010h]
fxch st(1)
wait
fldcw word ptr [esp + 01Ch]
jmp near ptr loc_831548
loc_831650:
fldcw word ptr [esp + 01Ch]
fdivp st(1), st(0)
ret
.text ends
end
