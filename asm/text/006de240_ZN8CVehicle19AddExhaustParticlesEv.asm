.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Magnitude:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern _ZN5CBike19CalculateLeanMatrixEv:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN7CMatrixC2ERKS_:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _eh_handler_6de240:near
extern _rand:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern pBubbleFx:byte
extern pSmokeII_3_expandFx:byte
extern randomf:near
extern sub_509760:near
extern unk_858b8c:byte
extern unk_858c7c:byte
extern unk_858c84:byte
extern unk_858ca4:byte
extern unk_858cc4:byte
extern unk_858f14:byte
extern unk_858fb4:byte
extern unk_859a44:byte
extern unk_8d367c:byte
extern unk_8d3680:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_c1cdb4:byte
extern unk_c1cdb8:byte
public _ZN8CVehicle19AddExhaustParticlesEv
public loc_6de279
public loc_6de287
public loc_6de28c
public loc_6de2e5
public loc_6de38a
public loc_6de39e
public loc_6de3bd
public loc_6de3c9
public loc_6de3cd
public loc_6de3cf
public loc_6de463
public loc_6de47e
public loc_6de494
public loc_6de500
public loc_6de563
public loc_6de5d9
public loc_6de5dd
public loc_6de5fe
public loc_6de602
public loc_6de633
public loc_6de67d
public loc_6de6a0
public loc_6de6f3
public loc_6de716
public loc_6de71b
public loc_6de795
public loc_6de7b4
public loc_6de802
public loc_6de81f
public loc_6de825
public loc_6de82a
public loc_6de831
public loc_6de832
public loc_6de85e
public loc_6de860
public loc_6de861
.text segment byte public use32 'CODE'
_ZN8CVehicle19AddExhaustParticlesEv:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6de240
push eax
mov dword ptr fs:[0], esp
sub esp, 0B8h
push esi
mov esi, ecx
test dword ptr [esi + 01Ch], 020000h
jne near ptr loc_6de861
push ebx
mov ebx, dword ptr [esi + 014h]
test ebx, ebx
lea ecx, [ebx + 030h]
jne short loc_6de279
lea ecx, [esi + 4]
loc_6de279:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_6de287
add eax, 030h
jmp short loc_6de28c
loc_6de287:
mov eax, offset unk_b6f02c
loc_6de28c:
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax]
fsub dword ptr [ecx]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fcom dword ptr ds:[unk_858fb4]
fnstsw ax
test ah, 041h
je near ptr loc_6de85e
fcomp dword ptr ds:[unk_859a44]
fnstsw ax
test ah, 041h
jne short loc_6de2e5
mov edx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
xor eax, eax
mov al, byte ptr [esi + 022h]
add eax, edx
test al, 1
je near ptr loc_6de860
loc_6de2e5:
movsx ecx, word ptr [esi + 022h]
push edi
mov edi, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [edi + 05Ch]
add edx, 048h
mov eax, dword ptr [edx]
mov dword ptr [esp + 064h], eax
mov ecx, dword ptr [edx + 4]
fld dword ptr [esp + 064h]
mov dword ptr [esp + 068h], ecx
mov edx, dword ptr [edx + 8]
fmul dword ptr ds:[fMinusOne]
mov dword ptr [esp + 040h], ecx
mov dword ptr [esp + 03Ch], eax
push ebx
lea ecx, [esp + 080h]
fstp dword ptr [esp + 040h]
mov dword ptr [esp + 070h], edx
mov dword ptr [esp + 048h], edx
call near ptr _ZN7CMatrixC2ERKS_
mov eax, dword ptr [esi + 0384h]
mov ebx, dword ptr [eax + 0CCh]
mov eax, dword ptr [esi + 0594h]
shr ebx, 0Dh
and bl, 1
cmp eax, 9
mov dword ptr [esp + 0CCh], 0
jne short loc_6de3cf
mov ecx, esi
call near ptr _ZN5CBike19CalculateLeanMatrixEv
lea ecx, [esi + 05CCh]
push ecx
lea ecx, [esp + 080h]
call near ptr _ZN7CMatrixaSERKS_
mov ax, word ptr [esi + 022h]
cmp ax, 0209h
jne short loc_6de38a
mov al, byte ptr [esi + 0438h]
cmp al, 1
je short loc_6de3cd
jmp short loc_6de3c9
loc_6de38a:
cmp ax, 020Ah
jne short loc_6de3bd
mov al, byte ptr [esi + 0438h]
test al, al
je short loc_6de39e
cmp al, 1
jne short loc_6de3cf
loc_6de39e:
mov edx, dword ptr [edi + 05Ch]
add edx, 084h
mov eax, dword ptr [edx]
mov dword ptr [esp + 03Ch], eax
mov ecx, dword ptr [edx + 4]
mov dword ptr [esp + 040h], ecx
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 044h], edx
jmp short loc_6de3cf
loc_6de3bd:
cmp ax, 0245h
jne short loc_6de3cf
mov al, byte ptr [esi + 0438h]
loc_6de3c9:
cmp al, 2
jne short loc_6de3cf
loc_6de3cd:
mov bl, 1
loc_6de3cf:
lea eax, [esp + 024h]
push eax
lea ecx, [esp + 068h]
push ecx
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 034h], 0
call near ptr sub_509760
add esp, 8
test al, al
je near ptr loc_6de832
mov eax, dword ptr [esi + 014h]
mov dword ptr [esp + 020h], 0
fld dword ptr [eax + 018h]
fmul dword ptr [esi + 04Ch]
push ebp
fld dword ptr [eax + 014h]
lea ebp, [esi + 044h]
fmul dword ptr [ebp + 4]
faddp st(1), st(0)
fld dword ptr [eax + 010h]
fmul dword ptr [ebp]
faddp st(1), st(0)
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 5
jp short loc_6de47e
test byte ptr ds:[unk_c1cdb8], 1
jne short loc_6de463
mov edi, dword ptr ds:[unk_c1cdb8]
push 0BF666666h
or edi, 1
push 0BFE66666h
mov dword ptr ds:[unk_c1cdb8], edi
call near ptr randomf
fstp dword ptr ds:[unk_c1cdb4]
add esp, 8
loc_6de463:
mov eax, dword ptr [esi + 014h]
fld dword ptr ds:[unk_c1cdb4]
fmul dword ptr [eax + 010h]
fstp dword ptr [esp + 01Ch]
fld dword ptr ds:[unk_c1cdb4]
fmul dword ptr [eax + 014h]
jmp short loc_6de494
loc_6de47e:
fld dword ptr [ebp]
fmul dword ptr ds:[unk_858ca4]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esi + 048h]
fmul dword ptr ds:[unk_858ca4]
loc_6de494:
lea edx, [esp + 068h]
fstp dword ptr [esp + 020h]
push edx
lea eax, [esp + 084h]
push eax
lea ecx, [esp + 03Ch]
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
mov eax, dword ptr [esi + 040h]
mov edi, 08000000h
add esp, 0Ch
db 085h,0C7h ; test edi, eax
mov byte ptr [esp + 012h], 0
mov byte ptr [esp + 013h], 0
je short loc_6de500
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 038h]
push 0
push 1
lea edx, [esp + 020h]
push edx
mov edx, dword ptr [esp + 040h]
push eax
push ecx
push edx
call near ptr _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector
add esp, 018h
test al, al
je short loc_6de500
fld dword ptr [esp + 018h]
fcomp dword ptr [esp + 03Ch]
fnstsw ax
test ah, 1
jne short loc_6de500
mov byte ptr [esp + 012h], 1
loc_6de500:
test bl, bl
je short loc_6de563
lea eax, [esp + 040h]
push eax
lea ecx, [esp + 084h]
push ecx
lea edx, [esp + 07Ch]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 034h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 038h], edx
mov eax, dword ptr [eax + 8]
add esp, 0Ch
test dword ptr [esi + 040h], edi
mov dword ptr [esp + 030h], eax
je short loc_6de563
push 0
push 1
lea edi, [esp + 020h]
push edi
push eax
push edx
push ecx
call near ptr _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector
add esp, 018h
test al, al
je short loc_6de563
fld dword ptr [esp + 018h]
fcomp dword ptr [esp + 030h]
fnstsw ax
test ah, 1
jne short loc_6de563
mov byte ptr [esp + 013h], 1
loc_6de563:
mov eax, dword ptr [esi + 049Ch]
mov dword ptr [esp + 014h], eax
call near ptr _rand
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c7c]
fld st(0)
fadd st(0), st(1)
fadd dword ptr ds:[fOne]
fld dword ptr [esp + 014h]
fadd dword ptr ds:[unk_858f14]
fmulp st(1), st(0)
fcomp dword ptr ds:[unk_8d3680]
fnstsw ax
fstp st(0)
test ah, 041h
jne near ptr loc_6de831
mov ecx, ebp
call near ptr CVector__Magnitude
fmul dword ptr ds:[unk_858b8c]
fld dword ptr ds:[unk_858c84]
fsub st(0), st(1)
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6de5d9
fstp st(0)
mov dword ptr [esp + 014h], 0
jmp short loc_6de5dd
loc_6de5d9:
fstp dword ptr [esp + 014h]
loc_6de5dd:
fsubr dword ptr ds:[unk_858cc4]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6de5fe
fstp st(0)
mov dword ptr [esp + 018h], 0
jmp short loc_6de602
loc_6de5fe:
fstp dword ptr [esp + 018h]
loc_6de602:
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 014h]
push ecx
push 03F800000h
push 03E4CCCCDh
push edx
push 03F800000h
push 03F666666h
push 03F666666h
lea ecx, [esp + 068h]
call near ptr _ZN11FxPrtMult_cC2Efffffff
mov edi, 2
loc_6de633:
mov al, byte ptr [esp + 012h]
test al, al
push 0
push 03F19999Ah
je short loc_6de67d
mov eax, dword ptr [esi + 012Ch]
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858b8c]
push eax
push 0BF800000h
lea ecx, [esp + 05Ch]
push ecx
fstp dword ptr [esp + 06Ch]
mov ecx, dword ptr ds:[pBubbleFx]
push 0
lea edx, [esp + 034h]
push edx
lea eax, [esp + 050h]
mov dword ptr [esp + 078h], 03F19999Ah
push eax
jmp short loc_6de6a0
loc_6de67d:
mov ecx, dword ptr [esi + 012Ch]
push ecx
push 0BF800000h
lea edx, [esp + 05Ch]
push edx
push 0
lea eax, [esp + 034h]
lea ecx, [esp + 04Ch]
push eax
push ecx
mov ecx, dword ptr ds:[pSmokeII_3_expandFx]
loc_6de6a0:
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
test bl, bl
je short loc_6de71b
mov al, byte ptr [esp + 013h]
test al, al
push 0
push 03F19999Ah
je short loc_6de6f3
mov edx, dword ptr [esi + 012Ch]
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858b8c]
push edx
push 0BF800000h
lea eax, [esp + 05Ch]
push eax
fstp dword ptr [esp + 06Ch]
push 0
lea ecx, [esp + 034h]
push ecx
mov ecx, dword ptr ds:[pBubbleFx]
lea edx, [esp + 044h]
mov dword ptr [esp + 078h], 03F19999Ah
push edx
jmp short loc_6de716
loc_6de6f3:
mov eax, dword ptr [esi + 012Ch]
push eax
push 0BF800000h
lea ecx, [esp + 05Ch]
push ecx
mov ecx, dword ptr ds:[pSmokeII_3_expandFx]
push 0
lea edx, [esp + 034h]
push edx
lea eax, [esp + 044h]
push eax
loc_6de716:
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
loc_6de71b:
fld dword ptr [esi + 049Ch]
fcomp dword ptr ds:[unk_8d367c]
fnstsw ax
test ah, 041h
jne near ptr loc_6de82a
cmp byte ptr [esi + 04B4h], 3
jae near ptr loc_6de82a
call near ptr _rand
test al, 1
je short loc_6de7b4
mov al, byte ptr [esp + 012h]
test al, al
push 0
push 03F19999Ah
je short loc_6de795
mov ecx, dword ptr [esi + 012Ch]
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858b8c]
push ecx
push 0BF800000h
lea edx, [esp + 05Ch]
push edx
fstp dword ptr [esp + 06Ch]
push 0
lea eax, [esp + 034h]
lea ecx, [esp + 04Ch]
push eax
push ecx
mov ecx, dword ptr ds:[pBubbleFx]
mov dword ptr [esp + 07Ch], 03F19999Ah
jmp near ptr loc_6de825
loc_6de795:
mov edx, dword ptr [esi + 012Ch]
push edx
push 0BF800000h
lea eax, [esp + 05Ch]
push eax
push 0
lea ecx, [esp + 034h]
push ecx
lea edx, [esp + 050h]
push edx
jmp short loc_6de81f
loc_6de7b4:
test bl, bl
je short loc_6de82a
mov al, byte ptr [esp + 013h]
test al, al
push 0
push 03F19999Ah
je short loc_6de802
mov eax, dword ptr [esi + 012Ch]
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858b8c]
push eax
push 0BF800000h
lea ecx, [esp + 05Ch]
push ecx
fstp dword ptr [esp + 06Ch]
mov ecx, dword ptr ds:[pBubbleFx]
push 0
lea edx, [esp + 034h]
push edx
lea eax, [esp + 044h]
mov dword ptr [esp + 078h], 03F19999Ah
push eax
jmp short loc_6de825
loc_6de802:
mov ecx, dword ptr [esi + 012Ch]
push ecx
push 0BF800000h
lea edx, [esp + 05Ch]
push edx
push 0
lea eax, [esp + 034h]
push eax
lea ecx, [esp + 044h]
push ecx
loc_6de81f:
mov ecx, dword ptr ds:[pSmokeII_3_expandFx]
loc_6de825:
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
loc_6de82a:
dec edi
jne near ptr loc_6de633
loc_6de831:
pop ebp
loc_6de832:
lea ecx, [esp + 07Ch]
mov dword ptr [esp + 0CCh], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
pop edi
pop ebx
pop esi
mov ecx, dword ptr [esp + 0B8h]
mov dword ptr fs:[0], ecx
add esp, 0C4h
ret
loc_6de85e:
fstp st(0)
loc_6de860:
pop ebx
loc_6de861:
mov ecx, dword ptr [esp + 0BCh]
pop esi
mov dword ptr fs:[0], ecx
add esp, 0C4h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
