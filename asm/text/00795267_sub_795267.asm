.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
extern __CIacos:near
extern __CIasin:near
extern __CIexp:near
extern __CIpow:near
extern __finite:near
extern __fpclass:near
extern __ftol:near
extern __isnan:near
extern _ceil:near
extern _floor:near
extern aDivisionByZe_0:byte
extern aImaginarySquar:byte
extern aIndefiniteAcos:byte
extern aIndefiniteAsin:byte
extern aIndefinitePowe:byte
extern aInfiniteIndefi:byte
extern sub_7921dc:near
extern sub_793005:near
extern sub_794fac:near
extern sub_79753c:near
extern sub_825db8:near
extern sub_825dc2:near
extern sub_825dc9:near
extern unk_859060:byte
extern unk_859ea8:byte
extern unk_859ef8:byte
extern unk_85a310:byte
extern unk_862d10:byte
extern unk_86f988:byte
extern unk_86f990:byte
extern unk_87a9c8:byte
extern unk_87aa28:byte
extern unk_87aa30:byte
extern unknown_libname_37:near
public sub_795267
public loc_795288
public loc_7952db
public loc_79534e
public loc_79537b
public loc_795396
public loc_7953b9
public loc_7953c3
public loc_7953d5
public loc_7953e7
public loc_7953fc
public loc_79541a
public loc_795436
public loc_79544d
public loc_795462
public loc_79547e
public loc_795485
public loc_79549a
public loc_7954b6
public loc_7954bd
public loc_7954d2
public loc_7954f0
public loc_79550c
public loc_795523
public loc_795535
public loc_795549
public loc_795562
public loc_795577
public loc_79558a
public loc_7955a8
public loc_7955cc
public loc_7955e3
public loc_7955f2
public loc_7955f4
public loc_795607
public loc_795619
public loc_79562b
public loc_79563e
public loc_795655
public loc_795693
public loc_7956a0
public loc_7956af
public loc_7956bc
public loc_7956cb
public loc_7956dd
public loc_7956f3
public loc_795820
public loc_795822
public loc_795824
public loc_79582c
public loc_79586c
public loc_79587d
public loc_795882
public loc_79588a
public loc_79589d
public loc_7958b0
public loc_7958b4
public loc_7958ce
public loc_7958e4
public loc_795909
public loc_79591c
public loc_795933
public loc_795946
public loc_795963
public loc_79597a
public loc_79599b
public loc_7959ac
public loc_7959ba
public loc_7959cd
public loc_7959eb
public loc_795a0a
public loc_795a31
public loc_795a4e
public loc_795a63
public loc_795a87
public loc_795a89
public loc_795a99
public loc_795aa6
public loc_795ab5
public loc_795ac8
public loc_795adf
public loc_795ae1
public loc_795af0
public loc_795b03
public loc_795b1a
public loc_795b1c
public loc_795b2b
public loc_795b3e
public loc_795b55
public loc_795b57
public loc_795b66
public loc_795b85
public loc_795ba8
public loc_795bba
public loc_795bcf
public loc_795bf1
public loc_795c0d
public loc_795c6b
public loc_795c82
public loc_795cad
public loc_795cc6
public loc_795cea
public loc_795d15
public loc_795d31
public loc_795d55
public loc_795d80
public loc_795d9c
public loc_795db6
public loc_795dc7
public loc_795dc9
public loc_795dd9
public loc_795df3
public loc_795e04
public loc_795e06
public loc_795e16
public loc_795e28
public loc_795e3e
public loc_795e50
public loc_795e66
public loc_795e88
public loc_795e8e
public loc_795ec6
public loc_795edf
public loc_795ef6
public loc_795f0a
public loc_795f1c
public loc_795f2c
public loc_795f3a
public loc_795f57
public loc_795f5d
public loc_795f65
public loc_795f74
public loc_795f86
public loc_795fa5
public loc_795fe8
public loc_795ff5
public loc_796007
public loc_79601d
public loc_796039
public loc_79605e
public loc_796075
public loc_796093
public loc_7960a5
public loc_7960d3
public loc_7960e2
public loc_7960ff
public loc_796118
public loc_79612b
public loc_79614e
public loc_796165
public loc_796190
public loc_7961b7
public loc_7961d4
public loc_7961e6
public loc_7961fa
public loc_79620e
public loc_796211
public loc_79621e
public loc_796236
public loc_796248
public loc_796256
public loc_796258
public loc_796265
public loc_796277
public loc_796289
public loc_79629c
public loc_7962b3
public loc_7962d5
public loc_7962e6
public loc_7962eb
public loc_7962fb
public loc_796326
public loc_796333
public loc_79634a
public loc_796375
public loc_79638c
public loc_7963a6
public loc_7963b6
public loc_7963b8
public loc_7963c8
public loc_7963da
public loc_7963ee
public loc_796401
public loc_796413
public loc_79641b
public loc_79642f
public loc_796437
public loc_79646a
public loc_79647a
public loc_7964a8
public loc_7964ae
public loc_7964c4
public loc_7964ea
public loc_7964ee
public loc_7964f3
public loc_7964f5
public loc_79650b
public loc_796510
public loc_796515
public loc_796605
.text segment byte public use32 'CODE'
sub_795267:
push ebp
mov ebp, esp
sub esp, 064h
push ebx
mov ebx, dword ptr [ebp + 8]
test ebx, ebx
mov dword ptr [ebp - 8], ecx
jne short loc_795288
cmp dword ptr [ebp + 0Ch], ebx
db 0Fh,085h,08Ah,012h,00h,00h ; jne 0x79650b
xor eax, eax
db 0E9h,088h,012h,00h,00h ; jmp 0x796510
loc_795288:
cmp dword ptr [ebx + 4], 0Ch
db 0Fh,085h,079h,012h,00h,00h ; jne 0x79650b
mov edx, dword ptr [ebx + 014h]
imul edx, dword ptr [ebx + 018h]
cmp dword ptr [ebx + 01Ch], 01Ah
mov dword ptr [ebp - 4], edx
db 0Fh,085h,065h,012h,00h,00h ; jne 0x79650b
xor eax, eax
push esi
push edi
lea edi, [ebp - 054h]
stosd
stosd
stosd
stosd
mov ecx, dword ptr [ebx + 024h]
xor eax, eax
lea edi, [ebp - 064h]
stosd
stosd
stosd
stosd
xor eax, eax
lea edi, [ebp - 044h]
stosd
stosd
mov dword ptr [ebp - 034h], ecx
mov ecx, dword ptr [ecx + 8]
test ecx, ecx
stosd
stosd
mov dword ptr [ebp - 014h], ecx
je near ptr loc_795396
and dword ptr [ebp - 0Ch], 0
loc_7952db:
mov eax, dword ptr [ebp - 014h]
mov ecx, dword ptr [eax + 8]
test ecx, ecx
je near ptr loc_79537b
cmp dword ptr [ecx + 4], 0Ch
jne near ptr loc_79537b
mov eax, dword ptr [ecx + 018h]
imul eax, dword ptr [ecx + 014h]
mov edx, dword ptr [ebp - 0Ch]
lea ebx, [ebp + edx*1 - 064h]
mov dword ptr [ebx], eax
shl eax, 4
lea esi, [ebp + edx*1 - 054h]
push eax
mov dword ptr [esi], ecx
call near ptr _Znwj
mov edi, eax
test edi, edi
mov eax, dword ptr [ebp - 0Ch]
pop ecx
mov dword ptr [ebp + eax*1 - 044h], edi
db 0Fh,084h,095h,00h,00h,00h ; je 0x7953b9
mov ecx, dword ptr [ebp - 8]
push edi
push dword ptr [esi]
call near ptr sub_79753c
mov esi, eax
test esi, esi
db 0Fh,08Ch,0BAh,011h,00h,00h ; jl 0x7964f3
and dword ptr [ebp - 010h], 0
cmp dword ptr [ebx], 0
jbe short loc_79537b
mov eax, dword ptr [ebp + 8]
add eax, 030h
mov dword ptr [ebp - 02Ch], eax
lea edx, [edi + 8]
loc_79534e:
push dword ptr [ebp - 02Ch]
mov ecx, dword ptr [ebp - 8]
push edi
push edx
call near ptr sub_793005
mov esi, eax
test esi, esi
db 0Fh,08Ch,08Eh,011h,00h,00h ; jl 0x7964f3
inc dword ptr [ebp - 010h]
mov eax, dword ptr [ebp - 010h]
mov dword ptr [edi], 3
add edi, 010h
add edx, 010h
cmp eax, dword ptr [ebx]
jb short loc_79534e
loc_79537b:
mov eax, dword ptr [ebp - 014h]
mov eax, dword ptr [eax + 0Ch]
add dword ptr [ebp - 0Ch], 4
test eax, eax
mov dword ptr [ebp - 014h], eax
jne near ptr loc_7952db
mov ebx, dword ptr [ebp + 8]
mov edx, dword ptr [ebp - 4]
loc_795396:
mov eax, dword ptr [ebx + 020h]
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [eax + 018h]
cmp eax, 055h
db 0Fh,087h,046h,011h,00h,00h ; ja 0x7964ee
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x796605]
dd offset loc_796605
mov esi, dword ptr [ebp + 0Ch]
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x796515]
dd offset loc_796515
loc_7953b9:
mov esi, 08007000Eh
jmp near ptr loc_7964f3
loc_7953c3:
test edx, edx
jbe near ptr loc_795824
mov ecx, dword ptr [ebp - 044h]
lea eax, [esi + 8]
sub ecx, esi
mov edi, edx
loc_7953d5:
fld qword ptr [ecx + eax*1]
fabs
fstp qword ptr [eax]
add eax, 010h
dec edi
jne short loc_7953d5
jmp near ptr loc_795824
loc_7953e7:
test edx, edx
jbe near ptr loc_795824
mov eax, dword ptr [ebp - 044h]
mov ebx, esi
lea edi, [eax + 8]
sub ebx, eax
mov dword ptr [ebp + 0Ch], edx
loc_7953fc:
fld qword ptr [edi]
fcomp qword ptr ds:[unk_862d10]
fnstsw ax
test ah, 5
jnp short loc_79541a
fld qword ptr [edi]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 041h
jne short loc_795436
loc_79541a:
mov eax, dword ptr [ebp + 8]
push offset aIndefiniteAcos
push 0BFEh
add eax, 030h
push eax
push dword ptr [ebp - 8]
call near ptr sub_7921dc
add esp, 010h
loc_795436:
fld qword ptr [edi]
call near ptr __CIacos
fstp qword ptr [ebx + edi*1]
add edi, 010h
dec dword ptr [ebp + 0Ch]
jne short loc_7953fc
jmp near ptr loc_796413
loc_79544d:
fld1
xor edi, edi
test edx, edx
fstp qword ptr [esi + 8]
jbe near ptr loc_795824
mov ecx, dword ptr [ebp - 044h]
add ecx, 8
loc_795462:
fld qword ptr [ecx]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 044h
jnp short loc_79547e
inc edi
add ecx, 010h
cmp edi, edx
jb short loc_795462
jmp near ptr loc_795824
loc_79547e:
fldz
jmp near ptr loc_79587d
loc_795485:
fldz
xor edi, edi
test edx, edx
fstp qword ptr [esi + 8]
jbe near ptr loc_795824
mov ecx, dword ptr [ebp - 044h]
add ecx, 8
loc_79549a:
fld qword ptr [ecx]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 044h
jp short loc_7954b6
inc edi
add ecx, 010h
cmp edi, edx
jb short loc_79549a
jmp near ptr loc_795824
loc_7954b6:
fld1
jmp near ptr loc_79587d
loc_7954bd:
test edx, edx
jbe near ptr loc_795824
mov eax, dword ptr [ebp - 044h]
mov ebx, esi
lea edi, [eax + 8]
sub ebx, eax
mov dword ptr [ebp + 0Ch], edx
loc_7954d2:
fld qword ptr [edi]
fcomp qword ptr ds:[unk_862d10]
fnstsw ax
test ah, 5
jnp short loc_7954f0
fld qword ptr [edi]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 041h
jne short loc_79550c
loc_7954f0:
mov eax, dword ptr [ebp + 8]
push offset aIndefiniteAsin
push 0BFFh
add eax, 030h
push eax
push dword ptr [ebp - 8]
call near ptr sub_7921dc
add esp, 010h
loc_79550c:
fld qword ptr [edi]
call near ptr __CIasin
fstp qword ptr [edi + ebx*1]
add edi, 010h
dec dword ptr [ebp + 0Ch]
jne short loc_7954d2
jmp near ptr loc_796413
loc_795523:
test edx, edx
jbe near ptr loc_795824
mov ecx, dword ptr [ebp - 044h]
lea eax, [esi + 8]
sub ecx, esi
mov edi, edx
loc_795535:
fld qword ptr [eax + ecx*1]
fld1
fpatan
fstp qword ptr [eax]
add eax, 010h
dec edi
jne short loc_795535
jmp near ptr loc_795824
loc_795549:
test edx, edx
jbe near ptr loc_795824
mov edi, dword ptr [ebp - 040h]
mov ecx, dword ptr [ebp - 044h]
sub ecx, edi
mov ebx, esi
lea eax, [edi + 8]
sub ebx, edi
mov edi, edx
loc_795562:
fld qword ptr [ecx + eax*1]
fld qword ptr [eax]
fpatan
fstp qword ptr [ebx + eax*1]
add eax, 010h
dec edi
jne short loc_795562
jmp near ptr loc_795824
loc_795577:
test edx, edx
jbe near ptr loc_795824
mov ebx, dword ptr [ebp - 044h]
lea edi, [esi + 8]
sub ebx, esi
mov dword ptr [ebp + 0Ch], edx
loc_79558a:
fld qword ptr [edi + ebx*1]
push ecx
push ecx
fstp qword ptr [esp]
call near ptr _ceil
fstp qword ptr [edi]
pop ecx
add edi, 010h
dec dword ptr [ebp + 0Ch]
pop ecx
jne short loc_79558a
jmp near ptr loc_796413
loc_7955a8:
test edx, edx
jbe near ptr loc_795824
mov eax, dword ptr [ebp - 03Ch]
mov ebx, dword ptr [ebp - 044h]
mov edi, dword ptr [ebp - 040h]
sub ebx, eax
mov dword ptr [ebp + 0Ch], esi
sub edi, eax
sub dword ptr [ebp + 0Ch], eax
lea ecx, [eax + 8]
mov dword ptr [ebp - 0Ch], ebx
mov dword ptr [ebp - 018h], edx
loc_7955cc:
mov eax, dword ptr [ebp - 0Ch]
lea ebx, [eax + ecx*1]
fld qword ptr [ebx]
fcomp qword ptr [edi + ecx*1]
fnstsw ax
test ah, 5
jp short loc_7955e3
fld qword ptr [edi + ecx*1]
jmp short loc_7955f4
loc_7955e3:
fld qword ptr [ebx]
fcomp qword ptr [ecx]
fnstsw ax
test ah, 041h
jne short loc_7955f2
fld qword ptr [ecx]
jmp short loc_7955f4
loc_7955f2:
fld qword ptr [ebx]
loc_7955f4:
mov eax, dword ptr [ebp + 0Ch]
fstp qword ptr [eax + ecx*1]
add ecx, 010h
dec dword ptr [ebp - 018h]
jne short loc_7955cc
jmp near ptr loc_795824
loc_795607:
test edx, edx
jbe near ptr loc_795824
mov ecx, dword ptr [ebp - 044h]
lea eax, [esi + 8]
sub ecx, esi
mov edi, edx
loc_795619:
fld qword ptr [eax + ecx*1]
fcos
fstp qword ptr [eax]
add eax, 010h
dec edi
jne short loc_795619
jmp near ptr loc_795824
loc_79562b:
test edx, edx
jbe near ptr loc_795824
mov ebx, dword ptr [ebp - 044h]
lea edi, [esi + 8]
sub ebx, esi
mov dword ptr [ebp + 0Ch], edx
loc_79563e:
fld qword ptr [edi + ebx*1]
call near ptr sub_825dc2
fstp qword ptr [edi]
add edi, 010h
dec dword ptr [ebp + 0Ch]
jne short loc_79563e
jmp near ptr loc_796413
loc_795655:
mov ecx, dword ptr [ebp - 044h]
mov eax, dword ptr [ebp - 040h]
fld qword ptr [ecx + 018h]
fmul qword ptr [eax + 028h]
fld qword ptr [ecx + 028h]
fmul qword ptr [eax + 018h]
fsubp st(1), st(0)
fstp qword ptr [esi + 8]
fld qword ptr [ecx + 028h]
fmul qword ptr [eax + 8]
fld qword ptr [eax + 028h]
fmul qword ptr [ecx + 8]
fsubp st(1), st(0)
fstp qword ptr [esi + 018h]
fld qword ptr [eax + 018h]
fmul qword ptr [ecx + 8]
fld qword ptr [ecx + 018h]
fmul qword ptr [eax + 8]
fsubp st(1), st(0)
fstp qword ptr [esi + 028h]
jmp near ptr loc_795824
loc_795693:
test edx, edx
jbe near ptr loc_795824
lea eax, [esi + 8]
mov ecx, edx
loc_7956a0:
fldz
fstp qword ptr [eax]
add eax, 010h
dec ecx
jne short loc_7956a0
jmp near ptr loc_795824
loc_7956af:
test edx, edx
jbe near ptr loc_795824
lea eax, [esi + 8]
mov ecx, edx
loc_7956bc:
fldz
fstp qword ptr [eax]
add eax, 010h
dec ecx
jne short loc_7956bc
jmp near ptr loc_795824
loc_7956cb:
test edx, edx
jbe near ptr loc_795824
mov ecx, dword ptr [ebp - 044h]
lea eax, [esi + 8]
sub ecx, esi
mov edi, edx
loc_7956dd:
fld qword ptr [eax + ecx*1]
fmul qword ptr ds:[unk_87aa30]
fstp qword ptr [eax]
add eax, 010h
dec edi
jne short loc_7956dd
jmp near ptr loc_795824
loc_7956f3:
mov eax, dword ptr [ebp - 054h]
mov eax, dword ptr [eax + 014h]
dec eax
je near ptr loc_795882
dec eax
je near ptr loc_79586c
dec eax
je near ptr loc_79582c
dec eax
jne near ptr loc_7964ee
mov eax, dword ptr [ebp - 044h]
fld qword ptr [eax + 0A8h]
fmul qword ptr [eax + 0F8h]
fld qword ptr [eax + 0B8h]
fmul qword ptr [eax + 0E8h]
fsubp st(1), st(0)
fld qword ptr [eax + 0F8h]
fmul qword ptr [eax + 098h]
fld qword ptr [eax + 0D8h]
fmul qword ptr [eax + 0B8h]
fsubp st(1), st(0)
fld qword ptr [eax + 098h]
fmul qword ptr [eax + 0E8h]
fld qword ptr [eax + 0A8h]
fmul qword ptr [eax + 0D8h]
fsubp st(1), st(0)
fld qword ptr [eax + 0F8h]
fmul qword ptr [eax + 088h]
fld qword ptr [eax + 0B8h]
fmul qword ptr [eax + 0C8h]
fsubp st(1), st(0)
fld qword ptr [eax + 0E8h]
fmul qword ptr [eax + 088h]
fld qword ptr [eax + 0A8h]
fmul qword ptr [eax + 0C8h]
fsubp st(1), st(0)
fld qword ptr [eax + 0D8h]
fmul qword ptr [eax + 088h]
fld qword ptr [eax + 098h]
fmul qword ptr [eax + 0C8h]
fsubp st(1), st(0)
fstp qword ptr [ebp - 030h]
fld st(4)
fmul qword ptr [eax + 058h]
fld st(4)
fmul qword ptr [eax + 068h]
fsubp st(1), st(0)
fld st(3)
fmul qword ptr [eax + 078h]
faddp st(1), st(0)
fmul qword ptr [eax + 8]
fld st(5)
fmul qword ptr [eax + 048h]
fld st(3)
fmul qword ptr [eax + 068h]
fsubp st(1), st(0)
fld st(2)
fmul qword ptr [eax + 078h]
faddp st(1), st(0)
fmul qword ptr [eax + 018h]
fsubp st(1), st(0)
fld st(4)
fmul qword ptr [eax + 048h]
fld st(3)
fmul qword ptr [eax + 058h]
fsubp st(1), st(0)
fld qword ptr [ebp - 030h]
fmul qword ptr [eax + 078h]
faddp st(1), st(0)
fmul qword ptr [eax + 028h]
faddp st(1), st(0)
fld st(3)
fmul qword ptr [eax + 048h]
fld st(2)
fmul qword ptr [eax + 058h]
fsubp st(1), st(0)
fld qword ptr [ebp - 030h]
fmul qword ptr [eax + 068h]
faddp st(1), st(0)
fmul qword ptr [eax + 038h]
fsubp st(1), st(0)
fstp qword ptr [esi + 8]
fstp st(0)
fstp st(0)
fstp st(0)
loc_795820:
fstp st(0)
loc_795822:
fstp st(0)
loc_795824:
mov eax, dword ptr [ebp - 034h]
jmp near ptr loc_7964ae
loc_79582c:
mov eax, dword ptr [ebp - 044h]
lea ecx, [eax + 088h]
fld qword ptr [ecx]
fmul qword ptr [eax + 048h]
fld qword ptr [eax + 058h]
fmul qword ptr [eax + 078h]
fsubp st(1), st(0)
fmul qword ptr [eax + 8]
fld qword ptr [eax + 038h]
fmul qword ptr [ecx]
fld qword ptr [eax + 058h]
fmul qword ptr [eax + 068h]
fsubp st(1), st(0)
fmul qword ptr [eax + 018h]
fsubp st(1), st(0)
fld qword ptr [eax + 038h]
fmul qword ptr [eax + 078h]
fld qword ptr [eax + 048h]
fmul qword ptr [eax + 068h]
fsubp st(1), st(0)
fmul qword ptr [eax + 028h]
faddp st(1), st(0)
jmp short loc_79587d
loc_79586c:
mov eax, dword ptr [ebp - 044h]
fld qword ptr [eax + 038h]
fmul qword ptr [eax + 8]
fld qword ptr [eax + 028h]
fmul qword ptr [eax + 018h]
fsubp st(1), st(0)
loc_79587d:
fstp qword ptr [esi + 8]
jmp short loc_795824
loc_795882:
mov eax, dword ptr [ebp - 044h]
fld qword ptr [eax + 8]
jmp short loc_79587d
loc_79588a:
test edx, edx
fldz
jbe short loc_7958b0
mov edi, dword ptr [ebp - 040h]
mov ecx, dword ptr [ebp - 044h]
lea eax, [edi + 8]
sub ecx, edi
mov edi, edx
loc_79589d:
fld qword ptr [eax + ecx*1]
fsub qword ptr [eax]
add eax, 010h
dec edi
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fstp st(0)
jne short loc_79589d
loc_7958b0:
fsqrt
jmp short loc_79587d
loc_7958b4:
test edx, edx
fldz
fstp qword ptr [esi + 8]
jbe near ptr loc_795824
mov edi, dword ptr [ebp - 044h]
mov ecx, dword ptr [ebp - 040h]
lea eax, [edi + 8]
sub ecx, edi
mov edi, edx
loc_7958ce:
fld qword ptr [ecx + eax*1]
fmul qword ptr [eax]
add eax, 010h
dec edi
fadd qword ptr [esi + 8]
fstp qword ptr [esi + 8]
jne short loc_7958ce
jmp near ptr loc_795824
loc_7958e4:
mov eax, dword ptr [ebp - 040h]
fld1
mov ecx, dword ptr [ebp - 044h]
fstp qword ptr [esi + 8]
fld qword ptr [eax + 018h]
fmul qword ptr [ecx + 018h]
fstp qword ptr [esi + 018h]
fld qword ptr [ecx + 028h]
fstp qword ptr [esi + 028h]
fld qword ptr [eax + 038h]
fstp qword ptr [esi + 038h]
jmp near ptr loc_795824
loc_795909:
test edx, edx
jbe near ptr loc_795824
mov ebx, dword ptr [ebp - 044h]
lea edi, [esi + 8]
sub ebx, esi
mov dword ptr [ebp + 0Ch], edx
loc_79591c:
fld qword ptr [ebx + edi*1]
call near ptr __CIexp
fstp qword ptr [edi]
add edi, 010h
dec dword ptr [ebp + 0Ch]
jne short loc_79591c
jmp near ptr loc_796413
loc_795933:
test edx, edx
jbe near ptr loc_795824
mov ebx, dword ptr [ebp - 044h]
lea edi, [esi + 8]
sub ebx, esi
mov dword ptr [ebp + 0Ch], edx
loc_795946:
fld qword ptr ds:[unk_86f990]
fld qword ptr [ebx + edi*1]
call near ptr __CIpow
fstp qword ptr [edi]
add edi, 010h
dec dword ptr [ebp + 0Ch]
jne short loc_795946
jmp near ptr loc_796413
loc_795963:
test edx, edx
fldz
jbe near ptr loc_795822
mov edi, dword ptr [ebp - 040h]
mov ecx, dword ptr [ebp - 03Ch]
lea eax, [edi + 8]
sub ecx, edi
mov edi, edx
loc_79597a:
fld qword ptr [ecx + eax*1]
fmul qword ptr [eax]
add eax, 010h
dec edi
faddp st(1), st(0)
jne short loc_79597a
test edx, edx
jbe near ptr loc_795822
mov eax, dword ptr [ebp - 044h]
mov edi, esi
lea ecx, [eax + 8]
sub edi, eax
mov ebx, edx
loc_79599b:
fcom qword ptr ds:[unk_859ef8]
fld qword ptr [ecx]
fnstsw ax
test ah, 5
jnp short loc_7959ac
fchs
loc_7959ac:
fstp qword ptr [ecx + edi*1]
add ecx, 010h
dec ebx
jne short loc_79599b
jmp near ptr loc_795822
loc_7959ba:
test edx, edx
jbe near ptr loc_795824
mov ebx, dword ptr [ebp - 044h]
lea edi, [esi + 8]
sub ebx, esi
mov dword ptr [ebp + 0Ch], edx
loc_7959cd:
fld qword ptr [edi + ebx*1]
push ecx
push ecx
fstp qword ptr [esp]
call near ptr _floor
fstp qword ptr [edi]
pop ecx
add edi, 010h
dec dword ptr [ebp + 0Ch]
pop ecx
jne short loc_7959cd
jmp near ptr loc_796413
loc_7959eb:
test edx, edx
jbe near ptr loc_795824
mov eax, dword ptr [ebp - 040h]
mov ebx, dword ptr [ebp - 044h]
sub ebx, eax
mov dword ptr [ebp + 0Ch], esi
sub dword ptr [ebp + 0Ch], eax
lea edi, [eax + 8]
mov eax, dword ptr [ebp - 4]
mov dword ptr [ebp - 018h], eax
loc_795a0a:
fldz
fcomp qword ptr [edi]
fnstsw ax
test ah, 044h
jp short loc_795a31
mov eax, dword ptr [ebp + 8]
push offset aDivisionByZe_0
push 0BD9h
add eax, 030h
push eax
push dword ptr [ebp - 8]
call near ptr sub_7921dc
add esp, 010h
loc_795a31:
fld qword ptr [ebx + edi*1]
fld qword ptr [edi]
call near ptr unknown_libname_37
mov eax, dword ptr [ebp + 0Ch]
fstp qword ptr [eax + edi*1]
add edi, 010h
dec dword ptr [ebp - 018h]
jne short loc_795a0a
jmp near ptr loc_796413
loc_795a4e:
test edx, edx
jbe near ptr loc_795824
mov eax, dword ptr [ebp - 044h]
mov ebx, esi
lea edi, [eax + 8]
sub ebx, eax
mov dword ptr [ebp + 0Ch], edx
loc_795a63:
fld qword ptr [edi]
push ecx
push ecx
fstp qword ptr [esp]
call near ptr __finite
test eax, eax
pop ecx
pop ecx
je short loc_795a87
fld qword ptr [edi]
push ecx
push ecx
fstp qword ptr [esp]
call near ptr _floor
fsubr qword ptr [edi]
pop ecx
pop ecx
jmp short loc_795a89
loc_795a87:
fldz
loc_795a89:
fstp qword ptr [edi + ebx*1]
add edi, 010h
dec dword ptr [ebp + 0Ch]
jne short loc_795a63
jmp near ptr loc_796413
loc_795a99:
test edx, edx
jbe near ptr loc_795824
lea eax, [esi + 8]
mov ecx, edx
loc_795aa6:
fldz
fstp qword ptr [eax]
add eax, 010h
dec ecx
jne short loc_795aa6
jmp near ptr loc_795824
loc_795ab5:
test edx, edx
jbe near ptr loc_795824
mov ebx, dword ptr [ebp - 044h]
lea edi, [esi + 8]
sub ebx, esi
mov dword ptr [ebp + 0Ch], edx
loc_795ac8:
fld qword ptr [edi + ebx*1]
push ecx
push ecx
fstp qword ptr [esp]
call near ptr __finite
test eax, eax
pop ecx
pop ecx
je short loc_795adf
fld1
jmp short loc_795ae1
loc_795adf:
fldz
loc_795ae1:
fstp qword ptr [edi]
add edi, 010h
dec dword ptr [ebp + 0Ch]
jne short loc_795ac8
jmp near ptr loc_796413
loc_795af0:
test edx, edx
jbe near ptr loc_795824
mov ebx, dword ptr [ebp - 044h]
lea edi, [esi + 8]
sub ebx, esi
mov dword ptr [ebp + 0Ch], edx
loc_795b03:
fld qword ptr [edi + ebx*1]
push ecx
push ecx
fstp qword ptr [esp]
call near ptr __finite
test eax, eax
pop ecx
pop ecx
je short loc_795b1a
fldz
jmp short loc_795b1c
loc_795b1a:
fld1
loc_795b1c:
fstp qword ptr [edi]
add edi, 010h
dec dword ptr [ebp + 0Ch]
jne short loc_795b03
jmp near ptr loc_796413
loc_795b2b:
test edx, edx
jbe near ptr loc_795824
mov ebx, dword ptr [ebp - 044h]
lea edi, [esi + 8]
sub ebx, esi
mov dword ptr [ebp + 0Ch], edx
loc_795b3e:
fld qword ptr [edi + ebx*1]
push ecx
push ecx
fstp qword ptr [esp]
call near ptr __isnan
test eax, eax
pop ecx
pop ecx
je short loc_795b55
fld1
jmp short loc_795b57
loc_795b55:
fldz
loc_795b57:
fstp qword ptr [edi]
add edi, 010h
dec dword ptr [ebp + 0Ch]
jne short loc_795b3e
jmp near ptr loc_796413
loc_795b66:
test edx, edx
jbe near ptr loc_795824
mov eax, dword ptr [ebp - 044h]
mov ebx, dword ptr [ebp - 040h]
sub ebx, eax
mov dword ptr [ebp + 0Ch], esi
sub dword ptr [ebp + 0Ch], eax
lea edi, [eax + 8]
mov eax, dword ptr [ebp - 4]
mov dword ptr [ebp - 018h], eax
loc_795b85:
fld qword ptr ds:[unk_86f990]
fld qword ptr [edi + ebx*1]
call near ptr __CIpow
fmul qword ptr [edi]
mov eax, dword ptr [ebp + 0Ch]
fstp qword ptr [edi + eax*1]
add edi, 010h
dec dword ptr [ebp - 018h]
jne short loc_795b85
jmp near ptr loc_796413
loc_795ba8:
test edx, edx
fldz
jbe near ptr loc_7958b0
mov eax, dword ptr [ebp - 044h]
add eax, 8
mov ecx, edx
loc_795bba:
fld qword ptr [eax]
add eax, 010h
dec ecx
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fstp st(0)
jne short loc_795bba
jmp near ptr loc_7958b0
loc_795bcf:
test edx, edx
jbe near ptr loc_795824
mov ecx, dword ptr [ebp - 044h]
mov edi, dword ptr [ebp - 03Ch]
mov edx, dword ptr [ebp - 040h]
sub edx, edi
sub edi, ecx
mov ebx, esi
lea eax, [ecx + 8]
sub ebx, ecx
mov ecx, dword ptr [ebp - 4]
mov dword ptr [ebp + 0Ch], ecx
loc_795bf1:
lea ecx, [edi + eax*1]
fld qword ptr [ecx + edx*1]
fsub qword ptr [eax]
fmul qword ptr [ecx]
fadd qword ptr [eax]
fstp qword ptr [eax + ebx*1]
add eax, 010h
dec dword ptr [ebp + 0Ch]
jne short loc_795bf1
jmp near ptr loc_796413
loc_795c0d:
mov ecx, dword ptr [ebp - 044h]
fld1
fstp qword ptr [esi + 8]
fldz
fstp qword ptr [esi + 018h]
fldz
fstp qword ptr [esi + 028h]
fld1
fstp qword ptr [esi + 038h]
fld qword ptr [ecx + 8]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jne near ptr loc_795824
fld qword ptr [ecx + 8]
mov ecx, dword ptr [ebp - 040h]
fstp qword ptr [esi + 018h]
fld qword ptr [ecx + 8]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jne near ptr loc_795824
mov eax, dword ptr [ebp - 03Ch]
fld qword ptr [ecx + 8]
fld qword ptr [eax + 8]
call near ptr __CIpow
fstp qword ptr [esi + 028h]
jmp near ptr loc_796413
loc_795c6b:
test edx, edx
jbe near ptr loc_795824
mov eax, dword ptr [ebp - 044h]
mov dword ptr [ebp + 0Ch], esi
sub dword ptr [ebp + 0Ch], eax
lea edi, [eax + 8]
mov dword ptr [ebp - 018h], edx
loc_795c82:
fld qword ptr [edi]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jp short loc_795cad
push offset aInfiniteIndefi
push 0BD8h
lea eax, [ebx + 030h]
push eax
push dword ptr [ebp - 8]
call near ptr sub_7921dc
mov edx, dword ptr [ebp - 4]
add esp, 010h
loc_795cad:
fldln2
mov eax, dword ptr [ebp + 0Ch]
fld qword ptr [edi]
fyl2x
fstp qword ptr [edi + eax*1]
add edi, 010h
dec dword ptr [ebp - 018h]
jne short loc_795c82
jmp near ptr loc_795824
loc_795cc6:
test edx, edx
jbe near ptr loc_795824
fldln2
mov eax, dword ptr [ebp - 044h]
fld qword ptr ds:[unk_859ea8]
mov dword ptr [ebp + 0Ch], esi
sub dword ptr [ebp + 0Ch], eax
lea edi, [eax + 8]
mov dword ptr [ebp - 018h], edx
fyl2x
fstp qword ptr [ebp - 030h]
loc_795cea:
fld qword ptr [edi]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jp short loc_795d15
push offset aInfiniteIndefi
push 0BD8h
lea eax, [ebx + 030h]
push eax
push dword ptr [ebp - 8]
call near ptr sub_7921dc
mov edx, dword ptr [ebp - 4]
add esp, 010h
loc_795d15:
fldln2
mov eax, dword ptr [ebp + 0Ch]
fld qword ptr [edi]
fyl2x
fdiv qword ptr [ebp - 030h]
fstp qword ptr [eax + edi*1]
add edi, 010h
dec dword ptr [ebp - 018h]
jne short loc_795cea
jmp near ptr loc_795824
loc_795d31:
test edx, edx
jbe near ptr loc_795824
fldln2
mov eax, dword ptr [ebp - 044h]
fld qword ptr ds:[unk_86f990]
mov dword ptr [ebp + 0Ch], esi
sub dword ptr [ebp + 0Ch], eax
lea edi, [eax + 8]
mov dword ptr [ebp - 018h], edx
fyl2x
fstp qword ptr [ebp - 030h]
loc_795d55:
fld qword ptr [edi]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jp short loc_795d80
push offset aInfiniteIndefi
push 0BD8h
lea eax, [ebx + 030h]
push eax
push dword ptr [ebp - 8]
call near ptr sub_7921dc
mov edx, dword ptr [ebp - 4]
add esp, 010h
loc_795d80:
fldln2
mov eax, dword ptr [ebp + 0Ch]
fld qword ptr [edi]
fyl2x
fdiv qword ptr [ebp - 030h]
fstp qword ptr [eax + edi*1]
add edi, 010h
dec dword ptr [ebp - 018h]
jne short loc_795d55
jmp near ptr loc_795824
loc_795d9c:
test edx, edx
jbe near ptr loc_795824
mov eax, dword ptr [ebp - 040h]
mov edi, dword ptr [ebp - 044h]
mov ebx, esi
sub edi, eax
lea ecx, [eax + 8]
sub ebx, eax
mov dword ptr [ebp + 0Ch], edx
loc_795db6:
fld qword ptr [edi + ecx*1]
fcomp qword ptr [ecx]
fnstsw ax
test ah, 041h
jne short loc_795dc7
fld qword ptr [edi + ecx*1]
jmp short loc_795dc9
loc_795dc7:
fld qword ptr [ecx]
loc_795dc9:
fstp qword ptr [ebx + ecx*1]
add ecx, 010h
dec dword ptr [ebp + 0Ch]
jne short loc_795db6
jmp near ptr loc_795824
loc_795dd9:
test edx, edx
jbe near ptr loc_795824
mov eax, dword ptr [ebp - 040h]
mov edi, dword ptr [ebp - 044h]
mov ebx, esi
sub edi, eax
lea ecx, [eax + 8]
sub ebx, eax
mov dword ptr [ebp + 0Ch], edx
loc_795df3:
fld qword ptr [edi + ecx*1]
fcomp qword ptr [ecx]
fnstsw ax
test ah, 5
jp short loc_795e04
fld qword ptr [edi + ecx*1]
jmp short loc_795e06
loc_795e04:
fld qword ptr [ecx]
loc_795e06:
fstp qword ptr [ebx + ecx*1]
add ecx, 010h
dec dword ptr [ebp + 0Ch]
jne short loc_795df3
jmp near ptr loc_795824
loc_795e16:
test edx, edx
jbe near ptr loc_795824
mov ecx, dword ptr [ebp - 040h]
lea eax, [esi + 8]
sub ecx, esi
mov edi, edx
loc_795e28:
fld qword ptr [ecx + eax*1]
mov ebx, dword ptr [ebp - 044h]
fmul qword ptr [ebx + 8]
fstp qword ptr [eax]
add eax, 010h
dec edi
jne short loc_795e28
jmp near ptr loc_795824
loc_795e3e:
test edx, edx
jbe near ptr loc_795824
mov ecx, dword ptr [ebp - 044h]
lea eax, [esi + 8]
sub ecx, esi
mov edi, edx
loc_795e50:
fld qword ptr [eax + ecx*1]
mov ebx, dword ptr [ebp - 040h]
fmul qword ptr [ebx + 8]
fstp qword ptr [eax]
add eax, 010h
dec edi
jne short loc_795e50
jmp near ptr loc_795824
loc_795e66:
mov eax, dword ptr [ebp - 050h]
mov ecx, dword ptr [eax + 010h]
mov edi, dword ptr [ecx + 010h]
cmp edi, 1
mov ecx, dword ptr [ebp - 054h]
mov ebx, dword ptr [ecx + 014h]
mov ecx, dword ptr [ecx + 018h]
mov dword ptr [ebp - 020h], ecx
jne short loc_795e88
mov edi, dword ptr [eax + 018h]
mov eax, dword ptr [eax + 014h]
jmp short loc_795e8e
loc_795e88:
mov edi, dword ptr [eax + 014h]
mov eax, dword ptr [eax + 018h]
loc_795e8e:
cmp ecx, edi
mov dword ptr [ebp - 01Ch], eax
jne near ptr loc_7964ee
mov edi, eax
imul edi, ebx
cmp edi, edx
jne near ptr loc_7964ee
test ebx, ebx
jbe near ptr loc_795824
mov edi, dword ptr [ebp - 044h]
shl ecx, 4
shl eax, 4
add edi, 8
mov dword ptr [ebp - 018h], edi
lea edi, [esi + 8]
mov dword ptr [ebp - 0Ch], edi
mov dword ptr [ebp - 02Ch], ebx
loc_795ec6:
mov edi, dword ptr [ebp - 01Ch]
test edi, edi
jbe short loc_795f1c
mov ebx, dword ptr [ebp - 040h]
add ebx, 8
mov dword ptr [ebp - 014h], ebx
mov ebx, dword ptr [ebp - 0Ch]
mov dword ptr [ebp - 010h], ebx
mov dword ptr [ebp - 028h], edi
loc_795edf:
cmp dword ptr [ebp - 020h], 0
fldz
jbe short loc_795f0a
mov ebx, dword ptr [ebp - 014h]
mov edi, dword ptr [ebp - 018h]
mov dword ptr [ebp + 0Ch], ebx
mov ebx, dword ptr [ebp - 020h]
mov dword ptr [ebp - 024h], ebx
loc_795ef6:
mov ebx, dword ptr [ebp + 0Ch]
fld qword ptr [ebx]
add dword ptr [ebp + 0Ch], eax
fmul qword ptr [edi]
add edi, 010h
dec dword ptr [ebp - 024h]
faddp st(1), st(0)
jne short loc_795ef6
loc_795f0a:
mov edi, dword ptr [ebp - 010h]
add dword ptr [ebp - 014h], 010h
fstp qword ptr [edi]
add dword ptr [ebp - 010h], 010h
dec dword ptr [ebp - 028h]
jne short loc_795edf
loc_795f1c:
add dword ptr [ebp - 0Ch], eax
add dword ptr [ebp - 018h], ecx
dec dword ptr [ebp - 02Ch]
jne short loc_795ec6
jmp near ptr loc_795824
loc_795f2c:
test edx, edx
fldz
mov ecx, dword ptr [ebp - 044h]
jbe short loc_795f57
lea eax, [ecx + 8]
mov edi, edx
loc_795f3a:
fld qword ptr [eax]
add eax, 010h
dec edi
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fstp st(0)
jne short loc_795f3a
fcom qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 044h
jp short loc_795f5d
loc_795f57:
fstp st(0)
fldz
jmp short loc_795f65
loc_795f5d:
fsqrt
fdivr qword ptr ds:[unk_85a310]
loc_795f65:
test edx, edx
jbe near ptr loc_795822
lea eax, [esi + 8]
sub ecx, esi
mov edi, edx
loc_795f74:
fld st(0)
fmul qword ptr [eax + ecx*1]
fstp qword ptr [eax]
add eax, 010h
dec edi
jne short loc_795f74
jmp near ptr loc_795822
loc_795f86:
test edx, edx
jbe near ptr loc_795824
mov eax, dword ptr [ebp - 040h]
mov ebx, dword ptr [ebp - 044h]
sub ebx, eax
mov dword ptr [ebp + 0Ch], esi
sub dword ptr [ebp + 0Ch], eax
lea edi, [eax + 8]
mov eax, dword ptr [ebp - 4]
mov dword ptr [ebp - 02Ch], eax
loc_795fa5:
fld qword ptr [edi + ebx*1]
fld qword ptr [edi]
call near ptr __CIpow
fld st(0)
mov eax, dword ptr [ebp + 0Ch]
push ecx
fstp qword ptr [edi + eax*1]
push ecx
fstp qword ptr [esp]
call near ptr __fpclass
test eax, eax
pop ecx
pop ecx
jle short loc_795fe8
cmp eax, 2
jg short loc_795fe8
mov eax, dword ptr [ebp + 8]
push offset aIndefinitePowe
push 0BD8h
add eax, 030h
push eax
push dword ptr [ebp - 8]
call near ptr sub_7921dc
add esp, 010h
loc_795fe8:
add edi, 010h
dec dword ptr [ebp - 02Ch]
jne short loc_795fa5
jmp near ptr loc_796413
loc_795ff5:
test edx, edx
jbe near ptr loc_795824
mov ecx, dword ptr [ebp - 044h]
lea eax, [esi + 8]
sub ecx, esi
mov edi, edx
loc_796007:
fld qword ptr [eax + ecx*1]
fmul qword ptr ds:[unk_87aa28]
fstp qword ptr [eax]
add eax, 010h
dec edi
jne short loc_796007
jmp near ptr loc_795824
loc_79601d:
test edx, edx
fldz
mov ecx, dword ptr [ebp - 040h]
mov edi, dword ptr [ebp - 044h]
jbe near ptr loc_795822
mov dword ptr [ebp + 0Ch], ecx
sub dword ptr [ebp + 0Ch], edi
lea eax, [edi + 8]
mov dword ptr [ebp - 02Ch], edx
loc_796039:
mov ebx, dword ptr [ebp + 0Ch]
fld qword ptr [eax + ebx*1]
fmul qword ptr [eax]
add eax, 010h
dec dword ptr [ebp - 02Ch]
faddp st(1), st(0)
jne short loc_796039
test edx, edx
jbe near ptr loc_795822
sub edi, ecx
mov ebx, esi
lea eax, [ecx + 8]
sub ebx, ecx
mov ecx, edx
loc_79605e:
fld st(0)
fmul qword ptr [eax]
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr qword ptr [edi + eax*1]
fstp qword ptr [ebx + eax*1]
add eax, 010h
dec ecx
jne short loc_79605e
jmp near ptr loc_795822
loc_796075:
test edx, edx
mov eax, dword ptr [ebp - 03Ch]
fld qword ptr [eax + 8]
mov ecx, dword ptr [ebp - 040h]
mov edi, dword ptr [ebp - 044h]
fldz
jbe short loc_7960a5
mov dword ptr [ebp + 0Ch], ecx
sub dword ptr [ebp + 0Ch], edi
lea eax, [edi + 8]
mov dword ptr [ebp - 02Ch], edx
loc_796093:
mov ebx, dword ptr [ebp + 0Ch]
fld qword ptr [eax + ebx*1]
fmul qword ptr [eax]
add eax, 010h
dec dword ptr [ebp - 02Ch]
faddp st(1), st(0)
jne short loc_796093
loc_7960a5:
fld st(0)
fmul st(0), st(1)
fsubr qword ptr ds:[unk_85a310]
fmul st(0), st(2)
fmul st(0), st(2)
fcom qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 5
jp short loc_7960e2
test edx, edx
fstp st(0)
fstp st(0)
fstp st(0)
jbe near ptr loc_795824
lea eax, [esi + 8]
mov ecx, edx
loc_7960d3:
fldz
fstp qword ptr [eax]
add eax, 010h
dec ecx
jne short loc_7960d3
jmp near ptr loc_795824
loc_7960e2:
test edx, edx
fsqrt
fld st(1)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(1)
jbe near ptr loc_795820
sub edi, ecx
mov ebx, esi
lea eax, [ecx + 8]
sub ebx, ecx
mov ecx, edx
loc_7960ff:
fld st(1)
fmul qword ptr [edi + eax*1]
fld st(1)
fmul qword ptr [eax]
fsubp st(1), st(0)
fstp qword ptr [ebx + eax*1]
add eax, 010h
dec ecx
jne short loc_7960ff
jmp near ptr loc_795820
loc_796118:
test edx, edx
jbe near ptr loc_795824
mov ebx, dword ptr [ebp - 044h]
lea edi, [esi + 8]
sub ebx, esi
mov dword ptr [ebp + 0Ch], edx
loc_79612b:
fld qword ptr [edi + ebx*1]
fadd qword ptr ds:[unk_859060]
call near ptr __ftol
mov dword ptr [ebp - 02Ch], eax
fild dword ptr [ebp - 02Ch]
fstp qword ptr [edi]
add edi, 010h
dec dword ptr [ebp + 0Ch]
jne short loc_79612b
jmp near ptr loc_796413
loc_79614e:
test edx, edx
jbe near ptr loc_795824
mov eax, dword ptr [ebp - 044h]
mov dword ptr [ebp + 0Ch], esi
sub dword ptr [ebp + 0Ch], eax
lea edi, [eax + 8]
mov dword ptr [ebp - 02Ch], edx
loc_796165:
fld qword ptr [edi]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 5
jp short loc_796190
push offset aImaginarySquar
push 0BD7h
lea eax, [ebx + 030h]
push eax
push dword ptr [ebp - 8]
call near ptr sub_7921dc
mov edx, dword ptr [ebp - 4]
add esp, 010h
loc_796190:
fldz
fcomp qword ptr [edi]
fnstsw ax
test ah, 044h
jp short loc_7961b7
push offset aDivisionByZe_0
push 0BD9h
lea eax, [ebx + 030h]
push eax
push dword ptr [ebp - 8]
call near ptr sub_7921dc
mov edx, dword ptr [ebp - 4]
add esp, 010h
loc_7961b7:
fld qword ptr [edi]
mov eax, dword ptr [ebp + 0Ch]
fsqrt
fdivr qword ptr ds:[unk_85a310]
fstp qword ptr [edi + eax*1]
add edi, 010h
dec dword ptr [ebp - 02Ch]
jne short loc_796165
jmp near ptr loc_795824
loc_7961d4:
test edx, edx
jbe near ptr loc_795824
mov edi, dword ptr [ebp - 044h]
lea ecx, [esi + 8]
sub edi, esi
mov ebx, edx
loc_7961e6:
fld qword ptr [ecx + edi*1]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 5
jp short loc_7961fa
fldz
jmp short loc_796211
loc_7961fa:
fld qword ptr [ecx + edi*1]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 041h
jne short loc_79620e
fld1
jmp short loc_796211
loc_79620e:
fld qword ptr [ecx + edi*1]
loc_796211:
fstp qword ptr [ecx]
add ecx, 010h
dec ebx
jne short loc_7961e6
jmp near ptr loc_795824
loc_79621e:
test edx, edx
jbe near ptr loc_795824
mov edi, dword ptr [ebp - 044h]
fld qword ptr ds:[unk_859ef8]
lea ecx, [esi + 8]
sub edi, esi
mov ebx, edx
loc_796236:
fcom qword ptr [ecx + edi*1]
fnstsw ax
test ah, 041h
jne short loc_796248
fld qword ptr ds:[unk_862d10]
jmp short loc_796258
loc_796248:
fcom qword ptr [ecx + edi*1]
fnstsw ax
test ah, 5
jp short loc_796256
fld1
jmp short loc_796258
loc_796256:
fldz
loc_796258:
fstp qword ptr [ecx]
add ecx, 010h
dec ebx
jne short loc_796236
jmp near ptr loc_795822
loc_796265:
test edx, edx
jbe near ptr loc_795824
mov ecx, dword ptr [ebp - 044h]
lea eax, [esi + 8]
sub ecx, esi
mov edi, edx
loc_796277:
fld qword ptr [eax + ecx*1]
fsin
fstp qword ptr [eax]
add eax, 010h
dec edi
jne short loc_796277
jmp near ptr loc_795824
loc_796289:
test edx, edx
jbe near ptr loc_795824
mov ebx, dword ptr [ebp - 044h]
lea edi, [esi + 8]
sub ebx, esi
mov dword ptr [ebp + 0Ch], edx
loc_79629c:
fld qword ptr [edi + ebx*1]
call near ptr sub_825db8
fstp qword ptr [edi]
add edi, 010h
dec dword ptr [ebp + 0Ch]
jne short loc_79629c
jmp near ptr loc_796413
loc_7962b3:
test edx, edx
jbe near ptr loc_795824
mov eax, dword ptr [ebp - 03Ch]
mov edi, dword ptr [ebp - 044h]
mov ebx, dword ptr [ebp - 040h]
sub edi, eax
mov dword ptr [ebp - 0Ch], edi
mov edi, esi
sub ebx, eax
lea ecx, [eax + 8]
sub edi, eax
mov dword ptr [ebp + 0Ch], edx
loc_7962d5:
mov eax, dword ptr [ebp - 0Ch]
fld qword ptr [ecx]
fcomp qword ptr [ecx + eax*1]
fnstsw ax
test ah, 5
jp short loc_7962eb
fldz
loc_7962e6:
fstp qword ptr [ecx + edi*1]
jmp short loc_796326
loc_7962eb:
fld qword ptr [ecx]
fcomp qword ptr [ecx + ebx*1]
fnstsw ax
test ah, 1
jne short loc_7962fb
fld1
jmp short loc_7962e6
loc_7962fb:
fld qword ptr [ecx]
mov eax, dword ptr [ebp - 0Ch]
fsub qword ptr [ecx + eax*1]
fld qword ptr [ecx + ebx*1]
fsub qword ptr [ecx + eax*1]
fdivp st(1), st(0)
fld st(0)
fmul st(0), st(1)
fld qword ptr ds:[unk_86f988]
fmul st(0), st(1)
fld st(1)
fmul st(0), st(3)
db 0DCh,0C0h ; fadd st(0), st(0)
fsubp st(1), st(0)
fstp qword ptr [ecx + edi*1]
fstp st(0)
fstp st(0)
loc_796326:
add ecx, 010h
dec dword ptr [ebp + 0Ch]
jne short loc_7962d5
jmp near ptr loc_795824
loc_796333:
test edx, edx
jbe near ptr loc_795824
mov eax, dword ptr [ebp - 044h]
mov dword ptr [ebp + 0Ch], esi
sub dword ptr [ebp + 0Ch], eax
lea edi, [eax + 8]
mov dword ptr [ebp - 02Ch], edx
loc_79634a:
fld qword ptr [edi]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 5
jp short loc_796375
push offset aImaginarySquar
push 0BD7h
lea eax, [ebx + 030h]
push eax
push dword ptr [ebp - 8]
call near ptr sub_7921dc
mov edx, dword ptr [ebp - 4]
add esp, 010h
loc_796375:
fld qword ptr [edi]
mov eax, dword ptr [ebp + 0Ch]
fsqrt
fstp qword ptr [eax + edi*1]
add edi, 010h
dec dword ptr [ebp - 02Ch]
jne short loc_79634a
jmp near ptr loc_795824
loc_79638c:
test edx, edx
jbe near ptr loc_795824
mov eax, dword ptr [ebp - 044h]
mov edi, dword ptr [ebp - 040h]
mov ebx, esi
sub edi, eax
lea ecx, [eax + 8]
sub ebx, eax
mov dword ptr [ebp + 0Ch], edx
loc_7963a6:
fld qword ptr [ecx + edi*1]
fcomp qword ptr [ecx]
fnstsw ax
test ah, 1
jne short loc_7963b6
fld1
jmp short loc_7963b8
loc_7963b6:
fldz
loc_7963b8:
fstp qword ptr [ebx + ecx*1]
add ecx, 010h
dec dword ptr [ebp + 0Ch]
jne short loc_7963a6
jmp near ptr loc_795824
loc_7963c8:
test edx, edx
jbe near ptr loc_795824
mov ecx, dword ptr [ebp - 044h]
lea eax, [esi + 8]
sub ecx, esi
mov edi, edx
loc_7963da:
fld qword ptr [eax + ecx*1]
fptan
fstp st(0)
fstp qword ptr [eax]
add eax, 010h
dec edi
jne short loc_7963da
jmp near ptr loc_795824
loc_7963ee:
test edx, edx
jbe near ptr loc_795824
mov ebx, dword ptr [ebp - 044h]
lea edi, [esi + 8]
sub ebx, esi
mov dword ptr [ebp + 0Ch], edx
loc_796401:
fld qword ptr [edi + ebx*1]
call near ptr sub_825dc9
fstp qword ptr [edi]
add edi, 010h
dec dword ptr [ebp + 0Ch]
jne short loc_796401
loc_796413:
mov edx, dword ptr [ebp - 4]
jmp near ptr loc_795824
loc_79641b:
mov eax, dword ptr [ebp - 054h]
and dword ptr [ebp - 0Ch], 0
cmp dword ptr [eax + 018h], 0
jbe near ptr loc_795824
mov ecx, dword ptr [eax + 014h]
loc_79642f:
and dword ptr [ebp + 0Ch], 0
test ecx, ecx
jbe short loc_79646a
loc_796437:
mov ecx, dword ptr [eax + 018h]
imul ecx, dword ptr [ebp + 0Ch]
mov edx, dword ptr [ebx + 018h]
imul edx, dword ptr [ebp - 0Ch]
add ecx, dword ptr [ebp - 0Ch]
add edx, dword ptr [ebp + 0Ch]
mov edi, dword ptr [ebp - 044h]
shl ecx, 4
shl edx, 4
inc dword ptr [ebp + 0Ch]
fld qword ptr [ecx + edi*1 + 8]
fstp qword ptr [edx + esi*1 + 8]
mov ecx, dword ptr [eax + 014h]
cmp dword ptr [ebp + 0Ch], ecx
jb short loc_796437
mov edx, dword ptr [ebp - 4]
loc_79646a:
inc dword ptr [ebp - 0Ch]
mov edi, dword ptr [ebp - 0Ch]
cmp edi, dword ptr [eax + 018h]
jb short loc_79642f
jmp near ptr loc_795824
loc_79647a:
mov eax, dword ptr [ebp - 044h]
fld qword ptr ds:[unk_87a9c8]
fld qword ptr [eax + 028h]
fmul st(0), st(1)
fstp qword ptr [esi + 8]
fld qword ptr [eax + 018h]
fmul st(0), st(1)
fstp qword ptr [esi + 018h]
fld qword ptr [eax + 8]
fmul st(0), st(1)
fstp qword ptr [esi + 028h]
fld qword ptr [eax + 038h]
fmul st(0), st(1)
fstp qword ptr [esi + 038h]
jmp near ptr loc_795822
loc_7964a8:
cmp dword ptr [eax + 8], 0
jne short loc_7964ee
loc_7964ae:
mov eax, dword ptr [eax + 0Ch]
test eax, eax
jne short loc_7964a8
and dword ptr [ebp + 0Ch], eax
test edx, edx
jbe short loc_7964ea
mov ebx, dword ptr [ebp + 8]
add ebx, 030h
mov edi, esi
loc_7964c4:
fld qword ptr [edi + 8]
push ebx
push ecx
push ecx
mov ecx, dword ptr [ebp - 8]
fstp qword ptr [esp]
push edi
call near ptr sub_794fac
mov esi, eax
test esi, esi
jl short loc_7964f3
inc dword ptr [ebp + 0Ch]
mov eax, dword ptr [ebp + 0Ch]
add edi, 010h
cmp eax, dword ptr [ebp - 4]
jb short loc_7964c4
loc_7964ea:
xor esi, esi
jmp short loc_7964f3
loc_7964ee:
mov esi, 080004005h
loc_7964f3:
xor edi, edi
loc_7964f5:
push dword ptr [ebp + edi*4 - 044h]
call near ptr _ZdlPv
inc edi
cmp edi, 4
pop ecx
jb short loc_7964f5
pop edi
mov eax, esi
pop esi
jmp short loc_796510
loc_79650b:
mov eax, 080004005h
loc_796510:
pop ebx
leave
ret 8
loc_796515:
dd offset loc_7953c3
dd offset loc_7953e7
dd offset loc_79544d
dd offset loc_795485
dd offset loc_7954bd
dd offset loc_795523
dd offset loc_795549
dd offset loc_795577
dd offset loc_7955a8
dd offset loc_795607
dd offset loc_79562b
dd offset loc_795655
dd offset loc_795693
dd offset loc_7956af
dd offset loc_7956cb
dd offset loc_7956f3
dd offset loc_79588a
dd offset loc_7958b4
dd offset loc_7958e4
dd offset loc_795909
dd offset loc_795933
dd offset loc_795963
dd offset loc_7959ba
dd offset loc_7959eb
dd offset loc_795a4e
dd offset loc_795a99
dd offset loc_795ab5
dd offset loc_795af0
dd offset loc_795b2b
dd offset loc_795b66
dd offset loc_795ba8
dd offset loc_795bcf
dd offset loc_795c0d
dd offset loc_795c6b
dd offset loc_795cc6
dd offset loc_795d31
dd offset loc_795d9c
dd offset loc_795dd9
dd offset loc_795e16
dd offset loc_795e3e
dd offset loc_795e66
dd offset loc_795f2c
dd offset loc_795f86
dd offset loc_795ff5
dd offset loc_79601d
dd offset loc_796075
dd offset loc_796118
dd offset loc_79614e
dd offset loc_7961d4
dd offset loc_79621e
dd offset loc_796265
dd offset loc_796289
dd offset loc_7962b3
dd offset loc_796333
dd offset loc_79638c
dd offset loc_7963c8
dd offset loc_7963ee
dd offset loc_79641b
dd offset loc_79647a
dd offset loc_7964ee
loc_796605:
db 00h,01h,02h,03h,04h,05h,06h,07h,08h,03Bh,09h,0Ah,0Bh,0Ch,0Dh,0Eh
db 0Fh,010h,011h,012h,013h,014h,015h,016h,017h,018h,03Bh,019h,01Ah,01Bh,01Ch,01Dh
db 01Eh,01Fh,020h,021h,022h,023h,024h,025h,03Bh,026h,026h,026h,027h,028h,028h,027h
db 028h,028h,03Bh,029h,02Ah,02Bh,02Ch,02Dh,02Eh,02Fh,030h,031h,032h,03Bh,033h,034h
db 035h,036h,037h,038h,03Bh,03Bh,03Bh,03Bh,03Bh,03Bh,03Bh,03Bh,03Bh,03Bh,03Bh,03Bh
db 03Bh,03Bh,03Bh,03Bh,039h,03Ah
.text ends
end
