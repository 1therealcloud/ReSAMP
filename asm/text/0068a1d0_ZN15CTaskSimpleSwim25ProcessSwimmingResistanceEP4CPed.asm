.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _?MaxDivingDepth:byte
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __CIpow:near
extern _max:near
extern fOne:byte
extern fZero:byte
extern gravity:byte
extern sub_4abba0:near
extern unk_858b8c:byte
extern unk_858cdc:byte
extern unk_858ef0:byte
extern unk_858ef4:byte
extern unk_858f34:byte
extern unk_859ab0:byte
extern unk_8708c0:byte
extern unk_8708c4:byte
extern unk_8708c8:byte
extern unk_8708cc:byte
extern unk_8708d0:byte
extern unk_8708d4:byte
extern unk_8708d8:byte
extern unk_8708dc:byte
extern unk_8708e0:byte
extern unk_8708e4:byte
extern unk_8708e8:byte
extern unk_870950:byte
public _ZN15CTaskSimpleSwim25ProcessSwimmingResistanceEP4CPed
public loc_68a20f
public loc_68a259
public loc_68a25d
public loc_68a270
public loc_68a287
public loc_68a2fe
public loc_68a334
public loc_68a36e
public loc_68a39d
public loc_68a43a
public loc_68a4d0
public loc_68a4d8
public loc_68a570
public loc_68a590
public loc_68a593
public loc_68a5de
public loc_68a608
public loc_68a60f
public loc_68a637
public loc_68a658
public loc_68a6aa
public loc_68a6da
public loc_68a6e1
public loc_68a6f5
public loc_68a6fc
public loc_68a73e
public loc_68a76f
public loc_68a7a9
public loc_68a7ce
public loc_68a7d1
public loc_68a80f
public loc_68a828
public loc_68a854
public loc_68a86d
public loc_68a873
public loc_68a880
public loc_68a89a
public loc_68a8bb
public loc_68a8be
public loc_68a8c8
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleSwim25ProcessSwimmingResistanceEP4CPed:
sub esp, 02Ch
push esi
mov esi, dword ptr [esp + 034h]
push edi
mov edi, ecx
movsx eax, word ptr [edi + 0Ah]
cmp eax, 5
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 8], 0BF800000h
db 0Fh,087h,0D0h,02h,00h,00h ; ja 0x68a4d8
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x68a8c8]
dd offset loc_68a8c8
loc_68a20f:
mov eax, dword ptr [esi + 018h]
push ebx
push 0137h
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, dword ptr [esi + 018h]
push 0138h
push ecx
mov ebx, eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
fld dword ptr ds:[fZero]
add esp, 010h
test ebx, ebx
mov dword ptr [esp + 010h], 03F800000h
je short loc_68a259
fstp st(0)
fld dword ptr ds:[unk_8708c4]
fmul dword ptr [ebx + 018h]
fld dword ptr ds:[fOne]
fsub dword ptr [ebx + 018h]
jmp short loc_68a25d
loc_68a259:
fld dword ptr [esp + 010h]
loc_68a25d:
test eax, eax
pop ebx
je short loc_68a270
fld dword ptr ds:[unk_8708c8]
fmul dword ptr [eax + 018h]
faddp st(2), st(0)
fsub dword ptr [eax + 018h]
loc_68a270:
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_68a287
fstp st(0)
fld dword ptr ds:[fZero]
loc_68a287:
fmul dword ptr ds:[unk_8708c0]
mov eax, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 04D8h]
mov dword ptr [esp + 0Ch], edx
fadd st(0), st(1)
fstp dword ptr [esp + 8]
fstp st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr [eax]
fld dword ptr [esp + 0Ch]
fmul dword ptr [eax + 4]
fld dword ptr [esp + 0Ch]
fmul dword ptr [eax + 8]
fstp dword ptr [esp + 024h]
fxch st(1)
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 024h]
fld dword ptr [esi + 04DCh]
fld st(0)
fmul dword ptr [eax + 010h]
fld st(1)
fmul dword ptr [eax + 014h]
fstp dword ptr [esp + 020h]
fxch st(1)
fmul dword ptr [eax + 018h]
fstp dword ptr [esp + 024h]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 020h]
fadd st(0), st(2)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 024h]
fadd st(0), st(1)
jmp near ptr loc_68a4d0
loc_68a2fe:
mov esi, dword ptr [esp + 038h]
mov eax, dword ptr [esi + 018h]
push 080h
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, eax
add esp, 8
test ecx, ecx
jne short loc_68a334
mov ecx, dword ptr [esi + 018h]
push 013Ch
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, eax
add esp, 8
test ecx, ecx
je near ptr loc_68a8be
loc_68a334:
fld dword ptr [ecx + 020h]
mov edx, dword ptr [ecx + 014h]
fld dword ptr [edx + 010h]
fcompp
fnstsw ax
test ah, 041h
jne near ptr loc_68a8be
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 1
je short loc_68a36e
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_68a8be
loc_68a36e:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push ecx
fmul dword ptr [esi + 08Ch]
mov ecx, esi
fmul dword ptr ds:[unk_8708dc]
fmul dword ptr ds:[gravity]
fstp dword ptr [esp]
push 0
push 0
call near ptr sub_4abba0
pop edi
pop esi
add esp, 02Ch
ret 4
loc_68a39d:
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 04D8h]
mov dword ptr [esp + 038h], ecx
fld dword ptr [esp + 038h]
fmul dword ptr [eax]
mov edx, dword ptr [esi + 018h]
fld dword ptr [esp + 038h]
push 0139h
fmul dword ptr [eax + 4]
push edx
fld dword ptr [esp + 040h]
fmul dword ptr [eax + 8]
fstp dword ptr [esp + 02Ch]
fxch st(1)
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 02Ch]
fld dword ptr [esi + 04DCh]
fld st(0)
fmul dword ptr [eax + 010h]
fld st(1)
fmul dword ptr [eax + 014h]
fstp dword ptr [esp + 028h]
fxch st(1)
fmul dword ptr [eax + 018h]
fstp dword ptr [esp + 02Ch]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 028h]
fadd st(0), st(2)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 02Ch]
fadd st(0), st(1)
fstp dword ptr [esp + 020h]
fstp st(0)
fstp st(0)
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
je near ptr loc_68a4d8
fld dword ptr [eax + 020h]
mov eax, dword ptr [eax + 014h]
fdiv dword ptr [eax + 010h]
fmul dword ptr ds:[unk_858ef4]
fstp dword ptr [esp + 018h]
jmp near ptr loc_68a4d8
loc_68a43a:
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 04D8h]
mov dword ptr [esp + 038h], ecx
fld dword ptr [esp + 038h]
fmul dword ptr [eax]
mov edx, dword ptr [esi + 04DCh]
fld dword ptr [esp + 038h]
fmul dword ptr [eax + 4]
fld dword ptr [esp + 038h]
fmul dword ptr [eax + 8]
fstp dword ptr [esp + 024h]
fxch st(1)
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 024h]
fld dword ptr [edi + 024h]
fcos
fld st(0)
fmul dword ptr [eax + 010h]
fld st(1)
fmul dword ptr [eax + 014h]
fstp dword ptr [esp + 020h]
fxch st(1)
fmul dword ptr [eax + 018h]
mov dword ptr [esp + 038h], edx
fstp dword ptr [esp + 024h]
fmul dword ptr [esp + 038h]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 038h]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 038h]
fstp dword ptr [esp + 024h]
fxch st(1)
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
fadd st(0), st(2)
fstp dword ptr [esp + 014h]
fld dword ptr [edi + 024h]
fsin
fmul dword ptr [esi + 04DCh]
fld dword ptr [esp + 024h]
fadd st(0), st(2)
faddp st(1), st(0)
fadd dword ptr ds:[unk_8708cc]
loc_68a4d0:
fstp dword ptr [esp + 018h]
fstp st(0)
fstp st(0)
loc_68a4d8:
fld dword ptr ds:[unk_8708d0]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fld dword ptr [esp + 010h]
lea eax, [esi + 044h]
mov ecx, eax
fmul st(0), st(1)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
fmul st(0), st(1)
fstp dword ptr [esp + 020h]
fmul dword ptr [esp + 018h]
fld st(1)
fmul dword ptr [eax]
fld st(2)
fmul dword ptr [eax + 4]
fxch st(3)
fmul dword ptr [eax + 8]
fstp dword ptr [esp + 030h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esp + 010h]
fxch st(1)
mov dword ptr [ecx], edx
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 030h]
mov edx, dword ptr [esp + 014h]
fadd st(0), st(1)
mov dword ptr [ecx + 4], edx
fstp dword ptr [esp + 018h]
mov edx, dword ptr [esp + 018h]
fstp st(0)
mov dword ptr [ecx + 8], edx
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [eax]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [eax + 4]
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_68a570
lea ecx, [esi + 4]
loc_68a570:
test eax, eax
fxch st(1)
fadd dword ptr [ecx]
fstp dword ptr [esp + 01Ch]
fadd dword ptr [ecx + 4]
mov dword ptr [esp + 038h], 0
fstp dword ptr [esp + 020h]
je short loc_68a590
add eax, 030h
jmp short loc_68a593
loc_68a590:
lea eax, [esi + 4]
loc_68a593:
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [esp + 020h]
push 0
push 1
lea ecx, [esp + 040h]
push ecx
mov ecx, dword ptr [esp + 028h]
push edx
push eax
push ecx
call near ptr _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector
add esp, 018h
test al, al
je near ptr loc_68a873
cmp word ptr [edi + 0Ah], 4
jne short loc_68a60f
fld dword ptr [edi + 034h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_68a60f
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_68a5de
lea eax, [esi + 4]
loc_68a5de:
fld dword ptr ds:[unk_8708e8]
fadd dword ptr [eax + 8]
fcomp dword ptr [esp + 038h]
fnstsw ax
test ah, 041h
jne short loc_68a637
fld dword ptr [edi + 024h]
fcomp dword ptr ds:[unk_859ab0]
fnstsw ax
test ah, 041h
jne short loc_68a637
mov word ptr [edi + 0Ah], 0
loc_68a608:
mov dword ptr [edi + 034h], 0
loc_68a60f:
fld dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_68a873
mov eax, dword ptr [esi + 014h]
test eax, eax
je near ptr loc_68a7ce
add eax, 030h
jmp near ptr loc_68a7d1
loc_68a637:
fld dword ptr [edi + 024h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
lea eax, [ecx + 030h]
jp near ptr loc_68a6f5
test ecx, ecx
fld dword ptr [edi + 024h]
jne short loc_68a658
lea eax, [esi + 4]
loc_68a658:
fsin
fsubr dword ptr [eax + 8]
fadd dword ptr ds:[unk_8708e8]
fcomp dword ptr [esp + 038h]
fnstsw ax
test ah, 041h
jne short loc_68a6aa
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_8708e0]
fadd dword ptr [edi + 034h]
fst dword ptr [edi + 034h]
fcomp dword ptr ds:[unk_8708e4]
fnstsw ax
test ah, 041h
jne short loc_68a6e1
mov edx, dword ptr ds:[unk_8708e4]
mov dword ptr [edi + 034h], edx
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [edi + 034h]
fadd dword ptr [edi + 024h]
fstp dword ptr [edi + 024h]
jmp near ptr loc_68a60f
loc_68a6aa:
fld dword ptr [edi + 034h]
fcomp dword ptr ds:[unk_858cdc]
fnstsw ax
test ah, 041h
jne short loc_68a6da
fld dword ptr [edi + 034h]
fmul dword ptr ds:[unk_858ef0]
fstp dword ptr [edi + 034h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [edi + 034h]
fadd dword ptr [edi + 024h]
fstp dword ptr [edi + 024h]
jmp near ptr loc_68a60f
loc_68a6da:
mov dword ptr [edi + 034h], 0
loc_68a6e1:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [edi + 034h]
fadd dword ptr [edi + 024h]
fstp dword ptr [edi + 024h]
jmp near ptr loc_68a60f
loc_68a6f5:
test ecx, ecx
jne short loc_68a6fc
lea eax, [esi + 4]
loc_68a6fc:
fld dword ptr ds:[unk_8708e8]
fadd dword ptr [eax + 8]
fcomp dword ptr [esp + 038h]
fnstsw ax
test ah, 041h
jne near ptr loc_68a7a9
fld dword ptr ds:[unk_8708e4]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 0Ch]
fld dword ptr [edi + 034h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_68a73e
fld dword ptr [edi + 034h]
fmul dword ptr ds:[unk_858ef0]
fstp dword ptr [edi + 034h]
loc_68a73e:
fld dword ptr [edi + 034h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp short loc_68a76f
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov eax, dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_8708e0]
push ecx
fadd dword ptr [edi + 034h]
fstp dword ptr [esp]
push eax
call near ptr _max
fstp dword ptr [edi + 034h]
add esp, 8
loc_68a76f:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [edi + 034h]
fadd dword ptr [edi + 024h]
fst dword ptr [edi + 024h]
fld dword ptr ds:[unk_8708c0]
fsub dword ptr ds:[unk_8708c8]
fxch st(1)
fmul dword ptr ds:[unk_870950]
fmulp st(1), st(0)
fmul dword ptr ds:[unk_858f34]
fadd dword ptr ds:[unk_8708c8]
fstp dword ptr [esp + 8]
jmp near ptr loc_68a60f
loc_68a7a9:
fld dword ptr [edi + 034h]
fcomp dword ptr ds:[unk_858cdc]
fnstsw ax
test ah, 041h
jne near ptr loc_68a608
fld dword ptr [edi + 034h]
fmul dword ptr ds:[unk_858ef0]
fstp dword ptr [edi + 034h]
jmp near ptr loc_68a60f
loc_68a7ce:
lea eax, [esi + 4]
loc_68a7d1:
fld dword ptr [esp + 8]
fadd dword ptr [eax + 8]
fsubr dword ptr [esp + 038h]
fst dword ptr [esp + 038h]
fdiv dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_8708d4]
fstp dword ptr [esp + 0Ch]
fcom dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esp + 8], ecx
fnstsw ax
test ah, 041h
jne short loc_68a80f
fstp st(0)
fld dword ptr [esp + 8]
loc_68a80f:
fld dword ptr [esp + 0Ch]
fchs
fst dword ptr [esp + 0Ch]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_68a828
fstp st(0)
fld dword ptr [esp + 0Ch]
loc_68a828:
fsub dword ptr [esi + 04Ch]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_8708d8]
fstp dword ptr [esp + 0Ch]
fcom dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esp + 8], edx
fnstsw ax
test ah, 041h
jne short loc_68a854
fstp st(0)
fld dword ptr [esp + 8]
loc_68a854:
fld dword ptr [esp + 0Ch]
fchs
fst dword ptr [esp + 0Ch]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_68a86d
fstp st(0)
fld dword ptr [esp + 0Ch]
loc_68a86d:
fadd dword ptr [esi + 04Ch]
fstp dword ptr [esi + 04Ch]
loc_68a873:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_68a880
lea eax, [esi + 4]
loc_68a880:
fld dword ptr [eax + 8]
fcomp dword ptr ds:[_?MaxDivingDepth]
fnstsw ax
test ah, 5
jp short loc_68a8be
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_68a89a
lea eax, [esi + 4]
loc_68a89a:
mov dword ptr [eax + 8], 0C28A0000h
fld dword ptr [esi + 04Ch]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_68a8bb
fstp st(0)
fld dword ptr ds:[fZero]
loc_68a8bb:
fstp dword ptr [esi + 04Ch]
loc_68a8be:
pop edi
pop esi
add esp, 02Ch
ret 4
mov edi, edi
loc_68a8c8:
dd offset loc_68a20f
dd offset loc_68a20f
dd offset loc_68a20f
dd offset loc_68a39d
dd offset loc_68a43a
dd offset loc_68a2fe
.text ends
end
