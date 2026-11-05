.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern _ZN14CDamageManager22SetAeroplaneCompStatusEij:near
extern _ZN16cHandlingDataMgr16GetFlyingPointerEh:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN8CVehicle13FlyingControlE12eFlightModelffff:near
extern _ZN8CVehicle18HeightAboveCeilingEf12eFlightModel:near
extern _ZNK14CDamageManager22GetAeroplaneCompStatusEi:near
extern _ZmlRK7CMatrixRK7CVector:near
extern __ftol2:near
extern _rand:near
extern _twoPi:byte
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern mod_HandlingManager:byte
extern pSmokehugeFx:byte
extern sub_420b30:near
extern unk_858b38:byte
extern unk_858b3c:byte
extern unk_858b40:byte
extern unk_858b8c:byte
extern unk_858c20:byte
extern unk_858c24:byte
extern unk_858c4c:byte
extern unk_858c54:byte
extern unk_858c7c:byte
extern unk_858c84:byte
extern unk_858cc4:byte
extern unk_858cdc:byte
extern unk_858cec:byte
extern unk_858f34:byte
extern unk_858fcc:byte
extern unk_858fe4:byte
extern unk_859068:byte
extern unk_859aec:byte
extern unk_859cd8:byte
extern unk_859ef8:byte
extern unk_859f80:byte
extern unk_85a310:byte
extern unk_86daf4:byte
extern unk_871a74:byte
extern unk_8d33c8:byte
extern unk_8d33cc:byte
extern unk_8d33d0:byte
extern unk_8d33d4:byte
extern unk_8d33d8:byte
extern unk_8d33e0:byte
extern unk_8d341c:byte
extern unk_8d3420:byte
extern unk_8d3424:byte
extern unk_8d3428:byte
extern unk_8d342c:byte
extern unk_8d3430:byte
extern unk_8d3434:byte
extern unk_8d3438:byte
extern unk_8d343c:byte
extern unk_8d3440:byte
extern unk_8d3444:byte
extern unk_8d3448:byte
extern unk_8d344c:byte
extern unk_a9b76c:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN6CPlane21ProcessFlyingCarStuffEv
public loc_6cb84a
public loc_6cb89f
public loc_6cb8ca
public loc_6cb951
public loc_6cb975
public loc_6cb990
public loc_6cb9c4
public loc_6cb9d8
public loc_6cb9da
public loc_6cb9f1
public loc_6cba55
public loc_6cba71
public loc_6cbaab
public loc_6cbaba
public loc_6cbbc6
public loc_6cbbce
public loc_6cbbd7
public loc_6cbce5
public loc_6cbced
public loc_6cbcfc
public loc_6cbdf9
public loc_6cbdfd
public loc_6cbe01
public loc_6cbe0b
public loc_6cbe4b
public loc_6cbe5a
public loc_6cbe5f
public loc_6cbe6c
public loc_6cbea9
public loc_6cc0d9
public loc_6cc0ea
public loc_6cc167
public loc_6cc188
public loc_6cc1a6
public loc_6cc1d1
public loc_6cc1f0
public loc_6cc200
public loc_6cc20d
public loc_6cc22a
public loc_6cc22d
public loc_6cc256
public loc_6cc259
public loc_6cc282
public loc_6cc296
public loc_6cc299
public loc_6cc2c8
public loc_6cc2ce
public loc_6cc318
public loc_6cc361
public loc_6cc3b1
public loc_6cc422
public loc_6cc451
public loc_6cc461
public loc_6cc480
public loc_6cc482
public loc_6cc48c
.text segment byte public use32 'CODE'
_ZN6CPlane21ProcessFlyingCarStuffEv:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
sub esp, 098h
fcomp dword ptr ds:[fZero]
push esi
mov esi, ecx
fnstsw ax
test ah, 041h
db 0Fh,08Bh,0A2h,0Ch,00h,00h ; jnp 0x6cc482
fld dword ptr ds:[unk_8d33e0]
fadd qword ptr ds:[unk_85a310]
fstp dword ptr [esp + 028h]
fld dword ptr ds:[fOne]
fsub dword ptr ds:[unk_8d33e0]
fstp dword ptr [esp + 8]
call near ptr _rand
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 028h]
fsub dword ptr [esp + 8]
fmul st(0), st(1)
fadd dword ptr [esp + 8]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
test eax, eax
mov dword ptr [esp + 044h], eax
fild dword ptr [esp + 044h]
jge short loc_6cb84a
fadd dword ptr ds:[unk_858c54]
loc_6cb84a:
fmulp st(1), st(0)
call near ptr __ftol2
fstp st(0)
mov ecx, dword ptr [esi + 09D0h]
add ecx, eax
mov dword ptr [esi + 09D0h], ecx
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fmul dword ptr ds:[unk_858b3c]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_6cb89f
mov dword ptr [esp + 020h], 03F800000h
jmp short loc_6cb8ca
loc_6cb89f:
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fmul dword ptr ds:[unk_858b3c]
fstp dword ptr [esp + 020h]
loc_6cb8ca:
fld dword ptr [esi + 04C0h]
mov eax, dword ptr [esi + 0988h]
fcomp dword ptr ds:[unk_859f80]
mov ecx, dword ptr [esi + 098Ch]
mov edx, dword ptr [esi + 0990h]
mov dword ptr [esp + 014h], eax
push ebx
fnstsw ax
push edi
mov dword ptr [esp + 020h], ecx
test ah, 5
mov dword ptr [esp + 024h], edx
jp short loc_6cb975
test byte ptr [esi + 036h], 0F8h
jne short loc_6cb975
push 2
lea edi, [esi + 05A0h]
push 0Ch
mov ecx, edi
call near ptr _ZN14CDamageManager22SetAeroplaneCompStatusEij
push 2
push 0Dh
mov ecx, edi
call near ptr _ZN14CDamageManager22SetAeroplaneCompStatusEij
fld dword ptr [esp + 01Ch]
fadd dword ptr ds:[unk_858b8c]
mov ecx, esi
fstp dword ptr [esp + 01Ch]
call near ptr sub_420b30
fabs
fcomp dword ptr ds:[unk_86daf4]
fnstsw ax
test ah, 5
jp short loc_6cb951
fld dword ptr [esp + 024h]
fadd dword ptr ds:[unk_858f34]
fstp dword ptr [esp + 024h]
loc_6cb951:
mov ecx, esi
call near ptr sub_420b30
fabs
fcomp dword ptr ds:[unk_858fe4]
fnstsw ax
test ah, 041h
jne short loc_6cb975
fld dword ptr [esp + 020h]
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 020h]
loc_6cb975:
xor ebx, ebx
cmp word ptr [esi + 022h], 01D0h
db 0Fh,084h,067h,07h,00h,00h ; je 0x6cc0ea
mov ebx, 0Ch
mov dword ptr [esp + 010h], ebx
push ebp
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6cb990:
push ebx
lea ecx, [esi + 05A0h]
call near ptr _ZNK14CDamageManager22GetAeroplaneCompStatusEi
mov ebp, eax
mov eax, dword ptr [esi + ebx*4 + 0648h]
test eax, eax
mov dword ptr [esp + 018h], ebp
db 0Fh,084h,028h,07h,00h,00h ; je 0x6cc0d9
test ebp, ebp
db 0Fh,08Eh,020h,07h,00h,00h ; jle 0x6cc0d9
or edi, 0FFFFFFFFh
xor eax, eax
lea ecx, [esi + 06ACh]
loc_6cb9c4:
movsx edx, word ptr [ecx]
cmp edx, dword ptr [esp + 014h]
je short loc_6cb9d8
inc eax
add ecx, 020h
cmp eax, 3
jle short loc_6cb9c4
jmp short loc_6cb9da
loc_6cb9d8:
mov edi, eax
loc_6cb9da:
mov ebx, dword ptr [esp + 014h]
lea eax, [ebx - 0Ch]
cmp eax, 8
db 0Fh,087h,0EFh,06h,00h,00h ; ja 0x6cc0d9
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6cc48c]
dd offset loc_6cc48c
loc_6cb9f1:
fld dword ptr [esi + 0994h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6cbaab
fld dword ptr ds:[unk_8d344c]
fadd dword ptr ds:[fOne]
fstp dword ptr [esp + 010h]
fld dword ptr ds:[fOne]
fsub dword ptr ds:[unk_8d344c]
fstp dword ptr [esp + 014h]
call near ptr _rand
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
mov eax, dword ptr [esi + 09D0h]
test eax, eax
fmul dword ptr ds:[unk_858c7c]
fild dword ptr [esp + 018h]
fild dword ptr [esi + 09D0h]
jge short loc_6cba55
fadd dword ptr ds:[unk_858c54]
loc_6cba55:
mov ecx, dword ptr ds:[unk_8d3448]
fmul dword ptr ds:[_twoPi]
test ecx, ecx
fild dword ptr ds:[unk_8d3448]
jge short loc_6cba71
fadd dword ptr ds:[unk_858c54]
loc_6cba71:
fdivp st(1), st(0)
fsin
fsub dword ptr ds:[fOne]
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 014h]
fmul st(0), st(3)
fadd dword ptr [esp + 014h]
fmulp st(1), st(0)
fmul st(0), st(1)
fmul st(0), st(1)
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_8d3444]
fadd dword ptr [esi + 0994h]
fstp dword ptr [esi + 0994h]
fstp st(0)
fstp st(0)
loc_6cbaab:
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b8c]
jmp near ptr loc_6cbe0b
loc_6cbaba:
fild dword ptr [esp + 018h]
mov edx, dword ptr ds:[unk_8d3440]
mov dword ptr [esp + 054h], edx
fmul dword ptr ds:[unk_858cc4]
fstp dword ptr [esp + 01Ch]
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 01Ch]
fmul dword ptr [esi + 0988h]
fstp dword ptr [esi + 0988h]
fld dword ptr ds:[unk_8d3440]
fchs
fstp dword ptr [esp + 014h]
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
mov eax, ebp
imul eax, ebp
fmul dword ptr ds:[unk_858c7c]
test edi, edi
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 054h]
fsub dword ptr [esp + 014h]
fmulp st(1), st(0)
fadd dword ptr [esp + 014h]
fmul dword ptr [esp + 018h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esp + 02Ch]
fadd dword ptr [esi + 0988h]
fst dword ptr [esi + 0988h]
fstp dword ptr [esp + 020h]
jl near ptr loc_6cbbce
fld dword ptr ds:[unk_8d343c]
mov ecx, dword ptr ds:[unk_8d343c]
fchs
mov dword ptr [esp + 068h], ecx
fstp dword ptr [esp + 014h]
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
shl edi, 5
add edi, esi
cmp ebx, 013h
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 068h]
fsub dword ptr [esp + 014h]
fmul st(0), st(1)
fadd dword ptr [esp + 014h]
fmul dword ptr [esp + 018h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esp + 02Ch]
fadd dword ptr [edi + 06C4h]
fstp dword ptr [edi + 06C4h]
fstp st(0)
fld dword ptr ds:[unk_8d3438]
fmul dword ptr [edi + 06B8h]
jne short loc_6cbbc6
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 01Ch]
jmp near ptr loc_6cbe0b
loc_6cbbc6:
fsubr dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
loc_6cbbce:
fld dword ptr [esp + 01Ch]
jmp near ptr loc_6cbe0b
loc_6cbbd7:
fild dword ptr [esp + 018h]
mov edx, dword ptr ds:[unk_8d3434]
mov dword ptr [esp + 070h], edx
fst dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858cc4]
fsubr dword ptr ds:[fOne]
fmul dword ptr [esi + 098Ch]
fstp dword ptr [esi + 098Ch]
fld dword ptr ds:[unk_8d3434]
fchs
fstp dword ptr [esp + 01Ch]
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
mov eax, ebp
imul eax, ebp
fmul dword ptr ds:[unk_858c7c]
test edi, edi
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 070h]
fsub dword ptr [esp + 01Ch]
fmulp st(1), st(0)
fadd dword ptr [esp + 01Ch]
fmul dword ptr [esp + 018h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esp + 02Ch]
fadd dword ptr [esi + 098Ch]
fst dword ptr [esi + 098Ch]
fstp dword ptr [esp + 024h]
jl near ptr loc_6cbced
fld dword ptr ds:[unk_8d3430]
mov ecx, dword ptr ds:[unk_8d3430]
fchs
mov dword ptr [esp + 058h], ecx
fstp dword ptr [esp + 01Ch]
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
shl edi, 5
add edi, esi
cmp ebx, 013h
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 058h]
fsub dword ptr [esp + 01Ch]
fmul st(0), st(1)
fadd dword ptr [esp + 01Ch]
fmul dword ptr [esp + 018h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esp + 02Ch]
fadd dword ptr [edi + 06C4h]
fstp dword ptr [edi + 06C4h]
fstp st(0)
fld dword ptr ds:[unk_8d342c]
fmul dword ptr [edi + 06B8h]
jne short loc_6cbce5
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858fcc]
jmp near ptr loc_6cbe0b
loc_6cbce5:
fsubr dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
loc_6cbced:
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858fcc]
jmp near ptr loc_6cbe0b
loc_6cbcfc:
fild dword ptr [esp + 018h]
mov edx, dword ptr ds:[unk_8d3428]
mov dword ptr [esp + 06Ch], edx
fst dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858cc4]
fsubr dword ptr ds:[fOne]
fmul dword ptr [esi + 0990h]
fstp dword ptr [esi + 0990h]
fld dword ptr ds:[unk_8d3428]
fchs
fstp dword ptr [esp + 01Ch]
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
mov eax, ebp
imul eax, ebp
fmul dword ptr ds:[unk_858c7c]
test edi, edi
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 06Ch]
fsub dword ptr [esp + 01Ch]
fmulp st(1), st(0)
fadd dword ptr [esp + 01Ch]
fmul dword ptr [esp + 018h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esp + 02Ch]
fadd dword ptr [esi + 0990h]
fst dword ptr [esi + 0990h]
fstp dword ptr [esp + 028h]
jl near ptr loc_6cbe01
fld dword ptr ds:[unk_8d3424]
mov ecx, dword ptr ds:[unk_8d3424]
fchs
mov dword ptr [esp + 050h], ecx
fstp dword ptr [esp + 01Ch]
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
shl edi, 5
add edi, esi
cmp ebx, 013h
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 050h]
fsub dword ptr [esp + 01Ch]
fmul st(0), st(1)
fadd dword ptr [esp + 01Ch]
fmul dword ptr [esp + 018h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esp + 02Ch]
fadd dword ptr [edi + 06C4h]
fstp dword ptr [edi + 06C4h]
fstp st(0)
fld dword ptr ds:[unk_8d3420]
fmul dword ptr [edi + 06B8h]
jne short loc_6cbdf9
fadd dword ptr [esp + 028h]
jmp short loc_6cbdfd
loc_6cbdf9:
fsubr dword ptr [esp + 028h]
loc_6cbdfd:
fstp dword ptr [esp + 028h]
loc_6cbe01:
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c84]
loc_6cbe0b:
fst dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6cc0d9
test byte ptr [esi + 042Bh], 040h
jne near ptr loc_6cc0d9
fld dword ptr [esp + 02Ch]
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 041h
je short loc_6cbe4b
call near ptr _rand
test al, 7
jne near ptr loc_6cc0d9
loc_6cbe4b:
mov edx, dword ptr ds:[unk_b6f03c]
test edx, edx
je short loc_6cbe5a
add edx, 030h
jmp short loc_6cbe5f
loc_6cbe5a:
mov edx, offset unk_b6f02c
loc_6cbe5f:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_6cbe6c
lea eax, [esi + 4]
loc_6cbe6c:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_859aec]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jnp short loc_6cbea9
test byte ptr [esi + 036h], 0F8h
jne near ptr loc_6cc0d9
loc_6cbea9:
mov eax, dword ptr [esi + ebx*4 + 0648h]
test eax, eax
je near ptr loc_6cc0d9
mov edx, dword ptr [eax + 040h]
add eax, 040h
mov dword ptr [esp + 038h], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 03Ch], edx
mov eax, dword ptr [eax + 8]
lea edx, [esp + 038h]
push edx
mov dword ptr [esp + 044h], eax
push ecx
lea eax, [esp + 0A4h]
push eax
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
add esp, 0Ch
mov dword ptr [esp + 038h], ecx
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [eax + 4]
push ecx
push 03F800000h
push 03F800000h
push 03E4CCCCDh
push 0
mov dword ptr [esp + 050h], edx
mov eax, dword ptr [eax + 8]
push 0
push 0
lea ecx, [esp + 09Ch]
mov dword ptr [esp + 05Ch], eax
call near ptr _ZN11FxPrtMult_cC2Efffffff
fld dword ptr [esi + 044h]
fmul dword ptr ds:[unk_858c84]
fld dword ptr [esi + 048h]
fmul dword ptr ds:[unk_858c84]
fld dword ptr [esi + 04Ch]
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 07Ch]
fxch st(1)
fmul dword ptr ds:[unk_858b40]
fstp dword ptr [esp + 05Ch]
mov edx, dword ptr [esp + 05Ch]
mov dword ptr [esp + 044h], edx
fmul dword ptr ds:[unk_858b40]
fstp dword ptr [esp + 060h]
fld dword ptr [esp + 07Ch]
mov eax, dword ptr [esp + 060h]
fmul dword ptr ds:[unk_858b40]
mov dword ptr [esp + 048h], eax
fstp dword ptr [esp + 064h]
mov ecx, dword ptr [esp + 064h]
mov dword ptr [esp + 04Ch], ecx
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_871a74]
fadd dword ptr ds:[unk_858c20]
fmul dword ptr [esp + 044h]
fstp dword ptr [esp + 044h]
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_871a74]
fadd dword ptr ds:[unk_858c20]
fmul dword ptr [esp + 048h]
fstp dword ptr [esp + 048h]
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_871a74]
fadd dword ptr ds:[unk_858c20]
fmul dword ptr [esp + 04Ch]
fstp dword ptr [esp + 04Ch]
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [esp + 098h]
fld dword ptr [esp + 018h]
fchs
fst dword ptr [esp + 014h]
fstp dword ptr [esp + 01Ch]
call near ptr _rand
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
mov dword ptr [esp + 034h], edx
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 01Ch]
fmul st(0), st(1)
fadd dword ptr [esp + 01Ch]
fadd dword ptr [esp + 038h]
fstp dword ptr [esp + 038h]
fstp st(0)
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 030h], eax
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 034h]
fmul st(0), st(1)
fadd dword ptr [esp + 034h]
fadd dword ptr [esp + 03Ch]
fstp dword ptr [esp + 03Ch]
fstp st(0)
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
push 0
push 03F19999Ah
push 03F99999Ah
fmul dword ptr ds:[unk_858c7c]
push 0BF800000h
fld dword ptr [esp + 028h]
lea ecx, [esp + 090h]
fsub dword ptr [esp + 040h]
push ecx
mov ecx, dword ptr ds:[pSmokehugeFx]
push 0
fmul st(0), st(1)
lea edx, [esp + 05Ch]
push edx
fadd dword ptr [esp + 04Ch]
lea eax, [esp + 054h]
push eax
fadd dword ptr [esp + 060h]
fstp dword ptr [esp + 060h]
fstp st(0)
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
loc_6cc0d9:
inc ebx
cmp ebx, 019h
mov dword ptr [esp + 014h], ebx
db 0Fh,08Ch,0A9h,0F8h,0FFh,0FFh ; jl 0x6cb990
xor ebx, ebx
pop ebp
loc_6cc0ea:
mov cl, byte ptr [esi + 036h]
shr cl, 3
test cl, cl
je near ptr loc_6cc1a6
cmp cl, 8
je near ptr loc_6cc1a6
cmp cl, 3
je near ptr loc_6cc1a6
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858cdc]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esi + 09C4h]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 041h
jne short loc_6cc188
fld dword ptr [esi + 09C4h]
fcomp dword ptr ds:[unk_8d33d0]
fnstsw ax
test ah, 041h
jne short loc_6cc167
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
pop edi
fmul dword ptr ds:[unk_859cd8]
pop ebx
mov byte ptr [esi + 0B8h], 0
fsubr dword ptr [esi + 09C4h]
fstp dword ptr [esi + 09C4h]
pop esi
add esp, 098h
ret
loc_6cc167:
fld dword ptr [esi + 09C4h]
pop edi
fsub dword ptr [esp + 028h]
pop ebx
mov byte ptr [esi + 0B8h], 0
fstp dword ptr [esi + 09C4h]
pop esi
add esp, 098h
ret
loc_6cc188:
mov al, byte ptr [esi + 0428h]
pop edi
mov dword ptr [esi + 09C4h], ebx
and al, 0EFh
pop ebx
mov byte ptr [esi + 0428h], al
pop esi
add esp, 098h
ret
loc_6cc1a6:
fld dword ptr [esi + 0994h]
mov edx, dword ptr ds:[unk_8d33d0]
fcomp dword ptr ds:[fZero]
mov dword ptr [esp + 010h], edx
fnstsw ax
test ah, 041h
jne short loc_6cc1d1
fld dword ptr ds:[unk_8d33d4]
fsub dword ptr ds:[unk_8d33d0]
jmp short loc_6cc1f0
loc_6cc1d1:
fld dword ptr [esi + 0994h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6cc200
fld dword ptr ds:[unk_8d33d0]
fsub dword ptr ds:[unk_8d33cc]
loc_6cc1f0:
fmul dword ptr [esi + 0994h]
fadd dword ptr ds:[unk_8d33d0]
fstp dword ptr [esp + 010h]
loc_6cc200:
test cl, cl
je short loc_6cc20d
cmp cl, 8
jne near ptr loc_6cc2ce
loc_6cc20d:
xor eax, eax
cmp word ptr [esi + 022h], 01D0h
setne al
lea eax, [eax + eax*1 + 1]
mov edi, eax
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
je short loc_6cc22a
add eax, 030h
jmp short loc_6cc22d
loc_6cc22a:
lea eax, [esi + 4]
loc_6cc22d:
mov ecx, dword ptr [eax + 8]
push edi
push ecx
mov ecx, esi
call near ptr _ZN8CVehicle18HeightAboveCeilingEf12eFlightModel
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6cc2ce
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
je short loc_6cc256
add eax, 030h
jmp short loc_6cc259
loc_6cc256:
lea eax, [esi + 4]
loc_6cc259:
mov edx, dword ptr [eax + 8]
push edi
push edx
mov ecx, esi
call near ptr _ZN8CVehicle18HeightAboveCeilingEf12eFlightModel
fmul dword ptr ds:[unk_858b38]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6cc282
fstp st(0)
fld dword ptr ds:[fZero]
loc_6cc282:
fmul dword ptr [esp + 010h]
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
fstp dword ptr [esp + 010h]
je short loc_6cc296
add eax, 030h
jmp short loc_6cc299
loc_6cc296:
lea eax, [esi + 4]
loc_6cc299:
mov eax, dword ptr [eax + 8]
push edi
push eax
mov ecx, esi
call near ptr _ZN8CVehicle18HeightAboveCeilingEf12eFlightModel
fmul dword ptr ds:[unk_858cec]
fsubr dword ptr [esi + 0994h]
fld dword ptr ds:[fMinusOne]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6cc2c8
fstp st(0)
fld dword ptr ds:[fMinusOne]
loc_6cc2c8:
fstp dword ptr [esi + 0994h]
loc_6cc2ce:
fld dword ptr [esp + 010h]
mov al, byte ptr [esi + 042Bh]
fsub dword ptr [esi + 09C4h]
shr al, 6
and al, 1
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_8d33d8]
fadd dword ptr [esi + 09C4h]
fstp dword ptr [esi + 09C4h]
je short loc_6cc318
mov cl, byte ptr [esi + 0428h]
and cl, 0EFh
mov dword ptr [esi + 09C4h], ebx
mov dword ptr [esi + 0994h], ebx
mov byte ptr [esi + 0428h], cl
loc_6cc318:
mov cx, word ptr [esi + 022h]
cmp cx, 01D0h
jne short loc_6cc361
test al, al
jne near ptr loc_6cc480
test byte ptr [esi + 0428h], 010h
je near ptr loc_6cc480
mov ecx, dword ptr [esi + 0994h]
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
push ecx
mov ecx, dword ptr [esp + 020h]
push edx
push eax
push ecx
push 1
mov ecx, esi
call near ptr _ZN8CVehicle13FlyingControlE12eFlightModelffff
pop edi
pop ebx
pop esi
add esp, 098h
ret
loc_6cc361:
test byte ptr [esi + 0428h], 010h
je near ptr loc_6cc480
fld dword ptr [esi + 09C4h]
fcomp dword ptr ds:[unk_8d33cc]
fnstsw ax
test ah, 041h
je short loc_6cc3b1
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp qword ptr ds:[unk_859068]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne near ptr loc_6cc480
loc_6cc3b1:
cmp cx, 0208h
jne near ptr loc_6cc461
test byte ptr [esi + 036h], 0F8h
jne near ptr loc_6cc461
movzx edx, word ptr [esi + 086Ch]
movsx eax, word ptr ds:[unk_8d33c8]
cmp edx, eax
jl near ptr loc_6cc461
mov eax, dword ptr ds:[unk_a9b76c]
mov edi, dword ptr [esi + 0388h]
xor ecx, ecx
mov cl, byte ptr [eax + 04Ah]
push ecx
mov ecx, offset mod_HandlingManager
call near ptr _ZN16cHandlingDataMgr16GetFlyingPointerEh
fld dword ptr [esi + 0994h]
fcomp qword ptr ds:[unk_859ef8]
mov dword ptr [esi + 0388h], eax
fnstsw ax
test ah, 041h
je short loc_6cc422
cmp byte ptr [esi + 0960h], 4
jae short loc_6cc451
test dword ptr [esi + 040h], 08000000h
jne short loc_6cc451
loc_6cc422:
fld dword ptr ds:[unk_8d341c]
mov edx, dword ptr [esp + 020h]
fmul dword ptr [esi + 0994h]
mov eax, dword ptr [esp + 01Ch]
sub esp, 8
mov ecx, esi
fstp dword ptr [esp + 4]
fld dword ptr [esp + 02Ch]
fchs
fstp dword ptr [esp]
push edx
push eax
push 6
call near ptr _ZN8CVehicle13FlyingControlE12eFlightModelffff
loc_6cc451:
mov dword ptr [esi + 0388h], edi
pop edi
pop ebx
pop esi
add esp, 098h
ret
loc_6cc461:
mov ecx, dword ptr [esi + 0994h]
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
push ecx
mov ecx, dword ptr [esp + 020h]
push edx
push eax
push ecx
push 3
mov ecx, esi
call near ptr _ZN8CVehicle13FlyingControlE12eFlightModelffff
loc_6cc480:
pop edi
pop ebx
loc_6cc482:
pop esi
add esp, 098h
ret
mov edi, edi
loc_6cc48c:
dd offset loc_6cb9f1
dd offset loc_6cb9f1
dd offset loc_6cb9f1
dd offset loc_6cb9f1
dd offset loc_6cbaba
dd offset loc_6cbbd7
dd offset loc_6cbbd7
dd offset loc_6cbcfc
dd offset loc_6cbcfc
.text ends
end
