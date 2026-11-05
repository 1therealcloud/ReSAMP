.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwFrameDestroyP7RwFrame:near
extern _Z15RpAtomicDestroyP8RpAtomic:near
extern _Z23FindPlayerCentreOfWorldi:near
extern _ZN10C3dMarkers14m_aMarkerArrayE:byte
extern _ZN10C3dMarkers14m_angleDiamondE:byte
extern _ZN11CWaterLevel20GetWaterLevelNoWavesEfffPfS0_S0_:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb:near
extern _ZN7CMatrix12SetTranslateEfff:near
extern _ZN7CMatrix7RotateZEf:near
extern _ZNK7CMatrix8UpdateRWEv:near
extern __ftol2:near
extern fOne:byte
extern sub_722230:near
extern sub_724d40:near
extern unk_858b1c:byte
extern unk_858b8c:byte
extern unk_858c24:byte
extern unk_858c80:byte
extern unk_858c84:byte
extern unk_858ccc:byte
extern unk_858ce8:byte
extern unk_858f50:byte
extern unk_858fc4:byte
extern unk_858fcc:byte
extern unk_858fe8:byte
extern unk_8595ec:byte
extern unk_859ef8:byte
extern unk_8717a8:byte
extern unk_8729e4:byte
extern unk_8729e8:byte
extern unk_c7dda8:byte
extern unk_c7ddac:byte
extern unk_c7f1a8:byte
extern unk_c7f1ac:byte
public _ZN10C3dMarkers11PlaceMarkerEjtR7CVectorfhhhhtfsfffb
public loc_725184
public loc_725190
public loc_72519a
public loc_7251a9
public loc_7251d6
public loc_7251e8
public loc_7251f0
public loc_725206
public loc_725218
public loc_725233
public loc_725240
public loc_725268
public loc_725279
public loc_72527c
public loc_7252ab
public loc_7252bf
public loc_7252c2
public loc_7252f1
public loc_725305
public loc_72530b
public loc_72533a
public loc_72534e
public loc_725354
public loc_725383
public loc_725397
public loc_72539d
public loc_7253cc
public loc_7253e0
public loc_7253e6
public loc_725415
public loc_725429
public loc_72542f
public loc_72545e
public loc_725472
public loc_725478
public loc_725498
public loc_7254c3
public loc_72551d
public loc_725556
public loc_7255de
public loc_7255e8
public loc_72561c
public loc_725622
public loc_725628
public loc_725651
public loc_725657
public loc_72565d
public loc_725674
public loc_7256b3
public loc_7256c6
public loc_7256cd
public loc_725737
public loc_725757
public loc_725761
public loc_7257f1
public loc_7257f8
public loc_72580f
public loc_725844
public loc_725849
public loc_72584b
public loc_725857
public loc_72589c
public loc_7258a2
public loc_7258b8
public loc_7258be
public loc_7258fc
public loc_725914
public loc_725921
public loc_725950
public loc_725984
public loc_725999
public loc_7259b3
public loc_725a50
public loc_725a71
public loc_725a8f
public loc_725ace
public loc_725ae1
public loc_725ae8
public loc_725b49
public loc_725b64
public loc_725b67
public loc_725b8c
.text segment byte public use32 'CODE'
_ZN10C3dMarkers11PlaceMarkerEjtR7CVectorfhhhhtfsfffb:
sub esp, 058h
push ebx
push ebp
push esi
push edi
push 0
call near ptr _Z23FindPlayerCentreOfWorldi
mov ebx, dword ptr [esp + 078h]
mov edx, dword ptr [eax + 4]
fld dword ptr [ebx + 4]
mov ecx, dword ptr [eax]
mov dword ptr [esp + 020h], edx
fsub dword ptr [esp + 020h]
fld dword ptr [ebx]
mov dword ptr [esp + 01Ch], ecx
fsub dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 074h]
mov eax, dword ptr [eax + 8]
add esp, 4
fld st(0)
xor esi, esi
cmp bp, 2
fmul st(0), st(1)
fld st(2)
mov dword ptr [esp + 020h], eax
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fstp dword ptr [esp + 074h]
jne short loc_7251a9
fld dword ptr [esp + 074h]
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 074h]
loc_725184:
mov edx, dword ptr [esp + 06Ch]
xor ecx, ecx
mov eax, offset unk_c7ddac
nop
loc_725190:
cmp byte ptr [eax - 2], 0
jne short loc_72519a
cmp dword ptr [eax], edx
je short loc_7251d6
loc_72519a:
add eax, 0A0h
inc ecx
cmp eax, offset unk_c7f1ac
jl short loc_725190
jmp short loc_7251e8
loc_7251a9:
test bp, bp
je short loc_725184
cmp bp, 1
je short loc_725184
cmp bp, 3
je short loc_725184
cmp bp, 4
je short loc_725184
cmp bp, 5
je short loc_725184
cmp bp, 6
je short loc_725184
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 058h
ret
loc_7251d6:
lea esi, [ecx + ecx*4]
shl esi, 5
add esi, offset _ZN10C3dMarkers14m_aMarkerArrayE
jne near ptr loc_725498
loc_7251e8:
xor ecx, ecx
mov eax, offset unk_c7dda8
nop
loc_7251f0:
cmp word ptr [eax], 0101h
je short loc_725206
add eax, 0A0h
inc ecx
cmp eax, offset unk_c7f1a8
jl short loc_7251f0
jmp short loc_725218
loc_725206:
lea esi, [ecx + ecx*4]
shl esi, 5
add esi, offset _ZN10C3dMarkers14m_aMarkerArrayE
jne near ptr loc_725498
loc_725218:
test bp, bp
je short loc_725233
cmp bp, 3
je short loc_725233
cmp bp, 5
je short loc_725233
cmp bp, 6
jne near ptr loc_725b8c
loc_725233:
mov ecx, offset unk_c7dda8
jmp short loc_725240
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_725240:
fld dword ptr [esp + 074h]
fcomp dword ptr [ecx + 024h]
fnstsw ax
test ah, 5
jp short loc_72527c
mov ax, word ptr [ecx]
test ax, ax
je short loc_725268
db 066h,03Dh,03h,00h ; cmp ax, 3
je short loc_725268
db 066h,03Dh,05h,00h ; cmp ax, 5
je short loc_725268
db 066h,03Dh,06h,00h ; cmp ax, 6
jne short loc_72527c
loc_725268:
test esi, esi
je short loc_725279
fld dword ptr [ecx + 024h]
fcomp dword ptr [esi + 074h]
fnstsw ax
test ah, 041h
jne short loc_72527c
loc_725279:
lea esi, [ecx - 050h]
loc_72527c:
fld dword ptr [esp + 074h]
fcomp dword ptr [ecx + 0C4h]
fnstsw ax
test ah, 5
jp short loc_7252c2
mov ax, word ptr [ecx + 0A0h]
test ax, ax
je short loc_7252ab
db 066h,03Dh,03h,00h ; cmp ax, 3
je short loc_7252ab
db 066h,03Dh,05h,00h ; cmp ax, 5
je short loc_7252ab
db 066h,03Dh,06h,00h ; cmp ax, 6
jne short loc_7252c2
loc_7252ab:
test esi, esi
je short loc_7252bf
fld dword ptr [ecx + 0C4h]
fcomp dword ptr [esi + 074h]
fnstsw ax
test ah, 041h
jne short loc_7252c2
loc_7252bf:
lea esi, [ecx + 050h]
loc_7252c2:
fld dword ptr [esp + 074h]
fcomp dword ptr [ecx + 0164h]
fnstsw ax
test ah, 5
jp short loc_72530b
mov ax, word ptr [ecx + 0140h]
test ax, ax
je short loc_7252f1
db 066h,03Dh,03h,00h ; cmp ax, 3
je short loc_7252f1
db 066h,03Dh,05h,00h ; cmp ax, 5
je short loc_7252f1
db 066h,03Dh,06h,00h ; cmp ax, 6
jne short loc_72530b
loc_7252f1:
test esi, esi
je short loc_725305
fld dword ptr [ecx + 0164h]
fcomp dword ptr [esi + 074h]
fnstsw ax
test ah, 041h
jne short loc_72530b
loc_725305:
lea esi, [ecx + 0F0h]
loc_72530b:
fld dword ptr [esp + 074h]
fcomp dword ptr [ecx + 0204h]
fnstsw ax
test ah, 5
jp short loc_725354
mov ax, word ptr [ecx + 01E0h]
test ax, ax
je short loc_72533a
db 066h,03Dh,03h,00h ; cmp ax, 3
je short loc_72533a
db 066h,03Dh,05h,00h ; cmp ax, 5
je short loc_72533a
db 066h,03Dh,06h,00h ; cmp ax, 6
jne short loc_725354
loc_72533a:
test esi, esi
je short loc_72534e
fld dword ptr [ecx + 0204h]
fcomp dword ptr [esi + 074h]
fnstsw ax
test ah, 041h
jne short loc_725354
loc_72534e:
lea esi, [ecx + 0190h]
loc_725354:
fld dword ptr [esp + 074h]
fcomp dword ptr [ecx + 02A4h]
fnstsw ax
test ah, 5
jp short loc_72539d
mov ax, word ptr [ecx + 0280h]
test ax, ax
je short loc_725383
db 066h,03Dh,03h,00h ; cmp ax, 3
je short loc_725383
db 066h,03Dh,05h,00h ; cmp ax, 5
je short loc_725383
db 066h,03Dh,06h,00h ; cmp ax, 6
jne short loc_72539d
loc_725383:
test esi, esi
je short loc_725397
fld dword ptr [ecx + 02A4h]
fcomp dword ptr [esi + 074h]
fnstsw ax
test ah, 041h
jne short loc_72539d
loc_725397:
lea esi, [ecx + 0230h]
loc_72539d:
fld dword ptr [esp + 074h]
fcomp dword ptr [ecx + 0344h]
fnstsw ax
test ah, 5
jp short loc_7253e6
mov ax, word ptr [ecx + 0320h]
test ax, ax
je short loc_7253cc
db 066h,03Dh,03h,00h ; cmp ax, 3
je short loc_7253cc
db 066h,03Dh,05h,00h ; cmp ax, 5
je short loc_7253cc
db 066h,03Dh,06h,00h ; cmp ax, 6
jne short loc_7253e6
loc_7253cc:
test esi, esi
je short loc_7253e0
fld dword ptr [ecx + 0344h]
fcomp dword ptr [esi + 074h]
fnstsw ax
test ah, 041h
jne short loc_7253e6
loc_7253e0:
lea esi, [ecx + 02D0h]
loc_7253e6:
fld dword ptr [esp + 074h]
fcomp dword ptr [ecx + 03E4h]
fnstsw ax
test ah, 5
jp short loc_72542f
mov ax, word ptr [ecx + 03C0h]
test ax, ax
je short loc_725415
db 066h,03Dh,03h,00h ; cmp ax, 3
je short loc_725415
db 066h,03Dh,05h,00h ; cmp ax, 5
je short loc_725415
db 066h,03Dh,06h,00h ; cmp ax, 6
jne short loc_72542f
loc_725415:
test esi, esi
je short loc_725429
fld dword ptr [ecx + 03E4h]
fcomp dword ptr [esi + 074h]
fnstsw ax
test ah, 041h
jne short loc_72542f
loc_725429:
lea esi, [ecx + 0370h]
loc_72542f:
fld dword ptr [esp + 074h]
fcomp dword ptr [ecx + 0484h]
fnstsw ax
test ah, 5
jp short loc_725478
mov ax, word ptr [ecx + 0460h]
test ax, ax
je short loc_72545e
db 066h,03Dh,03h,00h ; cmp ax, 3
je short loc_72545e
db 066h,03Dh,05h,00h ; cmp ax, 5
je short loc_72545e
db 066h,03Dh,06h,00h ; cmp ax, 6
jne short loc_725478
loc_72545e:
test esi, esi
je short loc_725472
fld dword ptr [ecx + 0484h]
fcomp dword ptr [esi + 074h]
fnstsw ax
test ah, 041h
jne short loc_725478
loc_725472:
lea esi, [ecx + 0410h]
loc_725478:
add ecx, 0500h
cmp ecx, offset unk_c7f1a8
jl near ptr loc_725240
test esi, esi
je near ptr loc_725b8c
mov word ptr [esi + 050h], 0101h
loc_725498:
mov eax, dword ptr [esi + 054h]
cmp eax, edx
mov ecx, dword ptr [esp + 074h]
mov dword ptr [esi + 074h], ecx
jne near ptr loc_725950
cmp word ptr [esi + 050h], bp
jne near ptr loc_725950
test bp, bp
je short loc_7254c3
cmp bp, 5
jne near ptr loc_725622
loc_7254c3:
fld dword ptr [esi + 098h]
mov edx, dword ptr [esi + 048h]
fld dword ptr [esi + 094h]
mov eax, dword ptr [edx + 028h]
fld dword ptr [esi + 090h]
mov dword ptr [esp + 070h], eax
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858fc4]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
jnp short loc_72551d
mov edi, dword ptr [esi + 09Ch]
mov ecx, eax
sub ecx, edi
cmp ecx, 07D0h
jb near ptr loc_7255e8
loc_72551d:
mov dword ptr [esi + 09Ch], eax
fld dword ptr [esi + 090h]
fcomp dword ptr [ebx]
fnstsw ax
test ah, 044h
jp short loc_725556
fld dword ptr [esi + 094h]
fcomp dword ptr [ebx + 4]
fnstsw ax
test ah, 044h
jp short loc_725556
fld dword ptr [esi + 098h]
fcomp dword ptr [ebx + 8]
fnstsw ax
test ah, 044h
jnp near ptr loc_7255e8
loc_725556:
push 0
push 0
push 0
mov edx, ebx
mov eax, dword ptr [edx]
mov dword ptr [esi + 090h], eax
mov ecx, dword ptr [edx + 4]
mov dword ptr [esi + 094h], ecx
mov edx, dword ptr [edx + 8]
push 0
mov dword ptr [esi + 098h], edx
fld dword ptr [ebx + 4]
mov eax, dword ptr [ebx]
push 0
push 0
push 0
mov ecx, ebx
mov edx, dword ptr [ecx]
mov dword ptr [esp + 04Ch], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 040h], edx
push 1
lea edx, [esp + 034h]
push edx
fstp dword ptr [esp + 058h]
fld dword ptr [ebx + 8]
mov dword ptr [esp + 04Ch], eax
fsub dword ptr ds:[unk_858ce8]
lea eax, [esp + 060h]
mov dword ptr [esp + 050h], ecx
push eax
lea ecx, [esp + 04Ch]
push ecx
lea edx, [esp + 05Ch]
fstp dword ptr [esp + 064h]
push edx
call near ptr _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb
add esp, 030h
test al, al
je short loc_7255de
mov eax, dword ptr [esp + 044h]
mov dword ptr [esi + 08Ch], eax
jmp short loc_7255e8
loc_7255de:
mov dword ptr [esi + 08Ch], 0477FFF00h
loc_7255e8:
fld dword ptr [esi + 08Ch]
fcomp dword ptr ds:[unk_8729e8]
fnstsw ax
test ah, 5
jp short loc_72561c
fld dword ptr [esp + 078h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 078h]
fld dword ptr [esp + 070h]
fmul dword ptr ds:[unk_858b1c]
fsubr dword ptr [esi + 08Ch]
fstp dword ptr [ebx + 8]
loc_72561c:
cmp bp, 5
je short loc_725628
loc_725622:
cmp bp, 6
jne short loc_72565d
loc_725628:
fld dword ptr [esi + 08Ch]
fcomp dword ptr ds:[unk_8729e8]
fld dword ptr ds:[_ZN10C3dMarkers14m_angleDiamondE]
fmul dword ptr ds:[unk_8595ec]
fnstsw ax
test ah, 5
fsin
jp short loc_725651
fmul dword ptr ds:[unk_858fcc]
jmp short loc_725657
loc_725651:
fmul dword ptr ds:[unk_858c24]
loc_725657:
fadd dword ptr [ebx + 8]
fstp dword ptr [ebx + 8]
loc_72565d:
test bp, bp
je short loc_725674
cmp bp, 3
je short loc_725674
cmp bp, 5
je short loc_725674
cmp bp, 6
jne short loc_7256cd
loc_725674:
fld dword ptr [esp + 074h]
fcomp dword ptr ds:[unk_858fe8]
fnstsw ax
test ah, 5
jp short loc_7256c6
fld dword ptr [esp + 074h]
fcomp dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 041h
jne short loc_7256b3
fld dword ptr ds:[unk_858fe8]
fsub dword ptr [esp + 074h]
fmul dword ptr [esp + 078h]
fmul dword ptr ds:[unk_8717a8]
fsubr dword ptr [esp + 078h]
fstp dword ptr [esi + 068h]
jmp short loc_7256cd
loc_7256b3:
fld dword ptr [esp + 078h]
fmul dword ptr ds:[unk_858c24]
fsubr dword ptr [esp + 078h]
fstp dword ptr [esi + 068h]
jmp short loc_7256cd
loc_7256c6:
mov ecx, dword ptr [esp + 078h]
mov dword ptr [esi + 068h], ecx
loc_7256cd:
cmp bp, 3
je near ptr loc_725761
fld dword ptr [esp + 078h]
fadd dword ptr ds:[unk_858ccc]
fstp dword ptr [esp + 070h]
fld dword ptr [esp + 074h]
fcomp dword ptr [esp + 070h]
fnstsw ax
test ah, 5
jp short loc_725757
fld dword ptr [esp + 078h]
fadd dword ptr ds:[fOne]
fcomp dword ptr [esp + 074h]
fnstsw ax
test ah, 5
jp short loc_725737
fld dword ptr [esp + 070h]
movzx edx, byte ptr [esp + 088h]
fsub dword ptr [esp + 074h]
mov dword ptr [esp + 074h], edx
fmul dword ptr ds:[unk_8729e4]
fsubr dword ptr ds:[fOne]
fimul dword ptr [esp + 074h]
call near ptr __ftol2
mov byte ptr [esi + 05Bh], al
jmp short loc_725761
loc_725737:
movzx eax, byte ptr [esp + 088h]
mov dword ptr [esp + 074h], eax
fild dword ptr [esp + 074h]
fmul dword ptr ds:[unk_858f50]
call near ptr __ftol2
mov byte ptr [esi + 05Bh], al
jmp short loc_725761
loc_725757:
mov cl, byte ptr [esp + 088h]
mov byte ptr [esi + 05Bh], cl
loc_725761:
fld dword ptr [esi + 068h]
mov ax, word ptr [esi + 05Eh]
test ax, ax
fld qword ptr ds:[unk_859ef8]
fsin
fmul st(0), st(1)
fmul dword ptr [esp + 090h]
fsubr st(0), st(1)
fstp dword ptr [esi + 06Ch]
fstp st(0)
je short loc_7257f8
movsx eax, ax
mov dword ptr [esp + 074h], eax
lea edi, [esi + 030h]
mov edx, edi
fild dword ptr [esp + 074h]
mov ecx, dword ptr [edx]
mov dword ptr [esp + 024h], ecx
mov ecx, dword ptr [edx + 4]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov edx, dword ptr [edx + 8]
push ecx
fmul dword ptr ds:[unk_8595ec]
mov dword ptr [esp + 02Ch], ecx
mov ecx, esi
fstp dword ptr [esp]
mov dword ptr [esp + 030h], edx
call near ptr _ZN7CMatrix7RotateZEf
fld dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 028h]
mov dword ptr [edi], ecx
mov dword ptr [esi + 034h], edx
call near ptr __ftol2
cmp word ptr [esi + 084h], ax
jne short loc_7257f1
fld dword ptr [esp + 028h]
call near ptr __ftol2
cmp word ptr [esi + 086h], ax
je short loc_7257f8
loc_7257f1:
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [esi + 038h], eax
loc_7257f8:
test bp, bp
je short loc_72580f
cmp bp, 1
je short loc_72580f
cmp bp, 5
je short loc_72580f
cmp bp, 6
jne short loc_72584b
loc_72580f:
mov ecx, dword ptr [ebx]
mov dword ptr [esi + 030h], ecx
fld dword ptr [ebx + 4]
fst dword ptr [esp + 074h]
fstp dword ptr [esi + 034h]
fld dword ptr [ebx + 8]
fld dword ptr [esi + 030h]
call near ptr __ftol2
cmp word ptr [esi + 084h], ax
jne short loc_725844
fld dword ptr [esp + 074h]
call near ptr __ftol2
cmp word ptr [esi + 086h], ax
je short loc_725849
loc_725844:
fstp dword ptr [esi + 038h]
jmp short loc_72584b
loc_725849:
fstp st(0)
loc_72584b:
cmp bp, 4
je short loc_725857
cmp bp, 2
jne short loc_7258be
loc_725857:
cmp bp, 2
mov edx, dword ptr [ebx]
mov dword ptr [esi + 030h], edx
mov eax, dword ptr [ebx + 4]
mov ecx, eax
mov dword ptr [esp + 074h], eax
mov dword ptr [esi + 034h], ecx
jne short loc_7258b8
mov al, byte ptr [esp + 0A4h]
test al, al
je short loc_7258b8
fld dword ptr [esi + 030h]
call near ptr __ftol2
cmp word ptr [esi + 084h], ax
jne short loc_72589c
fld dword ptr [esp + 074h]
call near ptr __ftol2
cmp word ptr [esi + 086h], ax
je short loc_7258a2
loc_72589c:
mov edx, dword ptr [ebx + 8]
mov dword ptr [esi + 038h], edx
loc_7258a2:
mov ecx, dword ptr [ebx]
mov edx, dword ptr [ebx + 4]
push 041200000h
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [ebx + 8]
jmp short loc_725914
loc_7258b8:
mov edx, dword ptr [ebx + 8]
mov dword ptr [esi + 038h], edx
loc_7258be:
cmp bp, 1
jne short loc_725921
mov ecx, dword ptr [esi + 038h]
mov edx, dword ptr [esi + 034h]
push 0
push 0
lea eax, [esp + 018h]
push eax
mov eax, dword ptr [esi + 030h]
push ecx
push edx
push eax
call near ptr _ZN11CWaterLevel20GetWaterLevelNoWavesEfffPfS0_S0_
add esp, 018h
test al, al
je short loc_7258fc
fld dword ptr [esp + 010h]
fcomp dword ptr [esi + 038h]
fnstsw ax
test ah, 1
jne short loc_7258fc
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esi + 038h], ecx
jmp short loc_725921
loc_7258fc:
mov edx, dword ptr [esp + 078h]
mov ecx, dword ptr [esp + 018h]
push edx
mov edx, dword ptr [esp + 020h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 030h]
loc_725914:
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, esi
call near ptr sub_724d40
loc_725921:
mov eax, dword ptr [esp + 09Ch]
mov edx, dword ptr [esp + 098h]
mov ecx, dword ptr [esp + 0A0h]
mov dword ptr [esi + 07Ch], eax
mov dword ptr [esi + 078h], edx
mov dword ptr [esi + 080h], ecx
mov byte ptr [esi + 052h], 1
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 058h
ret
loc_725950:
test eax, eax
je short loc_725984
xor eax, eax
mov dword ptr [esi + 054h], eax
mov dword ptr [esi + 060h], eax
mov byte ptr [esi + 052h], al
mov byte ptr [esi + 053h], al
mov eax, dword ptr [esi + 048h]
mov word ptr [esi + 050h], 0101h
mov edi, dword ptr [eax + 4]
push eax
call near ptr _Z15RpAtomicDestroyP8RpAtomic
push edi
call near ptr _Z14RwFrameDestroyP7RwFrame
add esp, 8
mov dword ptr [esi + 048h], 0
loc_725984:
cmp bp, 5
mov word ptr [esi + 084h], 07530h
je short loc_725999
cmp bp, 6
jne short loc_7259b3
loc_725999:
fld dword ptr ds:[_ZN10C3dMarkers14m_angleDiamondE]
fmul dword ptr ds:[unk_8595ec]
fsin
fmul dword ptr ds:[unk_858c24]
fadd dword ptr [ebx + 8]
fstp dword ptr [ebx + 8]
loc_7259b3:
mov edx, dword ptr [ebx + 8]
mov eax, dword ptr [ebx + 4]
mov ecx, dword ptr [ebx]
push edx
push eax
push ecx
mov ecx, esi
call near ptr _ZN7CMatrix12SetTranslateEfff
mov edx, dword ptr [esp + 094h]
mov eax, dword ptr [esp + 090h]
mov ecx, dword ptr [esp + 08Ch]
mov ebx, dword ptr [esp + 088h]
mov edi, dword ptr [esp + 078h]
push edx
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
mov ecx, dword ptr [esp + 088h]
push ebx
push edx
mov edx, dword ptr [esp + 080h]
push eax
push ecx
push edi
push ebp
push edx
mov ecx, esi
call near ptr sub_722230
cmp bp, 1
jne short loc_725a71
mov ecx, dword ptr [esi + 038h]
mov edx, dword ptr [esi + 034h]
push 0
push 0
lea eax, [esp + 018h]
push eax
mov eax, dword ptr [esi + 030h]
push ecx
push edx
push eax
call near ptr _ZN11CWaterLevel20GetWaterLevelNoWavesEfffPfS0_S0_
add esp, 018h
test al, al
je short loc_725a50
fld dword ptr [esp + 010h]
fcomp dword ptr [esi + 038h]
fnstsw ax
test ah, 1
jne short loc_725a50
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esi + 038h], ecx
jmp short loc_725a71
loc_725a50:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 01Ch]
push edi
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 030h]
mov dword ptr [edx + 4], ecx
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr sub_724d40
loc_725a71:
mov ecx, esi
call near ptr _ZNK7CMatrix8UpdateRWEv
test bp, bp
je short loc_725a8f
cmp bp, 3
je short loc_725a8f
cmp bp, 5
je short loc_725a8f
cmp bp, 6
jne short loc_725ae8
loc_725a8f:
fld dword ptr [esp + 074h]
fcomp dword ptr ds:[unk_858fe8]
fnstsw ax
test ah, 5
jp short loc_725ae1
fld dword ptr [esp + 074h]
fcomp dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 041h
jne short loc_725ace
fld dword ptr ds:[unk_858fe8]
fsub dword ptr [esp + 074h]
fmul dword ptr [esp + 078h]
fmul dword ptr ds:[unk_8717a8]
fsubr dword ptr [esp + 078h]
fstp dword ptr [esi + 068h]
jmp short loc_725ae8
loc_725ace:
fld dword ptr [esp + 078h]
fmul dword ptr ds:[unk_858c24]
fsubr dword ptr [esp + 078h]
fstp dword ptr [esi + 068h]
jmp short loc_725ae8
loc_725ae1:
mov ecx, dword ptr [esp + 078h]
mov dword ptr [esi + 068h], ecx
loc_725ae8:
cmp bp, 3
je short loc_725b67
fld dword ptr [esp + 078h]
fadd dword ptr ds:[unk_858ccc]
fstp dword ptr [esp + 070h]
fld dword ptr [esp + 074h]
fcomp dword ptr [esp + 070h]
fnstsw ax
test ah, 5
jp short loc_725b64
fld dword ptr [esp + 078h]
fadd dword ptr ds:[fOne]
fcomp dword ptr [esp + 074h]
fnstsw ax
test ah, 5
jp short loc_725b49
fld dword ptr [esp + 070h]
movzx edx, bl
fsub dword ptr [esp + 074h]
mov dword ptr [esp + 074h], edx
fmul dword ptr ds:[unk_8729e4]
fsubr dword ptr ds:[fOne]
fimul dword ptr [esp + 074h]
call near ptr __ftol2
mov byte ptr [esi + 05Bh], al
jmp short loc_725b67
loc_725b49:
movzx eax, bl
mov dword ptr [esp + 074h], eax
fild dword ptr [esp + 074h]
fmul dword ptr ds:[unk_858f50]
call near ptr __ftol2
mov byte ptr [esi + 05Bh], al
jmp short loc_725b67
loc_725b64:
mov byte ptr [esi + 05Bh], bl
loc_725b67:
mov ecx, dword ptr [esp + 098h]
mov edx, dword ptr [esp + 09Ch]
mov eax, dword ptr [esp + 0A0h]
mov dword ptr [esi + 078h], ecx
mov dword ptr [esi + 07Ch], edx
mov dword ptr [esi + 080h], eax
mov byte ptr [esi + 052h], 1
loc_725b8c:
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
add esp, 058h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
