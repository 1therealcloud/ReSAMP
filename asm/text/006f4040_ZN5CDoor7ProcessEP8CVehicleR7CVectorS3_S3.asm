.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CVectorRK7CMatrix:near
extern _Z12CrossProductRK7CVectorS1_:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CMatrixC2ERKS_:near
extern _ZN7CMatrixD2Ev:near
extern _ZN9CPhysical8GetSpeedE7CVector:near
extern __CIpow:near
extern _eh_handler_6f4040:near
extern gravity:byte
extern unk_858c9c:byte
extern unk_858cac:byte
extern unk_858f0c:byte
extern unk_87149c:byte
extern unk_872304:byte
extern unk_87230c:byte
extern unk_872310:byte
extern unk_872314:byte
extern unk_872318:byte
extern unk_87231c:byte
extern unk_872320:byte
extern unk_872324:byte
extern unk_872328:byte
extern unk_87232c:byte
extern unk_872330:byte
extern unk_872334:byte
extern unk_872338:byte
extern unk_87233c:byte
extern unk_8d3950:byte
extern unk_b6f065:byte
public _ZN5CDoor7ProcessEP8CVehicleR7CVectorS3_S3_
public loc_6f40f8
public loc_6f40fe
public loc_6f4175
public loc_6f417f
public loc_6f4189
public loc_6f4193
public loc_6f419d
public loc_6f41a7
public def_6F416E
public loc_6f4237
public loc_6f429c
public loc_6f42a0
public loc_6f42d5
public loc_6f42db
public loc_6f42e3
public loc_6f42e5
public loc_6f4314
public loc_6f431e
public loc_6f434e
public loc_6f4356
public loc_6f437d
public loc_6f4388
public loc_6f4399
public loc_6f43c5
public loc_6f43d2
public loc_6f43d8
public loc_6f43de
public loc_6f43f3
public loc_6f4400
public loc_6f440f
public loc_6f4420
public loc_6f4422
public loc_6f443b
public loc_6f445f
public loc_6f4464
public loc_6f4482
public loc_6f448c
public loc_6f44d1
public loc_6f44e1
public loc_6f44e7
public loc_6f44f3
public loc_6f4509
public jpt_6F416E
.text segment byte public use32 'CODE'
_ZN5CDoor7ProcessEP8CVehicleR7CVectorS3_S3_:
push -1
push offset _eh_handler_6f4040
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 098h
push ebx
mov ebx, dword ptr [esp + 0B8h]
push ebp
push esi
push edi
mov edi, dword ptr [esp + 0B8h]
mov esi, ecx
sub esp, 0Ch
mov eax, ebx
mov edx, dword ptr [eax]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
lea ecx, [esp + 048h]
push ecx
mov ecx, edi
call near ptr _ZN9CPhysical8GetSpeedE7CVector
mov edx, dword ptr [esp + 0C0h]
push ebx
push edx
lea eax, [esp + 028h]
push eax
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [eax + 8]
mov ecx, dword ptr [esp + 0C8h]
fadd dword ptr [ecx + 8]
add esp, 0Ch
fld dword ptr [eax + 4]
fadd dword ptr [ecx + 4]
fstp dword ptr [esp + 010h]
fld dword ptr [eax]
mov al, byte ptr [esi + 8]
test al, 020h
fadd dword ptr [ecx]
fstp dword ptr [esp + 020h]
fsubr dword ptr [esp + 044h]
fld dword ptr [esp + 040h]
fsub dword ptr [esp + 010h]
fld dword ptr [esp + 03Ch]
fsub dword ptr [esp + 020h]
fstp dword ptr [esp + 030h]
fstp dword ptr [esp + 034h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
je short loc_6f40f8
fmul dword ptr ds:[unk_87149c]
jmp short loc_6f40fe
loc_6f40f8:
fmul dword ptr ds:[gravity]
loc_6f40fe:
mov eax, dword ptr [edi + 014h]
fadd st(0), st(1)
push eax
lea ecx, [esp + 064h]
fstp dword ptr [esp + 03Ch]
fstp st(0)
call near ptr _ZN7CMatrixC2ERKS_
lea ecx, [esp + 060h]
push ecx
lea edx, [esp + 034h]
push edx
lea eax, [esp + 028h]
push eax
mov dword ptr [esp + 0BCh], 0
call near ptr _Z11Multiply3x3RK7CVectorRK7CMatrix
mov ecx, dword ptr [eax]
mov dword ptr [esp + 03Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 040h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 044h], eax
mov al, byte ptr [esi + 8]
and al, 0Fh
movzx eax, al
add esp, 0Ch
cmp eax, 5
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
db 077h,041h ; ja 0x6f41af
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6f4524]
dd offset jpt_6F416E
loc_6f4175:
mov dword ptr [esp + 014h], 03F800000h
jmp short def_6F416E
loc_6f417f:
mov dword ptr [esp + 014h], 0BF800000h
jmp short def_6F416E
loc_6f4189:
mov dword ptr [esp + 018h], 03F800000h
jmp short def_6F416E
loc_6f4193:
mov dword ptr [esp + 018h], 0BF800000h
jmp short def_6F416E
loc_6f419d:
mov dword ptr [esp + 01Ch], 03F800000h
jmp short def_6F416E
loc_6f41a7:
mov dword ptr [esp + 01Ch], 0BF800000h
def_6F416E:
fld dword ptr [esi + 0Ch]
movzx eax, byte ptr [esi + 0Ah]
sub eax, 0
fsin
fstp dword ptr [esp + 010h]
fld dword ptr [esi + 0Ch]
fcos
fstp dword ptr [esp + 02Ch]
je short loc_6f4237
sub eax, 2
jne near ptr loc_6f429c
fld dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 01Ch]
fmul dword ptr [esp + 018h]
mov dword ptr [esp + 028h], ecx
fld dword ptr [esp + 010h]
mov dword ptr [esp + 01Ch], ecx
fmul dword ptr [esp + 014h]
lea ecx, [esp + 054h]
faddp st(1), st(0)
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 014h]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 018h]
fsubp st(1), st(0)
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 020h]
mov dword ptr [esp + 014h], edx
fstp dword ptr [esp + 024h]
mov eax, dword ptr [esp + 024h]
lea edx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push edx
lea eax, [esp + 034h]
push eax
push ecx
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [eax + 8]
add esp, 0Ch
jmp short loc_6f42a0
loc_6f4237:
fld dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 014h]
fmul dword ptr [esp + 01Ch]
mov eax, edx
fld dword ptr [esp + 010h]
mov dword ptr [esp + 020h], edx
fmul dword ptr [esp + 018h]
mov dword ptr [esp + 014h], eax
lea eax, [esp + 014h]
push eax
faddp st(1), st(0)
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 020h]
fsubp st(1), st(0)
fstp dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esp + 01Ch], ecx
fstp dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 02Ch]
lea ecx, [esp + 034h]
mov dword ptr [esp + 020h], edx
push ecx
lea edx, [esp + 050h]
push edx
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [eax]
add esp, 0Ch
jmp short loc_6f42a0
loc_6f429c:
fld dword ptr [esp + 010h]
loc_6f42a0:
xor ebx, ebx
mov bx, word ptr [esi + 8]
mov ebp, ebx
and ebp, 040h
test bp, bp
je near ptr loc_6f4356
mov al, byte ptr ds:[unk_b6f065]
test al, al
jne near ptr loc_6f434e
mov eax, dword ptr [edi + 0590h]
test eax, eax
jne short loc_6f42d5
mov al, byte ptr [edi + 0960h]
test al, al
je short loc_6f434e
loc_6f42d5:
fld dword ptr ds:[unk_872328]
loc_6f42db:
fmul st(0), st(1)
fadd dword ptr [esi + 014h]
fstp dword ptr [esi + 014h]
loc_6f42e3:
fstp st(0)
loc_6f42e5:
test bp, bp
je near ptr loc_6f4388
mov eax, dword ptr ds:[unk_87231c]
mov dword ptr [esp + 010h], eax
mov al, byte ptr ds:[unk_b6f065]
test al, al
jne short loc_6f4314
mov eax, dword ptr [edi + 0590h]
test eax, eax
jne short loc_6f431e
mov al, byte ptr [edi + 0960h]
test al, al
jne short loc_6f431e
loc_6f4314:
mov ecx, dword ptr ds:[unk_872320]
mov dword ptr [esp + 010h], ecx
loc_6f431e:
fld dword ptr [esp + 010h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fmul dword ptr [esi + 014h]
fst dword ptr [esi + 014h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 0Ch]
fmul dword ptr ds:[unk_872324]
fsubr st(0), st(1)
fstp dword ptr [esi + 014h]
fstp st(0)
jmp near ptr loc_6f43de
loc_6f434e:
fld dword ptr ds:[unk_87232c]
jmp short loc_6f42db
loc_6f4356:
fld st(0)
fabs
fcomp dword ptr ds:[unk_872304]
fnstsw ax
test ah, 041h
je short loc_6f437d
fld dword ptr [esi + 014h]
fabs
fcomp dword ptr ds:[unk_872304]
fnstsw ax
test ah, 041h
jne near ptr loc_6f42e3
loc_6f437d:
fadd dword ptr [esi + 014h]
fstp dword ptr [esi + 014h]
jmp near ptr loc_6f42e5
loc_6f4388:
cmp dword ptr [edi + 0590h], 5
jne short loc_6f4399
fld dword ptr ds:[unk_872310]
jmp short loc_6f43d8
loc_6f4399:
cmp word ptr [edi + 022h], 0220h
jne short loc_6f43c5
fld dword ptr ds:[unk_872314]
fmul dword ptr [esi + 014h]
fst dword ptr [esi + 014h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 0Ch]
fmul dword ptr ds:[unk_872338]
fsubr st(0), st(1)
fstp dword ptr [esi + 014h]
fstp st(0)
jmp short loc_6f43de
loc_6f43c5:
test bl, 020h
je short loc_6f43d2
fld dword ptr ds:[unk_872318]
jmp short loc_6f43d8
loc_6f43d2:
fld dword ptr ds:[unk_87230c]
loc_6f43d8:
fmul dword ptr [esi + 014h]
fstp dword ptr [esi + 014h]
loc_6f43de:
test bp, bp
fld dword ptr ds:[unk_8d3950]
je short loc_6f43f3
fstp st(0)
fld dword ptr ds:[unk_872330]
jmp short loc_6f4400
loc_6f43f3:
test bh, 1
je short loc_6f4400
fstp st(0)
fld dword ptr ds:[unk_872334]
loc_6f4400:
fcom dword ptr [esi + 014h]
fnstsw ax
test ah, 5
jp short loc_6f440f
fstp dword ptr [esi + 014h]
jmp short loc_6f4422
loc_6f440f:
fchs
fcom dword ptr [esi + 014h]
fnstsw ax
test ah, 041h
jne short loc_6f4420
fstp dword ptr [esi + 014h]
jmp short loc_6f4422
loc_6f4420:
fstp st(0)
loc_6f4422:
fld dword ptr [esi + 014h]
mov ecx, ebx
fadd dword ptr [esi + 0Ch]
and ecx, 080h
test cx, cx
fst dword ptr [esi + 0Ch]
jne short loc_6f443b
mov byte ptr [esi + 0Bh], cl
loc_6f443b:
fld dword ptr [esi]
fcomp dword ptr [esi + 4]
fnstsw ax
fcom dword ptr [esi]
test ah, 5
fnstsw ax
jnp short loc_6f445f
test ah, 041h
je short loc_6f4464
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 5
jnp short loc_6f448c
jmp near ptr loc_6f44f3
loc_6f445f:
test ah, 5
jp short loc_6f4482
loc_6f4464:
test cx, cx
fstp st(0)
fld dword ptr [esi + 014h]
mov edx, dword ptr [esi]
fmul dword ptr ds:[unk_858c9c]
mov dword ptr [esi + 0Ch], edx
fstp dword ptr [esi + 014h]
jne short loc_6f44f3
mov byte ptr [esi + 0Bh], 1
jmp short loc_6f44f3
loc_6f4482:
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 041h
jne short loc_6f44f3
loc_6f448c:
test bl, 010h
mov eax, dword ptr [esi + 4]
mov dword ptr [esi + 0Ch], eax
je short loc_6f44d1
test cx, cx
jne short loc_6f44d1
fld dword ptr [esi + 014h]
fabs
fcomp dword ptr ds:[unk_87233c]
fnstsw ax
test ah, 041h
jne short loc_6f44d1
lea ecx, [esp + 060h]
mov dword ptr [esi + 014h], 0
mov byte ptr [esi + 0Bh], 4
mov dword ptr [esp + 0B0h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov al, 1
jmp short loc_6f4509
loc_6f44d1:
test bl, 020h
fld dword ptr [esi + 014h]
je short loc_6f44e1
fmul dword ptr ds:[unk_858cac]
jmp short loc_6f44e7
loc_6f44e1:
fmul dword ptr ds:[unk_858f0c]
loc_6f44e7:
test cx, cx
fstp dword ptr [esi + 014h]
jne short loc_6f44f3
mov byte ptr [esi + 0Bh], 2
loc_6f44f3:
lea ecx, [esp + 060h]
mov dword ptr [esp + 0B0h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
xor al, al
loc_6f4509:
mov ecx, dword ptr [esp + 0A8h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0A4h
ret 010h
jpt_6F416E:
dd offset loc_6f4175
dd offset loc_6f4189
dd offset loc_6f419d
dd offset loc_6f417f
dd offset loc_6f4193
dd offset loc_6f41a7
nop
nop
nop
nop
.text ends
end
