.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_82872c:near
extern unk_8884f0:byte
extern unk_888900:byte
extern unk_889110:byte
extern unk_889520:byte
extern unk_889d30:byte
extern unk_88a540:byte
extern unk_88b550:byte
extern unk_88b560:byte
extern unk_88b570:byte
extern unk_88bd70:byte
extern unk_88bd80:byte
extern unk_88bd90:byte
extern unk_88bda0:byte
extern unk_88bdb0:byte
extern unk_88bdc0:byte
extern unk_88bdd0:byte
extern unk_88bdd8:byte
extern unk_88bde0:byte
extern unk_88bde8:byte
extern unk_88bdf0:byte
extern unk_88bdf8:byte
extern unk_88be00:byte
extern unk_88be08:byte
extern unk_88be10:byte
public __pow_pentium4
public BACK_MAIN
public BACK_XY_CHECK
public UF_BACK
public SPECIAL_X
public Y_INF_NAN_CHECK_X
public DENORMAL_POS_X
public DENORMAL_X
public BACK_DEN
public ZERO_X
public ZERO_X_POS_Y
public INF_NAN_X
public RET_NEG_ZERO
public RET_NINF
public X_NINF
public X_INF
public X_NAN
public RET_INVALID
public SPECIAL_Y
public Y_INF_NAN
public Y_INF
public RET_INF
public RET_Y_NAN
public Y_ZERO
public Y_ZERO_RET
public RET_ONE
public CALL_LIBM_ERROR_0
public UF_OF_CASES
public UNDERFLOW_CASES
public OF_CONT
public SCALE2
public RET_ZERO_UF
public RET_INF_OF
public RET_INF_OF2
public RETURN_ONE
public CONT_OF_UF
public RET_ONE2
public OF_UF
public loc_82a6dd
.text segment byte public use32 'CODE'
__pow_pentium4:
movlpd xmm0, qword ptr [esp + 4]
movlpd xmm7, qword ptr ds:[unk_88bd80]
movlpd xmm2, qword ptr ds:[unk_88bd90]
andpd xmm7, xmm0
db 0F2h,0Fh,010h,0E0h ; movsd xmm4, xmm0
psrlq xmm0, 02Ch
pextrw eax, xmm0, 0
orpd xmm7, xmm2
pextrw ecx, xmm4, 3
and eax, 0FFh
add eax, 1
and eax, 01FEh
mulsd xmm7, qword ptr [eax*4 + unk_8884f0]
movlpd xmm5, qword ptr [eax*4 + unk_8884f0]
add eax, eax
db 066h,0Fh,028h,034h,085h ; movapd xmm6, xmmword ptr [eax*4 + 0x888900]
dd offset unk_888900
mov edx, 07FEFh
sub edx, ecx
sub ecx, 010h
or ecx, edx
cmp ecx, 080000000h
jae near ptr SPECIAL_X
mov ecx, 0
mov edx, 03FE7Fh
BACK_MAIN:
movd xmm1, edx
psubq xmm0, xmm1
psrlq xmm0, 8
cvtdq2pd xmm0, xmm0
movlpd xmm1, qword ptr ds:[unk_88bdd8]
db 0F2h,0Fh,010h,0DFh ; movsd xmm3, xmm7
psrlq xmm7, 026h
pextrw eax, xmm7, 0
db 066h,0Fh,054h,025h ; andpd xmm4, xmmword ptr [0x88bd80]
dd offset unk_88bd80
and eax, 0FFh
add eax, 1
and eax, 01FEh
mulsd xmm3, qword ptr [eax*4 + unk_889110]
mulsd xmm5, qword ptr [eax*4 + unk_889110]
add eax, eax
db 066h,0Fh,058h,034h,085h ; addpd xmm6, xmmword ptr [eax*4 + 0x889520]
dd offset unk_889520
db 066h,0Fh,056h,025h ; orpd xmm4, xmmword ptr [0x88bd90]
dd offset unk_88bd90
addsd xmm6, xmm0
andpd xmm1, xmm4
db 0F2h,0Fh,010h,0D3h ; movsd xmm2, xmm3
psrlq xmm3, 01Fh
pextrw eax, xmm3, 0
movlpd xmm0, qword ptr ds:[unk_88bdd8]
subsd xmm4, xmm1
movlpd xmm7, qword ptr ds:[unk_88bde0]
and eax, 01FFh
add eax, 1
and eax, 03FEh
mulsd xmm5, qword ptr [eax*4 + unk_889d30]
mulsd xmm2, qword ptr [eax*4 + unk_889d30]
db 066h,0Fh,058h,034h,0C5h ; addpd xmm6, xmmword ptr [eax*8 + 0x88a540]
dd offset unk_88a540
andpd xmm0, xmm5
subsd xmm5, xmm0
addsd xmm7, xmm2
db 0F2h,0Fh,010h,0D8h ; movsd xmm3, xmm0
mulsd xmm0, xmm1
mulsd xmm1, xmm5
mulsd xmm3, xmm4
subsd xmm2, xmm0
mulsd xmm4, xmm5
db 0F2h,0Fh,010h,0C6h ; movsd xmm0, xmm6
subsd xmm2, xmm1
addsd xmm6, xmm7
movlpd xmm1, qword ptr [esp + 0Ch]
pextrw eax, xmm1, 3
subsd xmm2, xmm3
subsd xmm0, xmm6
movlpd xmm3, qword ptr ds:[unk_88bdd8]
pextrw edx, xmm6, 3
subsd xmm2, xmm4
db 0F2h,0Fh,010h,0E6h ; movsd xmm4, xmm6
addsd xmm0, xmm7
subsd xmm7, xmm2
subsd xmm6, xmm2
unpcklpd xmm7, xmm7
and eax, 07FF0h
cmp eax, 07FF0h
jae near ptr SPECIAL_Y
and edx, 07FF0h
sub eax, 03FF0h
add eax, edx
mov edx, 040A0h
sub edx, eax
sub eax, 03C70h
or edx, eax
cmp edx, 080000000h
jae near ptr RETURN_ONE
BACK_XY_CHECK:
subsd xmm4, xmm6
subsd xmm2, xmm4
movlpd xmm4, qword ptr ds:[unk_88bdd8]
andpd xmm3, xmm1
andpd xmm4, xmm6
subsd xmm0, xmm2
xorpd xmm2, xmm2
mov edx, 04060h
pinsrw xmm2, edx, 3
db 0F2h,0Fh,010h,0EBh ; movsd xmm5, xmm3
mulsd xmm3, xmm4
subsd xmm6, xmm4
subsd xmm1, xmm5
mulsd xmm3, xmm2
mulsd xmm5, xmm6
db 066h,0Fh,028h,015h ; movapd xmm2, xmmword ptr [0x88b550]
dd offset unk_88b550
mulsd xmm4, xmm1
cvtsd2si eax, xmm3
mulsd xmm6, xmm1
db 066h,0Fh,028h,0Dh ; movapd xmm1, xmmword ptr [0x88b560]
dd offset unk_88b560
addsd xmm5, xmm4
pshufd xmm4, xmm6, 0EEh
addsd xmm5, xmm6
mov edx, 01FF7Fh
sub edx, eax
add eax, 01E1FFh
or edx, eax
sub eax, 01E1FFh
cmp edx, 0
jle near ptr UF_OF_CASES
add ecx, eax
and eax, 07Fh
and ecx, 0FFFFFF80h
add ecx, 01FF80h
addsd xmm4, xmm0
db 0F2h,0Fh,010h,0C3h ; movsd xmm0, xmm3
addsd xmm3, qword ptr ds:[unk_88bd70]
mulpd xmm2, xmm7
subsd xmm3, qword ptr ds:[unk_88bd70]
mulpd xmm7, xmm7
subsd xmm0, xmm3
add eax, eax
add eax, eax
add eax, eax
add eax, eax
db 066h,0Fh,028h,098h ; movapd xmm3, xmmword ptr [eax + 0x88b570]
dd offset unk_88b570
db 066h,0Fh,028h,035h ; movapd xmm6, xmmword ptr [0x88bdb0]
dd offset unk_88bdb0
mulpd xmm1, xmm7
addpd xmm2, xmm1
pshufd xmm1, xmm2, 0EEh
mulsd xmm2, xmm7
xorpd xmm7, xmm7
mov edx, 03F80h
addsd xmm2, xmm1
pinsrw xmm7, edx, 3
addsd xmm2, xmm4
movlpd xmm4, qword ptr ds:[unk_88bdd0]
movd xmm1, ecx
UF_BACK:
mulsd xmm2, qword ptr [esp + 0Ch]
mulsd xmm0, xmm7
psllq xmm1, 02Dh
pshufd xmm1, xmm1, 044h
db 066h,0Fh,028h,03Dh ; movapd xmm7, xmmword ptr [0x88bdc0]
dd offset unk_88bdc0
addsd xmm5, xmm2
mulpd xmm3, xmm1
addsd xmm0, xmm5
unpcklpd xmm0, xmm0
mulpd xmm6, xmm0
mulsd xmm4, xmm0
mulpd xmm0, xmm0
addpd xmm7, xmm6
mulpd xmm7, xmm0
mulsd xmm0, xmm3
pshufd xmm6, xmm7, 0EEh
mulsd xmm0, xmm7
pshufd xmm5, xmm3, 0EEh
mulsd xmm6, xmm3
mulsd xmm4, xmm3
addsd xmm0, xmm5
sub esp, 010h
addsd xmm0, xmm6
addsd xmm0, xmm4
addsd xmm0, xmm3
movlpd qword ptr [esp + 4], xmm0
fld qword ptr [esp + 4]
add esp, 010h
ret
SPECIAL_X:
movlpd xmm1, qword ptr [esp + 0Ch]
movlpd xmm3, qword ptr ds:[unk_88bda0]
movd eax, xmm1
db 0F2h,0Fh,010h,0D1h ; movsd xmm2, xmm1
andpd xmm1, xmm3
psrlq xmm1, 020h
movd ecx, xmm1
cmp ecx, 07FF00000h
jae near ptr Y_INF_NAN_CHECK_X
or eax, ecx
cmp eax, 0
je near ptr Y_ZERO
cmp edx, 0
jge near ptr DENORMAL_POS_X
neg edx
add edx, 07FEFh
psllq xmm3, 034h
orpd xmm2, xmm3
mov ecx, 03F3h
movd xmm3, ecx
psrlq xmm1, 014h
psubd xmm1, xmm3
pxor xmm3, xmm3
pmaxsw xmm1, xmm3
psllq xmm2, xmm1
pcmpeqd xmm2, xmm3
pmovmskb eax, xmm2
mov ecx, edx
and edx, 07FFFh
cmp edx, 07FF0h
jae near ptr INF_NAN_X
and eax, 0FFh
cmp eax, 0FFh
jne near ptr RET_INVALID
movlpd xmm1, qword ptr [esp + 0Ch]
movlpd xmm2, qword ptr [esp + 0Ch]
mov ecx, 03F4h
movd xmm3, ecx
db 066h,0Fh,054h,0Dh ; andpd xmm1, xmmword ptr [0x88bda0]
dd offset unk_88bda0
psrlq xmm1, 034h
psubd xmm1, xmm3
movlpd xmm3, qword ptr ds:[unk_88be00]
psllq xmm2, xmm1
pcmpeqd xmm2, xmm3
pmovmskb eax, xmm2
and eax, 0FFh
mov ecx, 03FF01h
add ecx, eax
and ecx, 040000h
cmp edx, 010h
jb short DENORMAL_X
mov edx, 0BFE7Fh
movlpd xmm3, qword ptr ds:[unk_88bd80]
movlpd xmm2, qword ptr ds:[unk_88bd90]
jmp near ptr BACK_MAIN
Y_INF_NAN_CHECK_X:
movlpd xmm7, qword ptr [esp + 4]
movlpd xmm4, qword ptr [esp + 4]
movd edx, xmm7
psrlq xmm7, 020h
movd eax, xmm7
mov ecx, eax
and eax, 07FFFFFFFh
cmp eax, 07FF00000h
jb near ptr Y_INF_NAN
ja near ptr X_NAN
cmp edx, 0
ja near ptr X_NAN
jmp near ptr Y_INF_NAN
DENORMAL_POS_X:
mov ecx, 0
DENORMAL_X:
xorpd xmm0, xmm0
mov eax, 043F0h
pinsrw xmm0, eax, 3
movlpd xmm7, qword ptr ds:[unk_88bd80]
movlpd xmm2, qword ptr ds:[unk_88bd90]
mulsd xmm0, xmm4
movd edx, xmm4
psrlq xmm4, 020h
movd eax, xmm4
cmp edx, 0
je short ZERO_X
BACK_DEN:
andpd xmm7, xmm0
db 0F2h,0Fh,010h,0E0h ; movsd xmm4, xmm0
db 066h,0Fh,054h,05h ; andpd xmm0, xmmword ptr [0x88bda0]
dd offset unk_88bda0
psrlq xmm0, 02Ch
pextrw eax, xmm0, 0
orpd xmm7, xmm2
and eax, 0FFh
add eax, 1
and eax, 01FEh
mulsd xmm7, qword ptr [eax*4 + unk_8884f0]
movlpd xmm5, qword ptr [eax*4 + unk_8884f0]
add eax, eax
db 066h,0Fh,028h,034h,085h ; movapd xmm6, xmmword ptr [eax*4 + 0x888900]
dd offset unk_888900
mov edx, 043E7Fh
jmp near ptr BACK_MAIN
ZERO_X:
mov edx, eax
and edx, 07FFFFFFFh
cmp edx, 0
jne short BACK_DEN
mov edx, dword ptr [esp + 010h]
and edx, 080000000h
cmp edx, 0
je short ZERO_X_POS_Y
shl ecx, 0Dh
and eax, ecx
mov edx, 07FF00000h
or edx, eax
movd xmm0, edx
psllq xmm0, 020h
movlpd xmm1, qword ptr ds:[unk_88bd90]
movlpd xmm2, qword ptr [esp + 4]
divsd xmm1, xmm2
mov edx, 01Bh
jmp near ptr CALL_LIBM_ERROR_0
ZERO_X_POS_Y:
shl ecx, 0Dh
and eax, ecx
cmp eax, 0
jne near ptr RET_NEG_ZERO
fldz
ret
INF_NAN_X:
movlpd xmm3, qword ptr ds:[unk_88bd80]
xorpd xmm1, xmm1
andpd xmm3, xmm4
pcmpeqd xmm1, xmm3
pmovmskb ecx, xmm1
and ecx, 0FFh
cmp ecx, 0FFh
jne near ptr X_NAN
pextrw ecx, xmm4, 3
and ecx, 08000h
cmp ecx, 0
je near ptr X_INF
and eax, 0FFh
cmp eax, 0FFh
jne short X_NINF
movlpd xmm1, qword ptr [esp + 0Ch]
movlpd xmm2, qword ptr [esp + 0Ch]
mov ecx, 03F4h
movd xmm3, ecx
db 066h,0Fh,054h,0Dh ; andpd xmm1, xmmword ptr [0x88bda0]
dd offset unk_88bda0
psrlq xmm1, 034h
psubd xmm1, xmm3
pxor xmm3, xmm3
psllq xmm2, xmm1
pcmpeqd xmm2, xmm3
pmovmskb eax, xmm2
and eax, 0FFh
cmp eax, 0FFh
je short X_NINF
movlpd xmm1, qword ptr [esp + 0Ch]
pextrw eax, xmm1, 3
and eax, 08000h
cmp eax, 0
je short RET_NINF
RET_NEG_ZERO:
fld qword ptr ds:[unk_88be00]
ret
RET_NINF:
fld qword ptr ds:[unk_88bdf8]
ret
X_NINF:
movlpd xmm1, qword ptr [esp + 0Ch]
pextrw eax, xmm1, 3
and eax, 08000h
cmp eax, 0
je near ptr RET_INF
fldz
ret
X_INF:
movlpd xmm1, qword ptr [esp + 0Ch]
pextrw eax, xmm1, 3
and eax, 08000h
cmp eax, 0
je near ptr RET_INF
fldz
ret
X_NAN:
addsd xmm4, xmm4
db 0F2h,0Fh,010h,0C4h ; movsd xmm0, xmm4
mov edx, 03EEh
jmp near ptr CALL_LIBM_ERROR_0
RET_INVALID:
movlpd xmm2, qword ptr [esp + 4]
movd eax, xmm2
psrlq xmm2, 020h
movd edx, xmm2
and edx, 07FFFFFFFh
or eax, edx
mov ecx, 0
cmp eax, 0
je near ptr ZERO_X
movlpd xmm1, qword ptr ds:[unk_88bde8]
movlpd xmm0, qword ptr ds:[unk_88be10]
mulsd xmm1, xmm1
mov edx, 01Ch
jmp near ptr CALL_LIBM_ERROR_0
SPECIAL_Y:
movlpd xmm4, qword ptr [esp + 4]
movlpd xmm2, qword ptr [esp + 0Ch]
movd eax, xmm4
cmp eax, 0
jne short Y_INF_NAN
psrlq xmm4, 020h
movd edx, xmm4
cmp edx, 03FF00000h
je near ptr RET_ONE
cmp edx, 0BFF00000h
jne short Y_INF_NAN
movlpd xmm3, qword ptr ds:[unk_88bd80]
xorpd xmm1, xmm1
andpd xmm3, xmm2
pcmpeqd xmm1, xmm3
pmovmskb eax, xmm1
cmp eax, 0FFh
jne short RET_Y_NAN
fld1
ret
Y_INF_NAN:
movlpd xmm3, qword ptr ds:[unk_88bd80]
xorpd xmm1, xmm1
andpd xmm3, xmm2
pcmpeqd xmm1, xmm3
pmovmskb eax, xmm1
and eax, 0FFh
cmp eax, 0FFh
jne short RET_Y_NAN
pextrw eax, xmm2, 3
movlpd xmm4, qword ptr [esp + 4]
and eax, 08000h
xor ecx, 0BFF00000h
or edx, ecx
cmp edx, 0
je near ptr RET_ONE
cmp eax, 0
je short Y_INF
pextrw eax, xmm4, 3
and eax, 07FF0h
cmp eax, 03FF0h
jb short RET_INF
fldz
ret
Y_INF:
pextrw eax, xmm4, 3
and eax, 07FF0h
cmp eax, 03FF0h
jae short RET_INF
fldz
ret
RET_INF:
fld qword ptr ds:[unk_88bdf0]
ret
RET_Y_NAN:
addsd xmm2, xmm2
db 0F2h,0Fh,010h,0C2h ; movsd xmm0, xmm2
mov edx, 03EEh
jmp short CALL_LIBM_ERROR_0
Y_ZERO:
movd eax, xmm4
psrlq xmm4, 020h
movd edx, xmm4
and edx, 07FFFFFFFh
mov ecx, eax
or eax, edx
movlpd xmm0, qword ptr ds:[unk_88bd90]
mov edx, 01Ah
cmp eax, 0
je short CALL_LIBM_ERROR_0
movd eax, xmm4
mov edx, 01Dh
and eax, 07FFFFFFFh
cmp eax, 07FF00000h
ja short CALL_LIBM_ERROR_0
jb short Y_ZERO_RET
cmp ecx, 0
ja short CALL_LIBM_ERROR_0
Y_ZERO_RET:
sub esp, 010h
movlpd qword ptr [esp + 4], xmm0
fld qword ptr [esp + 4]
add esp, 010h
ret
RET_ONE:
movlpd xmm1, qword ptr ds:[unk_88be10]
movlpd xmm0, qword ptr [esp + 0Ch]
addsd xmm0, xmm1
mov edx, 01Ch
CALL_LIBM_ERROR_0:
sub esp, 01Ch
movlpd qword ptr [esp + 010h], xmm0
mov dword ptr [esp + 0Ch], edx
mov edx, esp
add edx, 010h
mov dword ptr [esp + 8], edx
add edx, 018h
mov dword ptr [esp + 4], edx
sub edx, 8
mov dword ptr [esp], edx
call near ptr sub_82872c
fld qword ptr [esp + 010h]
add esp, 01Ch
ret
UF_OF_CASES:
cmp eax, 0
jle short UNDERFLOW_CASES
cmp eax, 040000h
jae near ptr RET_INF_OF
push esi
mov edx, eax
and eax, 07Fh
add ecx, 03FF00h
sub edx, 080h
and edx, 0FFFFFF80h
push edi
mov edi, 03FF0h
jmp short OF_CONT
UNDERFLOW_CASES:
cmp eax, 0FFFC0200h
jle near ptr RET_ZERO_UF
push esi
mov edx, eax
and eax, 07Fh
add ecx, 080h
and edx, 0FFFFFF80h
add edx, 03FE80h
push edi
mov edi, 0
OF_CONT:
addsd xmm4, xmm0
db 0F2h,0Fh,010h,0C3h ; movsd xmm0, xmm3
addsd xmm3, qword ptr ds:[unk_88bd70]
mov esi, edx
sub esi, 01FF80h
mulpd xmm2, xmm7
subsd xmm3, qword ptr ds:[unk_88bd70]
mulpd xmm7, xmm7
subsd xmm0, xmm3
add eax, eax
add eax, eax
add eax, eax
add eax, eax
db 066h,0Fh,028h,098h ; movapd xmm3, xmmword ptr [eax + 0x88b570]
dd offset unk_88b570
db 066h,0Fh,028h,035h ; movapd xmm6, xmmword ptr [0x88bdb0]
dd offset unk_88bdb0
mulpd xmm1, xmm7
addpd xmm2, xmm1
pshufd xmm1, xmm2, 0EEh
mulsd xmm2, xmm7
addsd xmm2, xmm1
addsd xmm2, xmm4
movlpd xmm4, qword ptr ds:[unk_88bdd0]
movd xmm1, edx
sub edx, 01FF80h
neg edx
sar edx, 7
add edx, 2
mov eax, edx
and eax, 020h
add edx, eax
xorpd xmm7, xmm7
mov eax, 03F80h
pinsrw xmm7, eax, 3
mulsd xmm2, qword ptr [esp + 014h]
mulsd xmm0, xmm7
psllq xmm1, 02Dh
pshufd xmm1, xmm1, 044h
db 066h,0Fh,028h,03Dh ; movapd xmm7, xmmword ptr [0x88bdc0]
dd offset unk_88bdc0
addsd xmm5, xmm2
mulpd xmm3, xmm1
addsd xmm0, xmm5
unpcklpd xmm0, xmm0
mulpd xmm6, xmm0
mulsd xmm4, xmm0
mulpd xmm0, xmm0
addpd xmm7, xmm6
mulpd xmm7, xmm0
mulsd xmm0, xmm3
pshufd xmm6, xmm7, 0EEh
mulsd xmm0, xmm7
pshufd xmm5, xmm3, 0EEh
mulsd xmm6, xmm3
mulsd xmm4, xmm3
movd xmm7, ecx
psllq xmm7, 02Dh
movd xmm2, edx
pcmpeqd xmm1, xmm1
psllq xmm1, xmm2
addsd xmm0, xmm5
addsd xmm0, xmm6
andpd xmm1, xmm3
addsd xmm0, xmm4
xorpd xmm6, xmm6
pcmpeqd xmm4, xmm4
psllq xmm4, xmm2
subsd xmm3, xmm1
db 0F2h,0Fh,010h,0D1h ; movsd xmm2, xmm1
addsd xmm1, xmm0
andpd xmm1, xmm4
pinsrw xmm6, edi, 3
pop edi
subsd xmm2, xmm1
addsd xmm0, xmm2
addsd xmm0, xmm3
cmp esi, 0
jg short SCALE2
pop esi
mulsd xmm0, xmm7
mulsd xmm1, xmm7
addsd xmm0, xmm1
mulsd xmm6, xmm0
addsd xmm0, xmm6
pextrw eax, xmm0, 3
and eax, 07FF0h
mov edx, 018h
cmp eax, 07FF0h
je near ptr CALL_LIBM_ERROR_0
mov edx, 019h
cmp eax, 0
je near ptr CALL_LIBM_ERROR_0
sub esp, 010h
movlpd qword ptr [esp + 4], xmm0
fld qword ptr [esp + 4]
add esp, 010h
ret
SCALE2:
pop esi
addsd xmm0, xmm1
mulsd xmm0, xmm7
mulsd xmm6, xmm0
addsd xmm0, xmm6
pextrw eax, xmm0, 3
and eax, 07FF0h
mov edx, 018h
cmp eax, 07FF0h
je near ptr CALL_LIBM_ERROR_0
mov edx, 019h
cmp eax, 0
je near ptr CALL_LIBM_ERROR_0
sub esp, 010h
movlpd qword ptr [esp + 4], xmm0
fld qword ptr [esp + 4]
add esp, 010h
ret
RET_ZERO_UF:
movlpd xmm0, qword ptr ds:[unk_88be08]
movd xmm1, ecx
mulsd xmm0, xmm0
psllq xmm1, 02Dh
orpd xmm0, xmm1
mov edx, 019h
jmp near ptr CALL_LIBM_ERROR_0
RET_INF_OF:
mov edx, 018h
cmp ecx, 0
je short RET_INF_OF2
movlpd xmm0, qword ptr ds:[unk_88bdf8]
jmp near ptr CALL_LIBM_ERROR_0
RET_INF_OF2:
movlpd xmm0, qword ptr ds:[unk_88bdf0]
jmp near ptr CALL_LIBM_ERROR_0
RETURN_ONE:
pshufd xmm4, xmm1, 044h
mulpd xmm4, xmm6
pextrw eax, xmm4, 3
and eax, 07FF0h
mov edx, 040A0h
sub edx, eax
sub eax, 03C70h
or edx, eax
cmp edx, 080000000h
jb near ptr BACK_XY_CHECK
CONT_OF_UF:
cmp eax, 080000000h
jb short OF_UF
RET_ONE2:
or ecx, 01FF80h
movd xmm0, ecx
psllq xmm0, 02Dh
sub esp, 010h
movlpd qword ptr [esp + 4], xmm0
fld qword ptr [esp + 4]
add esp, 010h
ret
OF_UF:
movlpd xmm4, qword ptr [esp + 4]
pextrw edx, xmm4, 3
and edx, 07FF0h
sub edx, 03FF0h
pextrw eax, xmm1, 3
xor eax, edx
and eax, 08000h
cmp eax, 0
jne near ptr RET_ZERO_UF
jmp near ptr RET_INF_OF
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
mov byte ptr [ebp - 090h], 0FEh
or ch, ch
db 075h,04Bh ; jne 0x82a726
fxch st(1)
loc_82a6dd:
fyl2x
db 0EBh,0Dh ; jmp 0x82a6ee
.text ends
end
