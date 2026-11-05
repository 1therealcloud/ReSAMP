.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_82872c:near
extern unk_88d670:byte
extern unk_88d680:byte
extern unk_88d690:byte
extern unk_88d6a0:byte
extern unk_88d6c0:byte
extern unk_88d6d0:byte
extern unk_88d6e0:byte
extern unk_88d6f0:byte
extern unk_88d700:byte
extern unk_88d710:byte
extern unk_88db10:byte
extern unk_88db30:byte
extern unk_88db38:byte
extern unk_88db40:byte
extern unk_88db48:byte
public start
public ADJUST
public CONT0
public OVERFLOW
public UNDERFLOW
public CALL_LIBM_ERROR_1
public RETURN
public SPECIAL_CASES
public UF
public INF_NAN
public INF_NEG
public NaN_arg
public RETURN_ONE_0
.text segment byte public use32 'CODE'
start:
unpcklpd xmm0, xmm0
db 066h,0Fh,028h,0Dh ; movapd xmm1, xmmword ptr [0x88d6c0]
dd offset unk_88d6c0
db 066h,0Fh,028h,035h ; movapd xmm6, xmmword ptr [0x88d6a0]
dd offset unk_88d6a0
db 066h,0Fh,028h,015h ; movapd xmm2, xmmword ptr [0x88d6d0]
dd offset unk_88d6d0
db 066h,0Fh,028h,01Dh ; movapd xmm3, xmmword ptr [0x88d6e0]
dd offset unk_88d6e0
pextrw eax, xmm0, 3
and eax, 07FFFh
mov edx, 0408Fh
sub edx, eax
sub eax, 03C90h
or edx, eax
cmp edx, 080000000h
jae near ptr RETURN_ONE_0
mulpd xmm1, xmm0
addpd xmm1, xmm6
movapd xmm7, xmm1
subpd xmm1, xmm6
mulpd xmm2, xmm1
db 066h,0Fh,028h,025h ; movapd xmm4, xmmword ptr [0x88d6f0]
dd offset unk_88d6f0
mulpd xmm3, xmm1
db 066h,0Fh,028h,02Dh ; movapd xmm5, xmmword ptr [0x88d700]
dd offset unk_88d700
subpd xmm0, xmm2
movd eax, xmm7
mov ecx, eax
and ecx, 03Fh
shl ecx, 4
sar eax, 6
mov edx, eax
subpd xmm0, xmm3
db 066h,0Fh,028h,091h ; movapd xmm2, xmmword ptr [ecx + 0x88d710]
dd offset unk_88d710
mulpd xmm4, xmm0
movapd xmm1, xmm0
mulpd xmm0, xmm0
addpd xmm5, xmm4
mulsd xmm0, xmm0
addsd xmm1, xmm2
unpckhpd xmm2, xmm2
db 066h,0Fh,06Fh,035h ; movdqa xmm6, xmmword ptr [0x88d680]
dd offset unk_88d680
pand xmm7, xmm6
db 066h,0Fh,06Fh,035h ; movdqa xmm6, xmmword ptr [0x88d690]
dd offset unk_88d690
paddq xmm7, xmm6
psllq xmm7, 02Eh
mulpd xmm0, xmm5
addsd xmm1, xmm0
orpd xmm2, xmm7
unpckhpd xmm0, xmm0
addsd xmm0, xmm1
add edx, 037Eh
cmp edx, 077Ch
ja short ADJUST
mulsd xmm0, xmm2
sub esp, 010h
addsd xmm0, xmm2
movlpd qword ptr [esp + 4], xmm0
fld qword ptr [esp + 4]
add esp, 010h
ret
ADJUST:
sub esp, 012h
wait
fnstcw word ptr [esp + 010h]
mov dx, word ptr [esp + 010h]
or dx, 0300h
mov word ptr [esp], dx
fldcw word ptr [esp]
mov edx, eax
sar eax, 1
sub edx, eax
db 066h,0Fh,06Fh,035h ; movdqa xmm6, xmmword ptr [0x88d670]
dd offset unk_88d670
pandn xmm6, xmm2
add eax, 03FFh
movd xmm3, eax
psllq xmm3, 034h
orpd xmm6, xmm3
add edx, 03FFh
movd xmm4, edx
psllq xmm4, 034h
movlpd qword ptr [esp], xmm0
fld qword ptr [esp]
movlpd qword ptr [esp + 8], xmm6
fld qword ptr [esp + 8]
fmul st(1), st(0)
faddp st(1), st(0)
movlpd qword ptr [esp], xmm4
fld qword ptr [esp]
fmulp st(1), st(0)
fstp qword ptr [esp]
movlpd xmm0, qword ptr [esp]
fldcw word ptr [esp + 010h]
add esp, 012h
pextrw ecx, xmm0, 3
and ecx, 07FF0h
cmp ecx, 07FF0h
jae short OVERFLOW
cmp ecx, 0
je short UNDERFLOW
jmp short RETURN
CONT0:
cmp ecx, 080000000h
jb short OVERFLOW
cmp ecx, 0C086232Bh
jb short RETURN
ja short UNDERFLOW
mov edx, dword ptr [esp + 4]
cmp edx, 0FEFA39EFh
jb short RETURN
jmp short UNDERFLOW
OVERFLOW:
mov edx, 0Eh
jmp short CALL_LIBM_ERROR_1
UNDERFLOW:
mov edx, 0Fh
CALL_LIBM_ERROR_1:
sub esp, 01Ch
movlpd qword ptr [esp + 010h], xmm0
mov dword ptr [esp + 0Ch], edx
mov edx, esp
add edx, 010h
mov dword ptr [esp + 8], edx
add edx, 010h
mov dword ptr [esp + 4], edx
mov dword ptr [esp], edx
call near ptr sub_82872c
movlpd xmm0, qword ptr [esp + 010h]
add esp, 01Ch
RETURN:
sub esp, 010h
movlpd qword ptr [esp + 4], xmm0
fld qword ptr [esp + 4]
add esp, 010h
ret
SPECIAL_CASES:
cmp eax, 07FF00000h
jae short INF_NAN
mov eax, dword ptr [esp + 8]
cmp eax, 080000000h
jae short UF
movlpd xmm0, qword ptr ds:[unk_88db40]
mulsd xmm0, xmm0
mov edx, 0Eh
jmp short CALL_LIBM_ERROR_1
UF:
movlpd xmm0, qword ptr ds:[unk_88db48]
mulsd xmm0, xmm0
mov edx, 0Fh
jmp short CALL_LIBM_ERROR_1
INF_NAN:
mov edx, dword ptr [esp + 4]
cmp eax, 07FF00000h
ja short NaN_arg
cmp edx, 0
jne short NaN_arg
mov eax, dword ptr [esp + 8]
cmp eax, 07FF00000h
jne short INF_NEG
fld qword ptr ds:[unk_88db30]
ret
INF_NEG:
fld qword ptr ds:[unk_88db38]
ret
NaN_arg:
mov edx, 03EAh
jmp near ptr CALL_LIBM_ERROR_1
RETURN_ONE_0:
mov eax, dword ptr [esp + 8]
and eax, 07FFFFFFFh
cmp eax, 040900000h
jae short SPECIAL_CASES
movlpd xmm0, qword ptr [esp + 4]
addsd xmm0, qword ptr ds:[unk_88db10]
sub esp, 010h
movlpd qword ptr [esp + 4], xmm0
fld qword ptr [esp + 4]
add esp, 010h
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
.text ends
end
