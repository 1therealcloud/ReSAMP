.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ThePaths:byte
extern sub_44de80:near
extern sub_44ded0:near
extern sub_44df30:near
extern sub_44df60:near
extern sub_450e90:near
extern sub_450f30:near
extern sub_452270:near
extern sub_595380:near
extern unk_858b3c:byte
extern unk_858c48:byte
extern unk_858fec:byte
extern unk_85eed4:byte
extern unk_96f854:byte
public _ZN15InteriorGroup_c10SetupPathsEv
public loc_5955d1
public loc_595680
public loc_5956cb
public loc_5956e1
public loc_5956f1
public loc_595704
public loc_595742
public loc_5957bb
public loc_5957df
public loc_5959e0
public loc_5959e4
public loc_5959e6
public loc_595a4e
public loc_595a72
public loc_595aa9
public loc_595c5e
public loc_595c62
public loc_595c64
public loc_595ccc
public loc_595cf0
public loc_595d27
public loc_595ed0
public loc_595ed4
public loc_595ed6
public loc_595f3e
public loc_595f62
public loc_595f94
public loc_59615b
public loc_59615f
public loc_596161
public loc_596192
public loc_5961af
public loc_5961cc
public loc_5961ef
public loc_59620c
public loc_596260
public loc_5962b1
public loc_5962f4
public loc_596339
public loc_596382
public loc_5963cb
public loc_5963e2
public loc_5963f2
public loc_596435
public loc_596441
public loc_59647f
public loc_5964c0
public loc_596501
public loc_596542
public loc_596583
public loc_596595
public loc_5965b6
public loc_5965d0
.text segment byte public use32 'CODE'
_ZN15InteriorGroup_c10SetupPathsEv:
sub esp, 0250h
push esi
mov esi, ecx
mov dword ptr [esp + 020h], esi
call near ptr sub_595380
test al, al
je near ptr loc_5965d0
movsx eax, byte ptr [esi + 0Ch]
push ebx
push ebp
push edi
xor ebp, ebp
push eax
mov ecx, offset ThePaths
mov dword ptr [esp + 01Ch], ebp
xor edi, edi
call near ptr sub_44de80
xor eax, eax
lea ecx, [esi + 010h]
mov dword ptr [esp + 028h], eax
mov dword ptr [esp + 030h], ecx
loc_5955d1:
mov esi, dword ptr [ecx]
test esi, esi
je near ptr loc_595704
mov dword ptr [esp + eax*4 + 0C0h], ebp
cmp byte ptr [esi + 040Ch], 2
jle near ptr loc_5956f1
mov ecx, dword ptr [esi + 041Ch]
mov edx, dword ptr [esi + 0418h]
mov eax, dword ptr [esi + 0414h]
push -1
push -1
push -1
push -1
push -1
push -1
push 0
push ecx
push edx
push eax
lea ecx, [esp + 038h]
push ecx
mov ecx, offset ThePaths
call near ptr sub_450e90
mov edx, dword ptr [esi + 042Ch]
mov eax, dword ptr [esi + 0428h]
mov ecx, dword ptr [esi + 0424h]
push -1
push -1
push -1
push -1
push -1
push -1
push 0
push edx
push eax
push ecx
lea edx, [esp + 06Ch]
push edx
mov ecx, offset ThePaths
inc edi
call near ptr sub_450e90
mov eax, dword ptr [esp + 018h]
push eax
push edi
mov ecx, offset ThePaths
call near ptr sub_44ded0
mov al, byte ptr [esi + 040Ch]
inc edi
cmp al, 2
mov ebp, 2
jle short loc_5956f1
lea ebx, [esi + 0438h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_595680:
mov ecx, dword ptr [ebx + 4]
mov edx, dword ptr [ebx]
mov eax, dword ptr [ebx - 4]
push -1
push -1
push -1
push -1
push -1
push -1
push 0
push ecx
push edx
push eax
lea ecx, [esp + 070h]
push ecx
mov ecx, offset ThePaths
call near ptr sub_450e90
mov edx, dword ptr [esp + 018h]
lea eax, [edx + ebp*1 - 2]
push eax
push edi
mov ecx, offset ThePaths
call near ptr sub_44ded0
mov ecx, ebp
and ecx, 080000001h
jns short loc_5956cb
dec ecx
or ecx, 0FFFFFFFEh
inc ecx
loc_5956cb:
je short loc_5956e1
mov edx, dword ptr [esp + 018h]
lea eax, [edx + ebp*1 - 1]
push eax
push edi
mov ecx, offset ThePaths
call near ptr sub_44ded0
loc_5956e1:
movsx ecx, byte ptr [esi + 040Ch]
inc edi
inc ebp
add ebx, 010h
cmp ebp, ecx
jl short loc_595680
loc_5956f1:
movsx edx, byte ptr [esi + 040Ch]
add dword ptr [esp + 018h], edx
mov eax, dword ptr [esp + 028h]
mov ebp, dword ptr [esp + 018h]
loc_595704:
mov ecx, dword ptr [esp + 030h]
inc eax
add ecx, 4
cmp eax, 8
mov dword ptr [esp + 028h], eax
mov dword ptr [esp + 030h], ecx
jl near ptr loc_5955d1
xor eax, eax
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 01Ch], eax
lea eax, [esp + 01A0h]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esp + 02Ch]
add eax, 010h
mov edi, ebp
lea ebx, [ebp - 1]
mov dword ptr [esp + 044h], eax
loc_595742:
mov esi, dword ptr [eax]
test esi, esi
je near ptr loc_59620c
mov ecx, dword ptr [esi + 014h]
cmp byte ptr [ecx + 5], 0FFh
mov byte ptr [esp + 017h], 0
jle near ptr loc_5959e6
mov edx, dword ptr [esi + 051Ch]
mov eax, dword ptr [esi + 0518h]
mov ecx, dword ptr [esi + 0514h]
push -1
push -1
push -1
push -1
push -1
push -1
push 0
push edx
push eax
push ecx
lea edx, [esp + 013Ch]
push edx
mov ecx, offset ThePaths
call near ptr sub_450e90
mov ebp, dword ptr [eax]
mov al, byte ptr [esi + 0512h]
cmp al, 0FFh
jle short loc_5957bb
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + ecx*4 + 0C0h]
movsx eax, al
add eax, edx
push eax
push edi
mov ecx, offset ThePaths
call near ptr sub_44ded0
loc_5957bb:
mov al, byte ptr [esi + 0513h]
cmp al, 0FFh
jle short loc_5957df
movsx edx, al
mov eax, dword ptr [esp + 01Ch]
add edx, dword ptr [esp + eax*4 + 0C0h]
push edx
push edi
mov ecx, offset ThePaths
call near ptr sub_44ded0
loc_5957df:
mov edx, dword ptr [esi + 0514h]
mov eax, dword ptr [esi + 0518h]
push -1
lea ecx, [esi + 0400h]
mov dword ptr [ecx], edx
mov edx, dword ptr [esi + 051Ch]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 030h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esi + 052Ch]
push -1
push -1
mov dword ptr [esi + 03F0h], ebp
mov cl, byte ptr [eax + 0Eh]
mov eax, dword ptr [esi + 0528h]
mov dword ptr [esp + 03Ch], edi
inc edi
push -1
inc ebx
test cl, cl
push -1
setne cl
push -1
mov byte ptr [esp + 02Fh], 1
mov dword ptr [esp + 03Ch], ebx
push ecx
mov ecx, dword ptr [esi + 0524h]
push edx
push eax
push ecx
lea edx, [esp + 0138h]
push edx
mov ecx, offset ThePaths
call near ptr sub_450e90
push ebx
push edi
mov ecx, offset ThePaths
call near ptr sub_44ded0
push edi
lea eax, [esp + 05Ch]
push eax
mov ecx, offset ThePaths
call near ptr sub_450f30
mov edx, dword ptr [esp + 058h]
db 066h,081h,0FAh,0FFh,0FFh ; cmp dx, 0xffff
je near ptr loc_59647f
movzx ecx, word ptr [esp + 05Ah]
imul ecx, ecx, 01Ch
mov dword ptr [esi + 03ECh], edx
movzx ebp, dx
mov eax, dword ptr [ebp*4 + unk_96f854]
movsx ebx, word ptr [eax + ecx*1 + 8]
add eax, ecx
mov dword ptr [esp + 010h], ebx
movsx ebx, word ptr [eax + 0Ah]
fild dword ptr [esp + 010h]
movsx eax, word ptr [eax + 0Ch]
fmul dword ptr ds:[unk_858c48]
mov dword ptr [esp + 010h], ebx
fstp dword ptr [esp + 084h]
mov ebx, dword ptr [esp + 084h]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
lea eax, [esi + 03F4h]
mov dword ptr [eax], ebx
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 088h]
fild dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 088h]
mov dword ptr [eax + 4], ebx
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 08Ch]
mov ebx, dword ptr [esp + 08Ch]
mov dword ptr [eax + 8], ebx
mov eax, dword ptr [esp + 02Ch]
mov bl, byte ptr [eax + 0Eh]
test bl, bl
jne near ptr loc_5959e0
mov eax, dword ptr [esi + 0524h]
mov dword ptr [esp + 09Ch], eax
mov eax, dword ptr [esi + 0528h]
mov dword ptr [esp + 0A0h], eax
mov eax, dword ptr [esi + 052Ch]
mov dword ptr [esp + 0A4h], eax
mov eax, dword ptr [ebp*4 + unk_96f854]
add eax, ecx
movsx ecx, word ptr [eax + 8]
mov dword ptr [esp + 010h], ecx
movsx ecx, word ptr [eax + 0Ah]
fild dword ptr [esp + 010h]
movsx eax, word ptr [eax + 0Ch]
fmul dword ptr ds:[unk_858c48]
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 0138h]
fxch st(1)
fsub dword ptr [esp + 09Ch]
fstp dword ptr [esp + 0120h]
fsub dword ptr [esp + 0A0h]
fld dword ptr [esp + 0138h]
fsub dword ptr [esp + 0A4h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 0120h]
fmul dword ptr [esp + 0120h]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_85eed4]
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jp short loc_5959e0
push edx
push edi
mov ecx, offset ThePaths
call near ptr sub_44df30
loc_5959e0:
mov ebx, dword ptr [esp + 024h]
loc_5959e4:
inc edi
inc ebx
loc_5959e6:
mov eax, dword ptr [esi + 014h]
cmp byte ptr [eax + 6], 0FFh
jle near ptr loc_595c64
mov ecx, dword ptr [esi + 053Ch]
mov edx, dword ptr [esi + 0538h]
mov eax, dword ptr [esi + 0534h]
push -1
push -1
push -1
push -1
push -1
push -1
push 0
push ecx
push edx
push eax
lea ecx, [esp + 0154h]
push ecx
mov ecx, offset ThePaths
call near ptr sub_450e90
mov ebp, dword ptr [eax]
mov al, byte ptr [esi + 0532h]
cmp al, 0FFh
je short loc_595a4e
movsx edx, al
mov eax, dword ptr [esp + 01Ch]
add edx, dword ptr [esp + eax*4 + 0C0h]
push edx
push edi
mov ecx, offset ThePaths
call near ptr sub_44ded0
loc_595a4e:
mov al, byte ptr [esi + 0533h]
cmp al, 0FFh
je short loc_595a72
mov edx, dword ptr [esp + 01Ch]
movsx ecx, al
add ecx, dword ptr [esp + edx*4 + 0C0h]
push ecx
push edi
mov ecx, offset ThePaths
call near ptr sub_44ded0
loc_595a72:
mov al, byte ptr [esp + 017h]
test al, al
mov dword ptr [esp + 04Ch], edi
jne short loc_595aa9
mov ecx, dword ptr [esi + 0534h]
mov edx, dword ptr [esi + 0538h]
lea eax, [esi + 0400h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esi + 053Ch]
mov dword ptr [eax + 4], edx
mov dword ptr [esi + 03F0h], ebp
mov dword ptr [eax + 8], ecx
mov byte ptr [esp + 017h], 1
loc_595aa9:
mov edx, dword ptr [esi + 054Ch]
mov eax, dword ptr [esi + 0548h]
mov ecx, dword ptr [esi + 0544h]
push -1
push -1
push -1
push -1
push -1
push -1
push 0
push edx
push eax
push ecx
lea edx, [esp + 0128h]
inc edi
inc ebx
push edx
mov ecx, offset ThePaths
mov dword ptr [esp + 050h], ebx
call near ptr sub_450e90
push ebx
push edi
mov ecx, offset ThePaths
call near ptr sub_44ded0
push edi
lea eax, [esp + 054h]
push eax
mov ecx, offset ThePaths
call near ptr sub_450f30
mov edx, dword ptr [esp + 050h]
db 066h,081h,0FAh,0FFh,0FFh ; cmp dx, 0xffff
je near ptr loc_5964c0
movzx ecx, word ptr [esp + 052h]
imul ecx, ecx, 01Ch
mov dword ptr [esi + 03ECh], edx
movzx ebp, dx
mov eax, dword ptr [ebp*4 + unk_96f854]
movsx ebx, word ptr [eax + ecx*1 + 8]
add eax, ecx
mov dword ptr [esp + 010h], ebx
movsx ebx, word ptr [eax + 0Ah]
fild dword ptr [esp + 010h]
movsx eax, word ptr [eax + 0Ch]
fmul dword ptr ds:[unk_858c48]
mov dword ptr [esp + 010h], ebx
fstp dword ptr [esp + 060h]
mov ebx, dword ptr [esp + 060h]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
lea eax, [esi + 03F4h]
mov dword ptr [eax], ebx
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 064h]
fild dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 064h]
mov dword ptr [eax + 4], ebx
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 068h]
mov ebx, dword ptr [esp + 068h]
mov dword ptr [eax + 8], ebx
mov eax, dword ptr [esp + 02Ch]
mov bl, byte ptr [eax + 0Eh]
test bl, bl
jne near ptr loc_595c5e
mov eax, dword ptr [esi + 0544h]
mov dword ptr [esp + 0B4h], eax
mov eax, dword ptr [esi + 0548h]
mov dword ptr [esp + 0B8h], eax
mov eax, dword ptr [esi + 054Ch]
mov dword ptr [esp + 0BCh], eax
mov eax, dword ptr [ebp*4 + unk_96f854]
add eax, ecx
movsx ecx, word ptr [eax + 8]
mov dword ptr [esp + 010h], ecx
movsx ecx, word ptr [eax + 0Ah]
fild dword ptr [esp + 010h]
movsx eax, word ptr [eax + 0Ch]
fmul dword ptr ds:[unk_858c48]
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 015Ch]
fxch st(1)
fsub dword ptr [esp + 0B4h]
fstp dword ptr [esp + 0F4h]
fsub dword ptr [esp + 0B8h]
fld dword ptr [esp + 015Ch]
fsub dword ptr [esp + 0BCh]
fld dword ptr [esp + 0F4h]
fmul dword ptr [esp + 0F4h]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_85eed4]
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jp short loc_595c5e
push edx
push edi
mov ecx, offset ThePaths
call near ptr sub_44df30
loc_595c5e:
mov ebx, dword ptr [esp + 024h]
loc_595c62:
inc edi
inc ebx
loc_595c64:
mov eax, dword ptr [esi + 014h]
cmp byte ptr [eax + 0Ah], 0FFh
jle near ptr loc_595ed6
mov ecx, dword ptr [esi + 055Ch]
mov edx, dword ptr [esi + 0558h]
mov eax, dword ptr [esi + 0554h]
push -1
push -1
push -1
push -1
push -1
push -1
push 0
push ecx
push edx
push eax
lea ecx, [esp + 0118h]
push ecx
mov ecx, offset ThePaths
call near ptr sub_450e90
mov ebp, dword ptr [eax]
mov al, byte ptr [esi + 0552h]
cmp al, 0FFh
je short loc_595ccc
movsx edx, al
mov eax, dword ptr [esp + 01Ch]
add edx, dword ptr [esp + eax*4 + 0C0h]
push edx
push edi
mov ecx, offset ThePaths
call near ptr sub_44ded0
loc_595ccc:
mov al, byte ptr [esi + 0553h]
cmp al, 0FFh
je short loc_595cf0
mov edx, dword ptr [esp + 01Ch]
movsx ecx, al
add ecx, dword ptr [esp + edx*4 + 0C0h]
push ecx
push edi
mov ecx, offset ThePaths
call near ptr sub_44ded0
loc_595cf0:
mov al, byte ptr [esp + 017h]
test al, al
mov dword ptr [esp + 028h], edi
jne short loc_595d27
mov ecx, dword ptr [esi + 0554h]
mov edx, dword ptr [esi + 0558h]
lea eax, [esi + 0400h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esi + 055Ch]
mov dword ptr [eax + 4], edx
mov dword ptr [esi + 03F0h], ebp
mov dword ptr [eax + 8], ecx
mov byte ptr [esp + 017h], 1
loc_595d27:
mov edx, dword ptr [esi + 056Ch]
mov eax, dword ptr [esi + 0568h]
mov ecx, dword ptr [esi + 0564h]
push -1
push -1
push -1
push -1
push -1
push -1
push 0
push edx
push eax
push ecx
lea edx, [esp + 0108h]
inc edi
inc ebx
push edx
mov ecx, offset ThePaths
mov dword ptr [esp + 050h], ebx
call near ptr sub_450e90
push ebx
push edi
mov ecx, offset ThePaths
call near ptr sub_44ded0
push edi
lea eax, [esp + 058h]
push eax
mov ecx, offset ThePaths
call near ptr sub_450f30
mov edx, dword ptr [esp + 054h]
db 066h,081h,0FAh,0FFh,0FFh ; cmp dx, 0xffff
je near ptr loc_596501
movzx ecx, word ptr [esp + 056h]
imul ecx, ecx, 01Ch
mov dword ptr [esi + 03ECh], edx
movzx ebp, dx
mov eax, dword ptr [ebp*4 + unk_96f854]
movsx ebx, word ptr [eax + ecx*1 + 8]
add eax, ecx
mov dword ptr [esp + 010h], ebx
movsx ebx, word ptr [eax + 0Ah]
fild dword ptr [esp + 010h]
movsx eax, word ptr [eax + 0Ch]
fmul dword ptr ds:[unk_858c48]
mov dword ptr [esp + 010h], ebx
fstp dword ptr [esp + 06Ch]
mov ebx, dword ptr [esp + 06Ch]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
lea eax, [esi + 03F4h]
mov dword ptr [eax], ebx
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 070h]
fild dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 070h]
mov dword ptr [eax + 4], ebx
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 074h]
mov ebx, dword ptr [esp + 074h]
mov dword ptr [eax + 8], ebx
mov eax, dword ptr [esp + 02Ch]
mov bl, byte ptr [eax + 0Eh]
test bl, bl
jne near ptr loc_595ed0
mov eax, dword ptr [esi + 0564h]
mov dword ptr [esp + 078h], eax
mov eax, dword ptr [esi + 0568h]
mov dword ptr [esp + 07Ch], eax
mov eax, dword ptr [esi + 056Ch]
mov dword ptr [esp + 080h], eax
mov eax, dword ptr [ebp*4 + unk_96f854]
add eax, ecx
movsx ecx, word ptr [eax + 8]
mov dword ptr [esp + 010h], ecx
movsx ecx, word ptr [eax + 0Ah]
fild dword ptr [esp + 010h]
movsx eax, word ptr [eax + 0Ch]
fmul dword ptr ds:[unk_858c48]
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 0144h]
fxch st(1)
fsub dword ptr [esp + 078h]
fstp dword ptr [esp + 0104h]
fsub dword ptr [esp + 07Ch]
fld dword ptr [esp + 0144h]
fsub dword ptr [esp + 080h]
fld dword ptr [esp + 0104h]
fmul dword ptr [esp + 0104h]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_85eed4]
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jp short loc_595ed0
push edx
push edi
mov ecx, offset ThePaths
call near ptr sub_44df30
loc_595ed0:
mov ebx, dword ptr [esp + 024h]
loc_595ed4:
inc edi
inc ebx
loc_595ed6:
mov eax, dword ptr [esi + 014h]
cmp byte ptr [eax + 8], 0FFh
jle near ptr loc_596161
mov ecx, dword ptr [esi + 057Ch]
mov edx, dword ptr [esi + 0578h]
mov eax, dword ptr [esi + 0574h]
push -1
push -1
push -1
push -1
push -1
push -1
push 0
push ecx
push edx
push eax
lea ecx, [esp + 0144h]
push ecx
mov ecx, offset ThePaths
call near ptr sub_450e90
mov ebp, dword ptr [eax]
mov al, byte ptr [esi + 0572h]
cmp al, 0FFh
je short loc_595f3e
movsx edx, al
mov eax, dword ptr [esp + 01Ch]
add edx, dword ptr [esp + eax*4 + 0C0h]
push edx
push edi
mov ecx, offset ThePaths
call near ptr sub_44ded0
loc_595f3e:
mov al, byte ptr [esi + 0573h]
cmp al, 0FFh
je short loc_595f62
mov edx, dword ptr [esp + 01Ch]
movsx ecx, al
add ecx, dword ptr [esp + edx*4 + 0C0h]
push ecx
push edi
mov ecx, offset ThePaths
call near ptr sub_44ded0
loc_595f62:
mov al, byte ptr [esp + 017h]
test al, al
mov dword ptr [esp + 048h], edi
jne short loc_595f94
mov ecx, dword ptr [esi + 0574h]
mov edx, dword ptr [esi + 0578h]
lea eax, [esi + 0400h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esi + 057Ch]
mov dword ptr [eax + 4], edx
mov dword ptr [esi + 03F0h], ebp
mov dword ptr [eax + 8], ecx
loc_595f94:
mov edx, dword ptr [esi + 058Ch]
mov eax, dword ptr [esi + 0588h]
mov ecx, dword ptr [esi + 0584h]
push -1
push -1
push -1
push -1
push -1
push -1
push 0
push edx
push eax
push ecx
lea edx, [esp + 0140h]
inc edi
inc ebx
push edx
mov ecx, offset ThePaths
mov dword ptr [esp + 050h], ebx
call near ptr sub_450e90
push ebx
push edi
mov ecx, offset ThePaths
call near ptr sub_44ded0
push edi
lea eax, [esp + 060h]
push eax
mov ecx, offset ThePaths
call near ptr sub_450f30
mov edx, dword ptr [esp + 05Ch]
db 066h,081h,0FAh,0FFh,0FFh ; cmp dx, 0xffff
je near ptr loc_596542
movzx ecx, word ptr [esp + 05Eh]
imul ecx, ecx, 01Ch
mov dword ptr [esi + 03ECh], edx
movzx ebp, dx
mov eax, dword ptr [ebp*4 + unk_96f854]
movsx ebx, word ptr [eax + ecx*1 + 8]
add eax, ecx
mov dword ptr [esp + 010h], ebx
movsx ebx, word ptr [eax + 0Ah]
fild dword ptr [esp + 010h]
movsx eax, word ptr [eax + 0Ch]
fmul dword ptr ds:[unk_858c48]
mov dword ptr [esp + 010h], ebx
fstp dword ptr [esp + 090h]
mov ebx, dword ptr [esp + 090h]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
lea eax, [esi + 03F4h]
mov dword ptr [eax], ebx
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 094h]
fild dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 094h]
mov dword ptr [eax + 4], ebx
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 098h]
mov ebx, dword ptr [esp + 098h]
mov dword ptr [eax + 8], ebx
mov eax, dword ptr [esp + 02Ch]
mov bl, byte ptr [eax + 0Eh]
test bl, bl
jne near ptr loc_59615b
mov eax, dword ptr [esi + 0584h]
mov dword ptr [esp + 0A8h], eax
mov eax, dword ptr [esi + 0588h]
mov dword ptr [esp + 0ACh], eax
mov eax, dword ptr [esi + 058Ch]
mov dword ptr [esp + 0B0h], eax
mov eax, dword ptr [ebp*4 + unk_96f854]
add eax, ecx
movsx ecx, word ptr [eax + 8]
mov dword ptr [esp + 010h], ecx
movsx ecx, word ptr [eax + 0Ah]
fild dword ptr [esp + 010h]
movsx eax, word ptr [eax + 0Ch]
fmul dword ptr ds:[unk_858c48]
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 0150h]
fxch st(1)
fsub dword ptr [esp + 0A8h]
fstp dword ptr [esp + 0E4h]
fsub dword ptr [esp + 0ACh]
fld dword ptr [esp + 0150h]
fsub dword ptr [esp + 0B0h]
fld dword ptr [esp + 0E4h]
fmul dword ptr [esp + 0E4h]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_85eed4]
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jp short loc_59615b
push edx
push edi
mov ecx, offset ThePaths
call near ptr sub_44df30
loc_59615b:
mov ebx, dword ptr [esp + 024h]
loc_59615f:
inc edi
inc ebx
loc_596161:
mov al, byte ptr [esi + 040Ch]
test al, al
jne near ptr loc_59620c
mov eax, dword ptr [esi + 014h]
cmp byte ptr [eax + 5], 0FFh
jle short loc_5961cc
cmp byte ptr [eax + 6], 0FFh
jle short loc_596192
mov eax, dword ptr [esp + 04Ch]
mov ecx, dword ptr [esp + 030h]
push eax
push ecx
mov ecx, offset ThePaths
call near ptr sub_44ded0
loc_596192:
mov edx, dword ptr [esi + 014h]
cmp byte ptr [edx + 0Ah], 0FFh
jle short loc_5961af
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 030h]
push eax
push ecx
mov ecx, offset ThePaths
call near ptr sub_44ded0
loc_5961af:
mov edx, dword ptr [esi + 014h]
cmp byte ptr [edx + 8], 0FFh
jle short loc_5961cc
mov eax, dword ptr [esp + 048h]
mov ecx, dword ptr [esp + 030h]
push eax
push ecx
mov ecx, offset ThePaths
call near ptr sub_44ded0
loc_5961cc:
mov eax, dword ptr [esi + 014h]
cmp byte ptr [eax + 0Ah], 0FFh
jle short loc_59620c
cmp byte ptr [eax + 6], 0FFh
jle short loc_5961ef
mov edx, dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 028h]
push edx
push eax
mov ecx, offset ThePaths
call near ptr sub_44ded0
loc_5961ef:
mov ecx, dword ptr [esi + 014h]
cmp byte ptr [ecx + 8], 0FFh
jle short loc_59620c
mov edx, dword ptr [esp + 048h]
mov eax, dword ptr [esp + 028h]
push edx
push eax
mov ecx, offset ThePaths
call near ptr sub_44ded0
loc_59620c:
mov ecx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 044h]
inc ecx
add eax, 4
cmp ecx, 8
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 044h], eax
jl near ptr loc_595742
mov eax, dword ptr [esp + 020h]
test eax, eax
mov dword ptr [esp + 018h], 0
jle near ptr loc_5965b6
mov ecx, eax
dec ecx
mov eax, 1
lea edx, [esp + 034h]
sub eax, edx
lea esi, [esp + 01A0h]
mov dword ptr [esp + 028h], ecx
mov dword ptr [esp + 010h], eax
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_596260:
mov eax, dword ptr [esp + 018h]
mov cl, byte ptr [esp + eax*1 + 034h]
test cl, cl
lea eax, [esp + eax*1 + 034h]
jne near ptr loc_596595
mov eax, dword ptr [esp + 018h]
fld dword ptr ds:[unk_858fec]
mov ecx, dword ptr [esp + 010h]
lea eax, [esp + eax*1 + 034h]
add ecx, eax
mov eax, dword ptr [esp + 028h]
or ebx, 0FFFFFFFFh
cmp eax, 4
jl near ptr loc_5963e2
lea eax, [esp + 035h]
mov ebp, 2
sub ebp, eax
mov edi, 3
lea eax, [esp + 035h]
lea edx, [esi + 010h]
sub edi, eax
loc_5962b1:
mov al, byte ptr [esp + ecx*1 + 034h]
test al, al
jne short loc_5962f4
fld dword ptr [edx - 4]
fsubr dword ptr [esi]
fld dword ptr [esi + 4]
fsub dword ptr [edx]
fld dword ptr [esi + 8]
fsub dword ptr [edx + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fst dword ptr [esp + 01Ch]
fstp st(3)
fstp st(0)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_5962f4
fstp st(0)
mov ebx, ecx
fld dword ptr [esp + 01Ch]
loc_5962f4:
mov al, byte ptr [esp + ecx*1 + 035h]
test al, al
jne short loc_596339
fld dword ptr [edx + 8]
fsubr dword ptr [esi]
fld dword ptr [esi + 4]
fsub dword ptr [edx + 0Ch]
fld dword ptr [esi + 8]
fsub dword ptr [edx + 010h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fst dword ptr [esp + 01Ch]
fstp st(3)
fstp st(0)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_596339
fstp st(0)
lea ebx, [ecx + 1]
fld dword ptr [esp + 01Ch]
loc_596339:
mov al, byte ptr [esp + ecx*1 + 036h]
test al, al
jne short loc_596382
fld dword ptr [edx + 014h]
fsubr dword ptr [esi]
fld dword ptr [esi + 4]
fsub dword ptr [edx + 018h]
fld dword ptr [esi + 8]
fsub dword ptr [edx + 01Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fst dword ptr [esp + 01Ch]
fstp st(3)
fstp st(0)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_596382
lea ebx, [ecx + ebp*1]
fstp st(0)
fld dword ptr [esp + 01Ch]
lea ebx, [esp + ebx*1 + 035h]
loc_596382:
mov al, byte ptr [esp + ecx*1 + 037h]
test al, al
jne short loc_5963cb
fld dword ptr [edx + 020h]
fsubr dword ptr [esi]
fld dword ptr [esi + 4]
fsub dword ptr [edx + 024h]
fld dword ptr [esi + 8]
fsub dword ptr [edx + 028h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fst dword ptr [esp + 01Ch]
fstp st(3)
fstp st(0)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_5963cb
lea ebx, [ecx + edi*1]
fstp st(0)
fld dword ptr [esp + 01Ch]
lea ebx, [esp + ebx*1 + 035h]
loc_5963cb:
add ecx, 4
lea eax, [ecx + edi*1]
lea eax, [esp + eax*1 + 035h]
add edx, 030h
cmp eax, dword ptr [esp + 020h]
jl near ptr loc_5962b1
loc_5963e2:
cmp ecx, dword ptr [esp + 020h]
jge short loc_596441
lea edx, [ecx + ecx*2]
lea edx, [esp + edx*4 + 01A4h]
loc_5963f2:
mov al, byte ptr [esp + ecx*1 + 034h]
test al, al
jne short loc_596435
fld dword ptr [edx - 4]
fsubr dword ptr [esi]
fld dword ptr [esi + 4]
fsub dword ptr [edx]
fld dword ptr [esi + 8]
fsub dword ptr [edx + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fst dword ptr [esp + 01Ch]
fstp st(3)
fstp st(0)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_596435
fstp st(0)
mov ebx, ecx
fld dword ptr [esp + 01Ch]
loc_596435:
mov eax, dword ptr [esp + 020h]
inc ecx
add edx, 0Ch
cmp ecx, eax
jl short loc_5963f2
loc_596441:
fcomp dword ptr ds:[unk_858b3c]
fnstsw ax
test ah, 5
mov eax, dword ptr [esp + 018h]
jp near ptr loc_596583
mov ecx, dword ptr [esp + ebx*4 + 0160h]
mov edx, dword ptr [esp + eax*4 + 0160h]
push ecx
mov byte ptr [esp + eax*1 + 038h], 1
push edx
mov ecx, offset ThePaths
mov byte ptr [esp + ebx*1 + 03Ch], 1
call near ptr sub_44ded0
jmp near ptr loc_596595
loc_59647f:
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 020h]
mov ebp, dword ptr [esi + 0524h]
mov edx, ecx
mov dword ptr [edx], ebp
mov ebp, dword ptr [esi + 0528h]
mov dword ptr [esp + eax*4 + 0160h], edi
mov dword ptr [edx + 4], ebp
mov ebp, dword ptr [esi + 052Ch]
mov byte ptr [esp + eax*1 + 034h], 0
inc eax
add ecx, 0Ch
mov dword ptr [edx + 8], ebp
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 018h], ecx
jmp near ptr loc_5959e4
loc_5964c0:
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 020h]
mov ebp, dword ptr [esi + 0544h]
mov edx, ecx
mov dword ptr [edx], ebp
mov ebp, dword ptr [esi + 0548h]
mov dword ptr [esp + eax*4 + 0160h], edi
mov dword ptr [edx + 4], ebp
mov ebp, dword ptr [esi + 054Ch]
mov byte ptr [esp + eax*1 + 034h], 0
inc eax
add ecx, 0Ch
mov dword ptr [edx + 8], ebp
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 018h], ecx
jmp near ptr loc_595c62
loc_596501:
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 020h]
mov ebp, dword ptr [esi + 0564h]
mov edx, ecx
mov dword ptr [edx], ebp
mov ebp, dword ptr [esi + 0568h]
mov dword ptr [esp + eax*4 + 0160h], edi
mov dword ptr [edx + 4], ebp
mov ebp, dword ptr [esi + 056Ch]
mov byte ptr [esp + eax*1 + 034h], 0
inc eax
add ecx, 0Ch
mov dword ptr [edx + 8], ebp
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 018h], ecx
jmp near ptr loc_595ed4
loc_596542:
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 020h]
mov ebp, dword ptr [esi + 0584h]
mov edx, ecx
mov dword ptr [edx], ebp
mov ebp, dword ptr [esi + 0588h]
mov dword ptr [esp + eax*4 + 0160h], edi
mov dword ptr [edx + 4], ebp
mov ebp, dword ptr [esi + 058Ch]
mov byte ptr [esp + eax*1 + 034h], 0
inc eax
add ecx, 0Ch
mov dword ptr [edx + 8], ebp
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 018h], ecx
jmp near ptr loc_59615f
loc_596583:
mov ecx, dword ptr [esp + eax*4 + 0160h]
push ecx
mov ecx, offset ThePaths
call near ptr sub_44df60
loc_596595:
mov eax, dword ptr [esp + 018h]
mov edi, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 020h]
inc eax
dec edi
add esi, 0Ch
cmp eax, ecx
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 028h], edi
jl near ptr loc_596260
loc_5965b6:
push 0
mov ecx, offset ThePaths
call near ptr sub_452270
mov edx, dword ptr [esp + 02Ch]
pop edi
pop ebp
mov byte ptr [edx + 0B8h], 1
pop ebx
loc_5965d0:
pop esi
add esp, 0250h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
