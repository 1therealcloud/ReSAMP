.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e386c:byte
extern unk_8e388c:byte
extern unk_8e389c:byte
extern unk_8e38a4:byte
public unknown_libname_122
public loc_832088
public loc_8320e6
public loc_8320f6
public loc_832150
public loc_83215d
public loc_832198
public loc_8321a2
public loc_8321d5
public loc_832200
.text segment byte public use32 'CODE'
unknown_libname_122:
push eax
push ebx
push ecx
mov eax, dword ptr [esp + 016h]
xor eax, 0700h
test eax, 0700h
jne near ptr loc_832198
shr eax, 0Bh
and eax, 0Fh
cmp byte ptr [eax + unk_8e386c], 0
je near ptr loc_832198
mov eax, dword ptr [esp + 016h]
and eax, 07FFF0000h
cmp eax, 07FFF0000h
je near ptr loc_832198
mov eax, dword ptr [esp + 02Eh]
and eax, 07FFF0000h
je near ptr loc_832198
cmp eax, 07FFF0000h
je near ptr loc_832198
mov eax, dword ptr [esp + 02Ch]
add eax, eax
jne near ptr loc_832198
mov eax, dword ptr [esp + 014h]
add eax, eax
jne near ptr loc_832198
mov eax, dword ptr [esp + 018h]
and eax, 07FFFh
add eax, 03Fh
mov ebx, dword ptr [esp + 030h]
and ebx, 07FFFh
sub ebx, eax
ja short loc_8320e6
loc_832088:
mov eax, dword ptr [esp + 018h]
and eax, 07FFFh
add eax, 0Ah
mov ebx, dword ptr [esp + 030h]
and ebx, 07FFFh
sub ebx, eax
js near ptr loc_832198
fld tbyte ptr [esp + 028h]
mov eax, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 030h]
and ebx, 07FFFh
mov ecx, ebx
sub ebx, eax
and ebx, 7
or ebx, 4
sub ecx, ebx
mov ebx, eax
and ebx, 08000h
or ecx, ebx
mov dword ptr [esp + 018h], ecx
fld tbyte ptr [esp + 010h]
mov dword ptr [esp + 018h], eax
fxch st(1)
fprem
fstp tbyte ptr [esp + 028h]
fstp st(0)
jmp short loc_832088
loc_8320e6:
test ebx, 2
jne short loc_8320f6
fld tbyte ptr [esp + 010h]
fstp tbyte ptr [esp + 01Ch]
loc_8320f6:
fnstcw word ptr [esp + 034h]
mov eax, dword ptr [esp + 034h]
or eax, 033Fh
mov dword ptr [esp + 038h], eax
fldcw word ptr [esp + 038h]
mov eax, dword ptr [esp + 018h]
and eax, 07FFFh
mov ebx, dword ptr [esp + 030h]
and ebx, 07FFFh
sub ebx, eax
and ebx, 03Fh
or ebx, 020h
add ebx, 1
mov ecx, ebx
mov eax, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 030h]
and ebx, 07FFFh
and eax, 08000h
or ebx, eax
mov dword ptr [esp + 018h], ebx
fld tbyte ptr [esp + 010h]
fabs
fld tbyte ptr [esp + 028h]
fabs
loc_832150:
fcom st(1)
fnstsw ax
and eax, 0100h
jne short loc_83215d
fsub st(0), st(1)
loc_83215d:
fxch st(1)
fmul qword ptr ds:[unk_8e389c]
fxch st(1)
sub ecx, 1
jne short loc_832150
mov ebx, dword ptr [esp + 030h]
fstp tbyte ptr [esp + 028h]
fstp st(0)
fld tbyte ptr [esp + 01Ch]
fld tbyte ptr ds:[unk_8e38a4]
fprem1
fstp st(0)
fld tbyte ptr [esp + 028h]
fldcw word ptr [esp + 034h]
and ebx, 08000h
je short loc_8321a2
fchs
jmp short loc_8321a2
loc_832198:
fld tbyte ptr [esp + 010h]
fld tbyte ptr [esp + 028h]
fprem1
loc_8321a2:
test edx, 3
je short loc_832200
fnstsw word ptr [esp + 03Ch]
test edx, 1
je short loc_8321d5
fnstcw word ptr [esp + 034h]
mov eax, dword ptr [esp + 034h]
or eax, 0300h
mov dword ptr [esp + 038h], eax
fldcw word ptr [esp + 038h]
fmul qword ptr ds:[unk_8e388c]
fldcw word ptr [esp + 034h]
loc_8321d5:
mov eax, dword ptr [esp + 03Ch]
fxch st(1)
fstp st(0)
fld tbyte ptr [esp + 01Ch]
fxch st(1)
and eax, 04300h
sub esp, 01Ch
fnstenv [esp]
and dword ptr [esp + 4], 0BCFFh
or dword ptr [esp + 4], eax
fldenv [esp]
add esp, 01Ch
loc_832200:
pop ecx
pop ebx
pop eax
ret
.text ends
end
