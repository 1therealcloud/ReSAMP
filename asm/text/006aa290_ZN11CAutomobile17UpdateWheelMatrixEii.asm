.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Add:near
extern CVector__Scale:near
extern _CSurfaceData__isSand:near
extern _Pi:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern _ZN14SurfaceInfos_c7IsWaterEj:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN7CMatrix6AttachEP11RwMatrixTagb:near
extern _ZN7CMatrix6RotateEfff:near
extern _ZN7CMatrix7RotateYEf:near
extern _ZN7CMatrix8SetScaleEfff:near
extern _ZN7CMatrixD2Ev:near
extern _ZNK14CDamageManager14GetWheelStatusEi:near
extern _ZNK7CMatrix8UpdateRWEv:near
extern __CIasin:near
extern _eh_handler_6aa290:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern g_surfaceInfos:byte
extern pSandFx:byte
extern pSmokehugeFx:byte
extern pWatersplashFx:byte
extern sub_6a06f0:near
extern unk_858b8c:byte
extern unk_858c24:byte
extern unk_858c98:byte
extern unk_858ca0:byte
extern unk_858cb0:byte
extern unk_858f14:byte
extern unk_858f50:byte
extern unk_8595f0:byte
extern unk_859998:byte
extern unk_870fd0:byte
extern unk_871044:byte
extern unk_871048:byte
extern unk_87104c:byte
extern unk_8d31d0:byte
extern unk_8d31d4:byte
extern unk_969152:byte
public _ZN11CAutomobile17UpdateWheelMatrixEii
public loc_6aa307
public loc_6aa330
public loc_6aa357
public loc_6aa37e
public loc_6aa392
public loc_6aa3b9
public loc_6aa3c7
public loc_6aa3cb
public loc_6aa412
public loc_6aa417
public loc_6aa425
public loc_6aa435
public loc_6aa44e
public loc_6aa463
public loc_6aa474
public loc_6aa47e
public loc_6aa486
public loc_6aa4ec
public loc_6aa501
public loc_6aa50e
public loc_6aa515
public loc_6aa52a
public loc_6aa569
public loc_6aa594
public loc_6aa5a8
public loc_6aa5dc
public loc_6aa5e9
public loc_6aa5f6
public loc_6aa602
public loc_6aa622
public loc_6aa62f
public loc_6aa63c
public loc_6aa649
public loc_6aa651
public loc_6aa65e
public loc_6aa689
public loc_6aa6c2
public loc_6aa6cd
public loc_6aa714
public loc_6aa724
public loc_6aa739
public loc_6aa781
public loc_6aa879
public loc_6aa889
public loc_6aa904
public loc_6aa926
public loc_6aa936
public loc_6aa96c
public loc_6aa980
public loc_6aa9ca
public loc_6aa9f7
public loc_6aaa0f
public loc_6aaa54
public loc_6aaa7c
public loc_6aaa8f
public loc_6aaa9a
public loc_6aaac7
public loc_6aaad0
public def_6AA300
public loc_6aab18
public jpt_6AA300
.text segment byte public use32 'CODE'
_ZN11CAutomobile17UpdateWheelMatrixEii:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6aa290
push eax
mov dword ptr fs:[0], esp
sub esp, 0D0h
push ebp
mov ebp, dword ptr [esp + 0E4h]
push esi
mov esi, ecx
mov ecx, dword ptr [esi + ebp*4 + 0648h]
push edi
xor edi, edi
cmp ecx, edi
db 0Fh,084h,050h,08h,00h,00h ; je 0x6aab18
push ebx
mov byte ptr [esp + 014h], 0
xor bl, bl
mov dword ptr [esp + 088h], edi
mov dword ptr [esp + 08Ch], edi
movsx eax, word ptr [esi + 022h]
mov edx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
lea eax, [ebp - 2]
cmp eax, 5
mov dword ptr [esp + 0E8h], edi
mov dword ptr [esp + 020h], edx
db 0Fh,087h,03h,08h,00h,00h ; ja 0x6aab03
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6aab34]
dd offset jpt_6AA300
loc_6aa307:
test byte ptr [esi + 038Ch], 020h
mov dword ptr [esp + 018h], 0BF800000h
mov byte ptr [esp + 014h], 1
jne near ptr loc_6aa474
mov eax, dword ptr [esi + 0494h]
mov dword ptr [esp + 010h], eax
jmp near ptr loc_6aa3cb
loc_6aa330:
test byte ptr [esi + 038Ch], 020h
mov edi, 2
mov dword ptr [esp + 018h], 03F800000h
mov byte ptr [esp + 014h], 1
jne near ptr loc_6aa47e
mov edx, dword ptr [esi + 0494h]
jmp short loc_6aa3c7
loc_6aa357:
mov eax, dword ptr [esi + 038Ch]
test al, 020h
mov edi, 1
mov dword ptr [esp + 018h], 0BF800000h
mov bl, 1
je short loc_6aa37e
fld dword ptr [esi + 0494h]
fchs
fstp dword ptr [esp + 010h]
jmp short loc_6aa3cb
loc_6aa37e:
test al, 040h
je near ptr loc_6aa474
mov eax, dword ptr [esi + 0498h]
mov dword ptr [esp + 010h], eax
jmp short loc_6aa3cb
loc_6aa392:
mov eax, dword ptr [esi + 038Ch]
test al, 020h
mov edi, 3
mov dword ptr [esp + 018h], 03F800000h
mov bl, 1
je short loc_6aa3b9
fld dword ptr [esi + 0494h]
fchs
fstp dword ptr [esp + 010h]
jmp short loc_6aa3cb
loc_6aa3b9:
test al, 040h
je near ptr loc_6aa47e
mov edx, dword ptr [esi + 0498h]
loc_6aa3c7:
mov dword ptr [esp + 010h], edx
loc_6aa3cb:
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_6aa463
test byte ptr [esp + 0F4h], 2
jne short loc_6aa463
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 010h]
fnstsw ax
fcomp dword ptr ds:[fZero]
test ah, 5
fnstsw ax
jp short loc_6aa435
test bl, bl
je short loc_6aa412
test ah, 041h
jne short loc_6aa425
jmp short loc_6aa417
loc_6aa412:
test ah, 5
jp short loc_6aa425
loc_6aa417:
fld dword ptr ds:[unk_871048]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
loc_6aa425:
fld dword ptr [esp + 010h]
fadd dword ptr ds:[_Pi]
fstp dword ptr [esp + 010h]
jmp short loc_6aa486
loc_6aa435:
test bl, bl
je short loc_6aa44e
test ah, 5
jp short loc_6aa486
fld dword ptr ds:[unk_871048]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
jmp short loc_6aa486
loc_6aa44e:
test ah, 041h
jne short loc_6aa486
fld dword ptr ds:[unk_871048]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
jmp short loc_6aa486
loc_6aa463:
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6aa47e
loc_6aa474:
mov dword ptr [esp + 010h], 040490FDBh
jmp short loc_6aa486
loc_6aa47e:
mov dword ptr [esp + 010h], 0
loc_6aa486:
add ecx, 010h
push 0
push ecx
lea ecx, [esp + 050h]
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
fld dword ptr [esi + edi*4 + 0838h]
mov eax, dword ptr [esp + 078h]
mov ecx, dword ptr [esp + 07Ch]
mov edx, dword ptr [esp + 080h]
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [esi + 0458h]
mov dword ptr [esp + 028h], ecx
mov ecx, dword ptr [esp + 020h]
cmp word ptr [ecx + 048h], -1
mov dword ptr [esp + 02Ch], edx
fstp dword ptr [esp + 02Ch]
fld dword ptr ds:[fOne]
mov dword ptr [esp + 01Ch], eax
mov eax, ecx
jne short loc_6aa501
test bl, bl
fstp st(0)
je short loc_6aa4ec
fld dword ptr [eax + 044h]
fdiv dword ptr [eax + 040h]
fmul dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
loc_6aa4ec:
fld dword ptr [esi + 0458h]
fmul dword ptr ds:[unk_858cb0]
fdivr dword ptr [eax + 040h]
mov eax, dword ptr [esp + 020h]
jmp short loc_6aa515
loc_6aa501:
test bl, bl
je short loc_6aa50e
mov edx, dword ptr [eax + 044h]
mov dword ptr [esp + 01Ch], edx
jmp short loc_6aa515
loc_6aa50e:
mov ecx, dword ptr [eax + 040h]
mov dword ptr [esp + 01Ch], ecx
loc_6aa515:
mov cx, word ptr [esi + 022h]
cmp cx, 0214h
jne short loc_6aa594
cmp ebp, 6
je short loc_6aa52a
cmp ebp, 3
jne short loc_6aa594
loc_6aa52a:
fld dword ptr ds:[unk_8d31d4]
fdiv dword ptr [eax + 040h]
fstp dword ptr [esp + 01Ch]
fld dword ptr ds:[unk_8d31d4]
fsub dword ptr [eax + 044h]
fmul dword ptr ds:[unk_8d31d0]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_6aa569
fsub dword ptr ds:[_Pi]
loc_6aa569:
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6aa5a8
fld dword ptr [esp + 010h]
fadd dword ptr ds:[_Pi]
fstp dword ptr [esp + 010h]
jmp short loc_6aa5a8
loc_6aa594:
cmp cx, 0201h
jne short loc_6aa5a8
cmp ebp, 5
jne short loc_6aa5a8
mov dword ptr [esp + 010h], 0
loc_6aa5a8:
mov eax, dword ptr [esi + 0594h]
cmp eax, 1
je near ptr loc_6aa649
cmp eax, 2
je near ptr loc_6aa649
test bl, bl
je short loc_6aa602
mov eax, dword ptr [esi + 038Ch]
test ah, 0F0h
je short loc_6aa602
test ah, 010h
je short loc_6aa5dc
fmul dword ptr ds:[unk_858f50]
jmp short loc_6aa651
loc_6aa5dc:
test ah, 020h
je short loc_6aa5e9
fmul dword ptr ds:[unk_858c98]
jmp short loc_6aa651
loc_6aa5e9:
test ah, 040h
je short loc_6aa5f6
fmul dword ptr ds:[unk_858f14]
jmp short loc_6aa651
loc_6aa5f6:
test ah, ah
jns short loc_6aa651
fmul dword ptr ds:[unk_8595f0]
jmp short loc_6aa651
loc_6aa602:
mov al, byte ptr [esp + 014h]
test al, al
je short loc_6aa651
mov eax, dword ptr [esi + 038Ch]
test ah, 0Fh
je short loc_6aa651
test ah, 1
je short loc_6aa622
fmul dword ptr ds:[unk_858f50]
jmp short loc_6aa651
loc_6aa622:
test ah, 2
je short loc_6aa62f
fmul dword ptr ds:[unk_858c98]
jmp short loc_6aa651
loc_6aa62f:
test ah, 4
je short loc_6aa63c
fmul dword ptr ds:[unk_858f14]
jmp short loc_6aa651
loc_6aa63c:
test ah, 8
je short loc_6aa651
fmul dword ptr ds:[unk_8595f0]
jmp short loc_6aa651
loc_6aa649:
fstp st(0)
fld dword ptr ds:[fOne]
loc_6aa651:
cmp cx, 023Bh
jne short loc_6aa65e
fmul dword ptr ds:[unk_87104c]
loc_6aa65e:
mov eax, dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
push eax
push eax
push ecx
lea ecx, [esp + 054h]
fstp dword ptr [esp]
call near ptr _ZN7CMatrix8SetScaleEfff
cmp dword ptr [esi + 0594h], 3
jne short loc_6aa689
mov edx, dword ptr [esp + 010h]
push edx
push 0
push 0
jmp short loc_6aa6cd
loc_6aa689:
push edi
lea ecx, [esi + 05A0h]
call near ptr _ZNK14CDamageManager14GetWheelStatusEi
fld dword ptr [esp + 018h]
cmp eax, 1
fmul dword ptr [esi + edi*4 + 0828h]
jne short loc_6aa6c2
fst dword ptr [esp + 01Ch]
push ecx
fsin
mov eax, dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858c24]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp]
push 0
push eax
jmp short loc_6aa6cd
loc_6aa6c2:
mov ecx, dword ptr [esp + 010h]
push ecx
push 0
push ecx
fstp dword ptr [esp]
loc_6aa6cd:
lea ecx, [esp + 054h]
call near ptr _ZN7CMatrix6RotateEfff
mov al, byte ptr [esi + 0868h]
test al, al
js near ptr loc_6aaa8f
test dword ptr [esi + 038Ch], 020000h
jne near ptr loc_6aaa8f
mov edx, dword ptr [esi + 0384h]
mov ebp, dword ptr [edx + 0CCh]
test ebp, 020000h
je short loc_6aa714
mov al, byte ptr [esp + 014h]
test al, al
jne near ptr loc_6aaa8f
loc_6aa714:
test ebp, 0200000h
je short loc_6aa724
test bl, bl
jne near ptr loc_6aaa8f
loc_6aa724:
mov al, byte ptr ds:[unk_969152]
test al, al
jne short loc_6aa739
cmp word ptr [esi + 022h], 021Bh
jne near ptr loc_6aa904
loc_6aa739:
fld dword ptr [esi + edi*4 + 07E4h]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp near ptr loc_6aa904
test byte ptr [esi + 042Bh], 040h
jne near ptr loc_6aa904
mov bl, byte ptr [esp + 0F4h]
test bl, 4
jne short loc_6aa781
fld dword ptr [esp + 018h]
push ecx
fmul dword ptr ds:[unk_859998]
lea ecx, [esp + 04Ch]
fstp dword ptr [esp]
call near ptr _ZN7CMatrix7RotateYEf
loc_6aa781:
test bl, 8
jne near ptr loc_6aaad0
push 03D4CCCCDh
push 0
push 03F000000h
push 03E4CCCCDh
push 03F800000h
push 03F800000h
push 03F800000h
lea ecx, [esp + 0ACh]
call near ptr _ZN11FxPrtMult_cC2Efffffff
imul edi, edi, 02Ch
add edi, esi
lea eax, [edi + 0724h]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 044h], eax
mov eax, dword ptr [esi + 014h]
mov dword ptr [esp + 03Ch], ecx
mov ecx, dword ptr [esp + 018h]
push eax
mov dword ptr [esp + 044h], edx
push ecx
lea edx, [esp + 0C0h]
push edx
call near ptr CVector__Scale
add esp, 0Ch
push eax
add esi, 044h
push esi
lea eax, [esp + 0B4h]
push 03F000000h
push eax
call near ptr CVector__Scale
add esp, 0Ch
push eax
lea ecx, [esp + 038h]
push ecx
call near ptr CVector__Add
movzx edx, byte ptr [edi + 0747h]
add esp, 0Ch
push edx
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c7IsWaterEj
test al, al
je short loc_6aa889
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
push 0
push 03F19999Ah
push 03F99999Ah
push 0BF800000h
lea ecx, [esp + 0A0h]
push ecx
dec eax
push 0
lea edx, [esp + 048h]
test al, 1
push edx
lea eax, [esp + 058h]
push eax
je short loc_6aa879
fld dword ptr [esp + 058h]
mov ecx, dword ptr ds:[pWatersplashFx]
fadd dword ptr ds:[unk_858ca0]
fstp dword ptr [esp + 058h]
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
jmp near ptr loc_6aaad0
loc_6aa879:
mov ecx, dword ptr ds:[pSmokehugeFx]
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
jmp near ptr loc_6aaad0
loc_6aa889:
movzx ecx, byte ptr [edi + 0747h]
push ecx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isSand
test al, al
je near ptr loc_6aaad0
push 03D4CCCCDh
push 0
push 03F000000h
push 03EB33333h
push 03F11EB85h
push 03F2B851Fh
push 03F4F5C29h
lea ecx, [esp + 0E0h]
call near ptr _ZN11FxPrtMult_cC2Efffffff
push 0
push 03F19999Ah
push 03F99999Ah
push 0BF800000h
lea edx, [esp + 0D4h]
push edx
push 0
lea eax, [esp + 048h]
push eax
lea ecx, [esp + 058h]
push ecx
mov ecx, dword ptr ds:[pSandFx]
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
jmp near ptr loc_6aaad0
loc_6aa904:
test byte ptr [esp + 0F4h], 1
jne near ptr loc_6aaad0
mov al, byte ptr [esp + 014h]
test al, al
je short loc_6aa926
test ebp, 010000h
jne near ptr loc_6aaad0
loc_6aa926:
test bl, bl
je short loc_6aa936
test ebp, 0100000h
jne near ptr loc_6aaad0
loc_6aa936:
fld dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 014h]
fadd dword ptr [esi + 0898h]
mov ecx, dword ptr [esp + 020h]
push edx
fstp dword ptr [esp + 020h]
call near ptr sub_6a06f0
fmul dword ptr ds:[unk_858b8c]
mov al, byte ptr [esp + 014h]
test al, al
fsubr dword ptr [esp + 01Ch]
je short loc_6aa96c
test ebp, 080000h
jne short loc_6aa980
loc_6aa96c:
test bl, bl
je near ptr loc_6aaa0f
test ebp, 0800000h
je near ptr loc_6aaa0f
loc_6aa980:
fmul dword ptr ds:[unk_871044]
fmul dword ptr [esp + 018h]
fld dword ptr ds:[fMinusOne]
fcomp st(1)
fnstsw ax
test ah, 041h
je short loc_6aa9ca
fld st(0)
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_6aa9ca
fstp st(0)
mov dword ptr [esp + 014h], 03F800000h
fld dword ptr [esp + 014h]
call near ptr __CIasin
fchs
push ecx
fstp dword ptr [esp]
jmp near ptr loc_6aaac7
loc_6aa9ca:
fld dword ptr ds:[fMinusOne]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6aa9f7
fstp st(0)
mov dword ptr [esp + 014h], 0BF800000h
fld dword ptr [esp + 014h]
call near ptr __CIasin
fchs
push ecx
fstp dword ptr [esp]
jmp near ptr loc_6aaac7
loc_6aa9f7:
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 014h]
call near ptr __CIasin
fchs
push ecx
fstp dword ptr [esp]
jmp near ptr loc_6aaac7
loc_6aaa0f:
fmul dword ptr ds:[unk_871044]
fmul dword ptr [esp + 018h]
fld dword ptr ds:[fMinusOne]
fcomp st(1)
fnstsw ax
test ah, 041h
je short loc_6aaa54
fld st(0)
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_6aaa54
fstp st(0)
mov dword ptr [esp + 014h], 03F800000h
fld dword ptr [esp + 014h]
call near ptr __CIasin
push ecx
fstp dword ptr [esp]
jmp short loc_6aaac7
loc_6aaa54:
fld dword ptr ds:[fMinusOne]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6aaa7c
fstp st(0)
mov dword ptr [esp + 014h], 0BF800000h
fld dword ptr [esp + 014h]
call near ptr __CIasin
push ecx
fstp dword ptr [esp]
jmp short loc_6aaac7
loc_6aaa7c:
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 014h]
call near ptr __CIasin
push ecx
fstp dword ptr [esp]
jmp short loc_6aaac7
loc_6aaa8f:
cmp edi, 1
lea eax, [edi - 2]
jg short loc_6aaa9a
lea eax, [edi + 2]
loc_6aaa9a:
fld dword ptr [esp + 028h]
fabs
db 0DCh,0C0h ; fadd st(0), st(0)
fld dword ptr [esi + edi*4 + 0838h]
fsub dword ptr [esi + eax*4 + 0838h]
fmul dword ptr [esp + 018h]
fmul dword ptr ds:[fMinusOne]
fxch st(1)
fpatan
fstp dword ptr [esp + 014h]
mov eax, dword ptr [esp + 014h]
push eax
loc_6aaac7:
lea ecx, [esp + 04Ch]
call near ptr _ZN7CMatrix7RotateYEf
loc_6aaad0:
fld dword ptr [esp + 078h]
lea ecx, [esp + 048h]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 078h]
fld dword ptr [esp + 07Ch]
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 07Ch]
fld dword ptr [esp + 080h]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 080h]
call near ptr _ZNK7CMatrix8UpdateRWEv
def_6AA300:
lea ecx, [esp + 048h]
mov dword ptr [esp + 0E8h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
pop ebx
loc_6aab18:
mov ecx, dword ptr [esp + 0DCh]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
add esp, 0DCh
ret 8
mov edi, edi
jpt_6AA300:
dd offset loc_6aa330
dd offset loc_6aa392
dd offset loc_6aa392
dd offset loc_6aa307
dd offset loc_6aa357
dd offset loc_6aa357
nop
nop
nop
nop
.text ends
end
