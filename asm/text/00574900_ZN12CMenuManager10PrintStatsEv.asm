.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13GxtCharStrcpyPcPKc:near
extern _Z14AsciiToGxtCharPKcPc:near
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetDropColorE5CRGBA:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont7SetEdgeEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CStats12GetStatValueEt:near
extern _ZN6CStats17ConstructStatLineEih:near
extern _ZN6CStats21m_ThisStatIsABarChartE:byte
extern _ZN6CStats24FindCriminalRatingNumberEv:near
extern _ZN6CStats24FindCriminalRatingStringEv:near
extern _ZN6CTimer31m_snTimeInMillisecondsPauseModeE:byte
extern _ZN9CSprite2d12DrawBarChartEffthfahh5CRGBAS0_:near
extern __ftol2:near
extern aD:byte
extern fZero:byte
extern gGxtString:byte
extern gGxtString2:byte
extern gString:byte
extern sniperZoomValue:byte
extern sprintf:near
extern unk_858628:byte
extern unk_85862c:byte
extern unk_858a14:byte
extern unk_858b40:byte
extern unk_858ba8:byte
extern unk_858c4c:byte
extern unk_858c94:byte
extern unk_858cdc:byte
extern unk_858fd8:byte
extern unk_859000:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_859e2c:byte
extern unk_85a5b8:byte
extern unk_85f100:byte
extern unk_8652c0:byte
extern unk_8652cc:byte
extern unk_8652d0:byte
extern unk_8652d4:byte
extern unk_8652d8:byte
extern unk_8652dc:byte
extern unk_8652e0:byte
extern unk_8652e4:byte
extern unk_8652e8:byte
extern unk_8652ec:byte
extern unk_8652f0:byte
extern unk_8652f4:byte
extern unk_8652f8:byte
extern unk_8652fc:byte
extern unk_865300:byte
extern unk_865304:byte
extern unk_865308:byte
extern unk_86530c:byte
extern unk_865310:byte
extern unk_8cdff4:byte
extern unk_8cdff8:byte
extern unk_ba826c:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN12CMenuManager10PrintStatsEv
public loc_574924
public loc_574944
public loc_574977
public loc_574987
public loc_57499f
public loc_5749af
public loc_574a06
public loc_574a1d
public loc_574a29
public loc_574a35
public loc_574a3e
public loc_574a44
public loc_574a4a
public loc_574a58
public loc_574a6a
public loc_574a84
public loc_574aa0
public loc_574aac
public loc_574ab8
public loc_574ae6
public loc_574aea
public loc_574af8
public loc_574b04
public loc_574b0e
public loc_574b40
public loc_574b44
public loc_574b5c
public loc_574b66
public loc_574b83
public loc_574b8d
public loc_574bc7
public loc_574bd3
public loc_574bdf
public loc_574beb
public loc_574bf7
public loc_574c12
public loc_574c1e
public loc_574c43
public loc_574c5b
public loc_574c5f
public loc_574c6b
public loc_574c77
public loc_574c92
public loc_574c9e
public loc_574cbb
public loc_574cc7
public loc_574cd1
public loc_574cdd
public loc_574ce9
public loc_574d04
public loc_574d10
public loc_574d1f
public loc_574d2c
public loc_574d34
public loc_574da2
public loc_574db2
public loc_574e0d
public loc_574e19
public loc_574e2b
public loc_574e3b
public loc_574e60
public loc_574e88
public loc_574e92
public loc_574ea4
public loc_574eb4
public loc_574ec6
public loc_574ed6
public loc_574f64
public loc_574f66
public loc_574f7c
public loc_574fe7
public loc_574ff7
public loc_575009
public loc_575019
public loc_575079
public loc_575089
public loc_57509b
public loc_5750ab
public loc_5750d5
public loc_5750e5
public loc_5750fc
public loc_57510c
.text segment byte public use32 'CODE'
_ZN12CMenuManager10PrintStatsEv:
sub esp, 08Ch
push ebx
push ebp
push esi
mov esi, ecx
fild dword ptr [esi + 054h]
push edi
fcom dword ptr ds:[unk_859000]
fnstsw ax
test ah, 5
jnp short loc_574924
fstp st(0)
fld dword ptr ds:[unk_859000]
loc_574924:
call near ptr __ftol2
cmp byte ptr ds:[unk_8cdff8], al
mov byte ptr [esp + 034h], al
je short loc_574944
mov dword ptr ds:[unk_8cdff4], 0C2F00000h
mov byte ptr ds:[unk_8cdff8], al
loc_574944:
mov eax, dword ptr [esp + 034h]
push eax
push 01869Fh
call near ptr _ZN6CStats17ConstructStatLineEih
push 2
mov ebp, eax
call near ptr _ZN5CFont12SetFontStyleEh
mov eax, dword ptr ds:[unk_c17048]
mov edi, 01C0h
add esp, 0Ch
cmp eax, edi
jne short loc_574977
mov dword ptr [esp + 020h], 03F400000h
jmp short loc_574987
loc_574977:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_865310]
fstp dword ptr [esp + 020h]
loc_574987:
mov eax, dword ptr ds:[unk_c17044]
mov ebx, 0280h
cmp eax, ebx
jne short loc_57499f
mov dword ptr [esp + 014h], 03E99999Ah
jmp short loc_5749af
loc_57499f:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_86530c]
fstp dword ptr [esp + 014h]
loc_5749af:
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 014h]
push ecx
push edx
call near ptr _ZN5CFont8SetScaleEf
mov edx, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
mov ecx, dword ptr ds:[unk_ba826c]
mov eax, edx
sub eax, ecx
mov ecx, dword ptr ds:[unk_c17048]
add esp, 8
cmp eax, 028h
jbe short loc_574a4a
fld dword ptr [esi + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_574a44
cmp byte ptr [esi], 0
je short loc_574a1d
cmp ecx, edi
jne short loc_574a06
fld dword ptr ds:[unk_858628]
fdiv dword ptr [esi + 4]
fadd dword ptr ds:[unk_8cdff4]
jmp short loc_574a3e
loc_574a06:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_865308]
fdiv dword ptr [esi + 4]
fadd dword ptr ds:[unk_8cdff4]
jmp short loc_574a3e
loc_574a1d:
cmp ecx, edi
jne short loc_574a29
fld dword ptr ds:[unk_858628]
jmp short loc_574a35
loc_574a29:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_865308]
loc_574a35:
fdiv dword ptr [esi + 4]
fsubr dword ptr ds:[unk_8cdff4]
loc_574a3e:
fstp dword ptr ds:[unk_8cdff4]
loc_574a44:
mov dword ptr ds:[unk_ba826c], edx
loc_574a4a:
xor edx, edx
test ebp, ebp
mov dword ptr [esp + 020h], edx
jle near ptr loc_574f7c
loc_574a58:
cmp ecx, edi
jne short loc_574a6a
fld dword ptr ds:[unk_858c94]
fld dword ptr ds:[unk_858b40]
jmp short loc_574a84
loc_574a6a:
fild dword ptr ds:[unk_c17048]
fst dword ptr [esp + 014h]
fmul dword ptr ds:[unk_865304]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_865300]
loc_574a84:
fild dword ptr [esp + 020h]
fmulp st(2), st(0)
fxch st(1)
fadd st(0), st(1)
fsub dword ptr ds:[unk_8cdff4]
fst dword ptr [esp + 010h]
fstp st(1)
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_574aa0:
cmp ecx, edi
jne short loc_574aac
fld dword ptr ds:[unk_858b40]
jmp short loc_574ab8
loc_574aac:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_865300]
loc_574ab8:
fld st(1)
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_574aea
cmp ecx, edi
lea eax, [ebp + 7]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c94]
je short loc_574ae6
fimul dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
loc_574ae6:
faddp st(1), st(0)
jmp short loc_574aa0
loc_574aea:
fst dword ptr [esp + 010h]
fild dword ptr ds:[unk_c17048]
fstp dword ptr [esp + 014h]
loc_574af8:
cmp ecx, edi
jne short loc_574b04
fld dword ptr ds:[unk_858b40]
jmp short loc_574b0e
loc_574b04:
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_865300]
loc_574b0e:
fld dword ptr [esp + 014h]
fsub st(0), st(1)
fld st(2)
fcompp
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_574b44
cmp ecx, edi
lea eax, [ebp + 7]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c94]
je short loc_574b40
fmul dword ptr [esp + 014h]
fmul dword ptr ds:[unk_859524]
loc_574b40:
fsubp st(1), st(0)
jmp short loc_574af8
loc_574b44:
cmp ecx, edi
fst dword ptr [esp + 010h]
mov dword ptr [esp + 028h], 0
jne short loc_574b5c
fld dword ptr ds:[unk_858b40]
jmp short loc_574b66
loc_574b5c:
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_865300]
loc_574b66:
fld st(1)
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne near ptr loc_574f64
cmp ecx, edi
jne short loc_574b83
fld dword ptr ds:[unk_859e2c]
jmp short loc_574b8d
loc_574b83:
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_8652fc]
loc_574b8d:
fxch st(1)
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp near ptr loc_574f66
mov ecx, dword ptr [esp + 034h]
push ecx
push edx
call near ptr _ZN6CStats17ConstructStatLineEih
mov al, byte ptr ds:[gGxtString]
mov ecx, dword ptr ds:[unk_c17048]
add esp, 8
test al, al
jne short loc_574bdf
cmp ecx, edi
jne short loc_574bc7
fld dword ptr ds:[unk_8652f8]
jmp short loc_574bd3
loc_574bc7:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_8652f4]
loc_574bd3:
fld dword ptr [esp + 010h]
fsub st(0), st(1)
fstp dword ptr [esp + 010h]
fstp st(0)
loc_574bdf:
cmp ecx, edi
jne short loc_574beb
fld dword ptr ds:[unk_85a5b8]
jmp short loc_574bf7
loc_574beb:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_8652f0]
loc_574bf7:
fld dword ptr [esp + 010h]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_574c5b
cmp ecx, edi
jne short loc_574c12
fld dword ptr ds:[unk_858fd8]
jmp short loc_574c1e
loc_574c12:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_8652c0]
loc_574c1e:
fld dword ptr [esp + 010h]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_574c5b
cmp ecx, edi
jne short loc_574c43
fld dword ptr ds:[unk_85a5b8]
fsub dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859000]
jmp short loc_574c5f
loc_574c43:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_8652f0]
fsub dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859000]
jmp short loc_574c5f
loc_574c5b:
fld dword ptr [esp + 028h]
loc_574c5f:
cmp ecx, edi
jne short loc_574c6b
fld dword ptr ds:[unk_858a14]
jmp short loc_574c77
loc_574c6b:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_8652ec]
loc_574c77:
fld dword ptr [esp + 010h]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_574cd1
cmp ecx, edi
jne short loc_574c92
fld dword ptr ds:[unk_858ba8]
jmp short loc_574c9e
loc_574c92:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_8652e8]
loc_574c9e:
fld dword ptr [esp + 010h]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_574cd1
cmp ecx, edi
fstp st(0)
jne short loc_574cbb
fld dword ptr ds:[unk_858a14]
jmp short loc_574cc7
loc_574cbb:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_8652ec]
loc_574cc7:
fsubr dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859000]
loc_574cd1:
cmp ecx, edi
jne short loc_574cdd
fld dword ptr ds:[unk_858ba8]
jmp short loc_574ce9
loc_574cdd:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_8652e8]
loc_574ce9:
fld dword ptr [esp + 010h]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 1
jne short loc_574d1f
cmp ecx, edi
jne short loc_574d04
fld dword ptr ds:[unk_858fd8]
jmp short loc_574d10
loc_574d04:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_8652c0]
loc_574d10:
fld dword ptr [esp + 010h]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jnp short loc_574d2c
loc_574d1f:
fcom dword ptr ds:[sniperZoomValue]
fnstsw ax
test ah, 041h
jne short loc_574d34
loc_574d2c:
fstp st(0)
fld dword ptr ds:[sniperZoomValue]
loc_574d34:
call near ptr __ftol2
xor ebx, ebx
mov bl, al
lea ecx, [esp + 03Ch]
push ebx
push 0
push 0
push 0
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont12SetDropColorE5CRGBA
push 1
call near ptr _ZN5CFont7SetEdgeEa
push 0
call near ptr _ZN5CFont14SetOrientationEh
add esp, 0Ch
push ebx
push 0E1h
push 0E1h
push 0E1h
lea ecx, [esp + 054h]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont8SetColorE5CRGBA
mov eax, dword ptr ds:[unk_c17044]
mov esi, 0280h
add esp, 4
cmp eax, esi
jne short loc_574da2
mov dword ptr [esp + 030h], 043E10000h
jmp short loc_574db2
loc_574da2:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_8652e4]
fstp dword ptr [esp + 030h]
loc_574db2:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 030h]
push offset gGxtString
push ecx
push edx
call near ptr _ZN5CFont11PrintStringEffPc
mov ax, word ptr ds:[_ZN6CStats21m_ThisStatIsABarChartE]
add esp, 0Ch
test ax, ax
jne near ptr loc_574e60
push ebx
push 0F1h
push 0CBh
push 0ACh
lea ecx, [esp + 058h]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont8SetColorE5CRGBA
mov eax, dword ptr ds:[unk_c17048]
add esp, 4
cmp eax, edi
jne short loc_574e0d
fld dword ptr ds:[unk_85f100]
jmp short loc_574e19
loc_574e0d:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_8652e0]
loc_574e19:
cmp dword ptr ds:[unk_c17044], esi
jne short loc_574e2b
mov dword ptr [esp + 038h], 043E10000h
jmp short loc_574e3b
loc_574e2b:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_8652e4]
fstp dword ptr [esp + 038h]
loc_574e3b:
fadd dword ptr [esp + 010h]
push offset gGxtString2
push ecx
mov ecx, dword ptr [esp + 040h]
fstp dword ptr [esp]
push ecx
call near ptr _ZN5CFont11PrintStringEffPc
mov ecx, dword ptr ds:[unk_c17048]
add esp, 0Ch
jmp near ptr loc_574f66
loc_574e60:
push eax
call near ptr _ZN6CStats12GetStatValueEt
fmul dword ptr ds:[unk_858cdc]
add esp, 4
fmul dword ptr ds:[unk_858628]
fcom dword ptr ds:[unk_858c4c]
fnstsw ax
test ah, 5
jp short loc_574e88
fstp dword ptr [esp + 024h]
jmp short loc_574e92
loc_574e88:
fstp st(0)
mov dword ptr [esp + 024h], 0447A0000h
loc_574e92:
cmp dword ptr ds:[unk_c17048], edi
jne short loc_574ea4
mov dword ptr [esp + 01Ch], 041880000h
jmp short loc_574eb4
loc_574ea4:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_8652e0]
fstp dword ptr [esp + 01Ch]
loc_574eb4:
cmp dword ptr ds:[unk_c17044], esi
jne short loc_574ec6
mov dword ptr [esp + 018h], 043C80000h
jmp short loc_574ed6
loc_574ec6:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_8652dc]
fstp dword ptr [esp + 018h]
loc_574ed6:
push 0
push 0
push 0
push 0
lea ecx, [esp + 050h]
call near ptr _ZN5CRGBAC2Ehhhh
push ebx
push 0F1h
push 0CBh
push 0ACh
lea ecx, [esp + 03Ch]
mov esi, eax
call near ptr _ZN5CRGBAC2Ehhhh
fild dword ptr ds:[unk_c17048]
mov edx, dword ptr [esi]
mov eax, dword ptr [eax]
fmul dword ptr ds:[unk_859524]
mov ecx, dword ptr [esp + 024h]
push edx
push eax
push 1
push 0
fmul dword ptr ds:[unk_85862c]
push 0
push ecx
call near ptr __ftol2
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858628]
push eax
call near ptr __ftol2
fld dword ptr [esp + 038h]
fadd dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 034h]
push eax
push ecx
fstp dword ptr [esp]
push edx
call near ptr _ZN9CSprite2d12DrawBarChartEffthfahh5CRGBAS0_
mov ecx, dword ptr ds:[unk_c17048]
add esp, 028h
jmp short loc_574f66
loc_574f64:
fstp st(0)
loc_574f66:
mov edx, dword ptr [esp + 020h]
inc edx
cmp edx, ebp
mov dword ptr [esp + 020h], edx
jl near ptr loc_574a58
mov ebx, 0280h
loc_574f7c:
push 1
call near ptr _ZN5CFont7SetEdgeEa
add esp, 4
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 03Ch]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont12SetDropColorE5CRGBA
add esp, 4
push 0FFh
push 0E1h
push 0E1h
push 0E1h
lea ecx, [esp + 03Ch]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [eax]
push ecx
call near ptr _ZN5CFont8SetColorE5CRGBA
push 3
call near ptr _ZN5CFont12SetFontStyleEh
mov eax, dword ptr ds:[unk_c17048]
add esp, 8
cmp eax, edi
jne short loc_574fe7
mov dword ptr [esp + 018h], 03F4CCCCDh
jmp short loc_574ff7
loc_574fe7:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_8652d8]
fstp dword ptr [esp + 018h]
loc_574ff7:
cmp dword ptr ds:[unk_c17044], ebx
jne short loc_575009
mov dword ptr [esp + 01Ch], 03F19999Ah
jmp short loc_575019
loc_575009:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_8652d4]
fstp dword ptr [esp + 01Ch]
loc_575019:
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 01Ch]
push edx
push eax
call near ptr _ZN5CFont8SetScaleEf
push 0
call near ptr _ZN5CFont14SetOrientationEh
call near ptr _ZN6CStats24FindCriminalRatingNumberEv
push eax
push offset aD
push offset gString
call near ptr sprintf
lea ecx, [esp + 064h]
push ecx
push offset gString
call near ptr _Z14AsciiToGxtCharPKcPc
call near ptr _ZN6CStats24FindCriminalRatingStringEv
push eax
push offset gGxtString
call near ptr _Z13GxtCharStrcpyPcPKc
mov eax, dword ptr ds:[unk_c17048]
add esp, 028h
cmp eax, edi
jne short loc_575079
mov dword ptr [esp + 018h], 042200000h
jmp short loc_575089
loc_575079:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_8652d0]
fstp dword ptr [esp + 018h]
loc_575089:
cmp dword ptr ds:[unk_c17044], ebx
jne short loc_57509b
mov dword ptr [esp + 01Ch], 043E10000h
jmp short loc_5750ab
loc_57509b:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_8652e4]
fstp dword ptr [esp + 01Ch]
loc_5750ab:
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 01Ch]
push offset gGxtString
push edx
push eax
call near ptr _ZN5CFont11PrintStringEffPc
mov eax, dword ptr ds:[unk_c17048]
add esp, 0Ch
cmp eax, edi
jne short loc_5750d5
mov dword ptr [esp + 018h], 042640000h
jmp short loc_5750e5
loc_5750d5:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_8652cc]
fstp dword ptr [esp + 018h]
loc_5750e5:
mov eax, dword ptr ds:[unk_c17044]
pop edi
pop esi
pop ebp
cmp eax, ebx
pop ebx
jne short loc_5750fc
mov dword ptr [esp + 0Ch], 043E10000h
jmp short loc_57510c
loc_5750fc:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_8652e4]
fstp dword ptr [esp + 0Ch]
loc_57510c:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 0Ch]
lea ecx, [esp + 03Ch]
push ecx
push edx
push eax
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 098h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
