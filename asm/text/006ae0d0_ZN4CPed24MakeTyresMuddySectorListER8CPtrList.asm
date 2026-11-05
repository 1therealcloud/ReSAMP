.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN13CLocalisation5BloodEv:near
extern _ZN21CAEVehicleAudioEntity13AddAudioEventEif:near
extern _ZN4CPad10StartShakeEshj:near
extern _ZN4CPad6GetPadEi:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZmlRK7CMatrixRK7CVector:near
extern fOne:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern sub_4abba0:near
extern sub_65da70:near
extern unk_858628:byte
extern unk_85862c:byte
extern unk_858b40:byte
extern unk_858b58:byte
extern unk_858c98:byte
extern unk_858ca0:byte
extern unk_858cdc:byte
extern unk_859978:byte
public _ZN4CPed24MakeTyresMuddySectorListER8CPtrList
public loc_6ae0f9
public loc_6ae100
public loc_6ae12a
public loc_6ae137
public loc_6ae152
public loc_6ae15c
public loc_6ae164
public loc_6ae16b
public loc_6ae175
public loc_6ae179
public loc_6ae194
public loc_6ae19e
public loc_6ae1ba
public loc_6ae1bd
public loc_6ae1c7
public loc_6ae1d1
public loc_6ae1da
public loc_6ae1dd
public loc_6ae1e7
public loc_6ae1ed
public loc_6ae210
public loc_6ae21b
public loc_6ae250
public loc_6ae287
public loc_6ae2ca
public loc_6ae2fe
public loc_6ae32e
public loc_6ae35c
public loc_6ae368
public loc_6ae3a2
public loc_6ae3c0
public loc_6ae3cb
public loc_6ae3d2
public loc_6ae3d9
public loc_6ae3f3
public loc_6ae3f6
public loc_6ae3ff
public loc_6ae406
public loc_6ae40f
public loc_6ae416
public loc_6ae41f
public loc_6ae426
public loc_6ae477
public loc_6ae4b5
public loc_6ae4ed
public loc_6ae4fd
public loc_6ae506
public loc_6ae50b
public loc_6ae50e
public loc_6ae56f
public loc_6ae573
public loc_6ae582
public loc_6ae5a0
public loc_6ae60a
public loc_6ae641
public loc_6ae64d
public loc_6ae687
public loc_6ae6a5
public loc_6ae6b0
public loc_6ae6b7
public loc_6ae6be
public loc_6ae6d8
public loc_6ae6db
public loc_6ae6e4
public loc_6ae6eb
public loc_6ae6f4
public loc_6ae6fb
public loc_6ae704
public loc_6ae70b
public loc_6ae760
public loc_6ae797
public loc_6ae7a0
public loc_6ae7a5
public loc_6ae7a8
public loc_6ae804
public loc_6ae80c
public loc_6ae816
public loc_6ae81a
public loc_6ae828
public loc_6ae834
.text segment byte public use32 'CODE'
_ZN4CPed24MakeTyresMuddySectorListER8CPtrList:
sub esp, 084h
mov eax, dword ptr [esp + 088h]
mov eax, dword ptr [eax]
push ebx
xor ebx, ebx
cmp eax, ebx
push ebp
mov ebp, ecx
mov dword ptr [esp + 8], ebp
mov dword ptr [esp + 0Ch], ebx
db 0Fh,084h,033h,07h,00h,00h ; je 0x6ae828
push esi
push edi
jmp short loc_6ae100
loc_6ae0f9:
mov eax, dword ptr [esp + 030h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6ae100:
mov esi, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [esi + 02Ch], ax
mov dword ptr [esp + 030h], ecx
db 0Fh,084h,01h,07h,00h,00h ; je 0x6ae81a
mov word ptr [esi + 02Ch], ax
mov ecx, dword ptr [ebp + 014h]
test ecx, ecx
lea edi, [ecx + 030h]
jne short loc_6ae12a
lea edi, [ebp + 4]
loc_6ae12a:
mov edx, dword ptr [esi + 014h]
test edx, edx
lea eax, [edx + 030h]
jne short loc_6ae137
lea eax, [esi + 4]
loc_6ae137:
fld dword ptr [edi]
lea edi, [ecx + 030h]
fsub dword ptr [eax]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6ae164
test ecx, ecx
jne short loc_6ae152
lea edi, [ebp + 4]
loc_6ae152:
test edx, edx
lea eax, [edx + 030h]
jne short loc_6ae15c
lea eax, [esi + 4]
loc_6ae15c:
fld dword ptr [edi]
fsub dword ptr [eax]
fchs
jmp short loc_6ae179
loc_6ae164:
test ecx, ecx
jne short loc_6ae16b
lea edi, [ebp + 4]
loc_6ae16b:
test edx, edx
lea eax, [edx + 030h]
jne short loc_6ae175
lea eax, [esi + 4]
loc_6ae175:
fld dword ptr [edi]
fsub dword ptr [eax]
loc_6ae179:
fcomp dword ptr ds:[unk_85862c]
fnstsw ax
test ah, 5
db 0Fh,08Ah,090h,06h,00h,00h ; jp 0x6ae81a
test ecx, ecx
lea edi, [ecx + 030h]
jne short loc_6ae194
lea edi, [ebp + 4]
loc_6ae194:
test edx, edx
lea eax, [edx + 030h]
jne short loc_6ae19e
lea eax, [esi + 4]
loc_6ae19e:
fld dword ptr [edi + 4]
fsub dword ptr [eax + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6ae1d1
test ecx, ecx
je short loc_6ae1ba
add ecx, 030h
jmp short loc_6ae1bd
loc_6ae1ba:
lea ecx, [ebp + 4]
loc_6ae1bd:
test edx, edx
lea eax, [edx + 030h]
jne short loc_6ae1c7
lea eax, [esi + 4]
loc_6ae1c7:
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fchs
jmp short loc_6ae1ed
loc_6ae1d1:
test ecx, ecx
je short loc_6ae1da
add ecx, 030h
jmp short loc_6ae1dd
loc_6ae1da:
lea ecx, [ebp + 4]
loc_6ae1dd:
test edx, edx
lea eax, [edx + 030h]
jne short loc_6ae1e7
lea eax, [esi + 4]
loc_6ae1e7:
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
loc_6ae1ed:
fcomp dword ptr ds:[unk_85862c]
fnstsw ax
test ah, 5
db 0Fh,08Ah,01Ch,06h,00h,00h ; jp 0x6ae81a
mov eax, dword ptr [esi + 0590h]
test eax, eax
jne short loc_6ae210
mov ebx, esi
mov dword ptr [esp + 014h], eax
jmp short loc_6ae21b
loc_6ae210:
cmp eax, 9
jne short loc_6ae21b
xor ebx, ebx
mov dword ptr [esp + 014h], esi
loc_6ae21b:
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
db 0Fh,085h,0DAh,05h,00h,00h ; jne 0x6ae81a
test ebx, ebx
db 0Fh,084h,03Ah,03h,00h,00h ; je 0x6ae582
mov edi, dword ptr [esp + 010h]
xor ebp, ebp
mov edi, edi
loc_6ae250:
mov al, byte ptr [ebx + ebp*1 + 0820h]
test al, al
db 0Fh,085h,014h,03h,00h,00h ; jne 0x6ae573
fld dword ptr [ebx + ebp*4 + 07D4h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
db 0Fh,08Ah,0FCh,02h,00h,00h ; jp 0x6ae573
cmp ebp, 3
db 0Fh,087h,0E8h,00h,00h,00h ; ja 0x6ae368
db 0FFh,024h,0ADh,034h,0E8h,06Ah,00h ; jmp dword ptr [ebp*4 + 0x6ae834]
loc_6ae287:
movsx edx, word ptr [ebx + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
mov dword ptr [esp + 054h], 0
fld dword ptr [eax + 0Ch]
fchs
fstp dword ptr [esp + 04Ch]
mov ecx, dword ptr [esp + 04Ch]
fld dword ptr [eax + 010h]
mov eax, dword ptr [esp + 054h]
fstp dword ptr [esp + 050h]
mov edx, dword ptr [esp + 050h]
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 028h], edx
mov dword ptr [esp + 02Ch], eax
jmp near ptr loc_6ae368
loc_6ae2ca:
movsx ecx, word ptr [ebx + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edx + 014h]
mov dword ptr [esp + 03Ch], 0
mov edx, dword ptr [esp + 03Ch]
fld dword ptr [eax + 0Ch]
fchs
fstp dword ptr [esp + 034h]
fld dword ptr [eax + 4]
mov eax, dword ptr [esp + 034h]
fstp dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 038h]
jmp short loc_6ae35c
loc_6ae2fe:
movsx eax, word ptr [ebx + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ecx + 014h]
mov edx, dword ptr [eax + 0Ch]
mov dword ptr [esp + 070h], edx
fld dword ptr [eax + 010h]
mov dword ptr [esp + 078h], 0
fstp dword ptr [esp + 074h]
mov ecx, dword ptr [esp + 074h]
mov eax, edx
mov edx, dword ptr [esp + 078h]
jmp short loc_6ae35c
loc_6ae32e:
movsx eax, word ptr [ebx + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ecx + 014h]
mov edx, dword ptr [eax + 0Ch]
mov dword ptr [esp + 064h], edx
fld dword ptr [eax + 4]
mov dword ptr [esp + 06Ch], 0
fstp dword ptr [esp + 068h]
mov ecx, dword ptr [esp + 068h]
mov eax, edx
mov edx, dword ptr [esp + 06Ch]
loc_6ae35c:
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 028h], ecx
mov dword ptr [esp + 02Ch], edx
loc_6ae368:
mov eax, dword ptr [ebx + 014h]
lea ecx, [esp + 024h]
push ecx
push eax
lea edx, [esp + 084h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 024h], ecx
mov ecx, dword ptr [edi + 014h]
add esp, 0Ch
test ecx, ecx
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 01Ch], edx
lea eax, [ecx + 030h]
jne short loc_6ae3a2
lea eax, [edi + 4]
loc_6ae3a2:
fld dword ptr [esp + 020h]
fsub dword ptr [eax + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
lea eax, [ecx + 030h]
jp short loc_6ae3cb
test ecx, ecx
jne short loc_6ae3c0
lea eax, [edi + 4]
loc_6ae3c0:
fld dword ptr [esp + 020h]
fsub dword ptr [eax + 8]
fchs
jmp short loc_6ae3d9
loc_6ae3cb:
test ecx, ecx
jne short loc_6ae3d2
lea eax, [edi + 4]
loc_6ae3d2:
fld dword ptr [esp + 020h]
fsub dword ptr [eax + 8]
loc_6ae3d9:
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jp near ptr loc_6ae573
test ecx, ecx
je short loc_6ae3f3
lea edi, [ecx + 030h]
jmp short loc_6ae3f6
loc_6ae3f3:
add edi, 4
loc_6ae3f6:
test ecx, ecx
je short loc_6ae3ff
lea esi, [ecx + 030h]
jmp short loc_6ae406
loc_6ae3ff:
mov esi, dword ptr [esp + 010h]
add esi, 4
loc_6ae406:
test ecx, ecx
je short loc_6ae40f
lea edx, [ecx + 030h]
jmp short loc_6ae416
loc_6ae40f:
mov edx, dword ptr [esp + 010h]
add edx, 4
loc_6ae416:
test ecx, ecx
je short loc_6ae41f
lea eax, [ecx + 030h]
jmp short loc_6ae426
loc_6ae41f:
mov eax, dword ptr [esp + 010h]
add eax, 4
loc_6ae426:
fld dword ptr [esp + 01Ch]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 01Ch]
fsub dword ptr [edx + 4]
fmulp st(1), st(0)
fld dword ptr [esp + 018h]
fsub dword ptr [edi]
fld dword ptr [esp + 018h]
fsub dword ptr [esi]
fmulp st(1), st(0)
faddp st(1), st(0)
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_6ae56f
call near ptr _ZN13CLocalisation5BloodEv
test al, al
je short loc_6ae477
push 0
push 078h
lea ecx, [ebx + 0138h]
mov byte ptr [ebx + ebp*1 + 0820h], 1
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEif
loc_6ae477:
fld dword ptr [ebx + 08Ch]
fcomp dword ptr ds:[unk_858b58]
fnstsw ax
test ah, 041h
jne near ptr loc_6ae56f
mov esi, dword ptr [esp + 010h]
fld dword ptr [esi + 08Ch]
fmul dword ptr ds:[unk_858cdc]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6ae4b5
fstp st(0)
fld dword ptr ds:[fOne]
loc_6ae4b5:
fmul dword ptr ds:[unk_858b40]
push ecx
mov ecx, ebx
fstp dword ptr [esp]
push 0
push 0
call near ptr sub_4abba0
fld dword ptr [esi + 090h]
fmul dword ptr ds:[unk_859978]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6ae4ed
fstp st(0)
fld dword ptr ds:[fOne]
loc_6ae4ed:
mov eax, dword ptr [ebx + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_6ae506
lea edx, [ebx + 4]
lea ecx, [ebx + 4]
loc_6ae4fd:
test eax, eax
je short loc_6ae50b
add eax, 030h
jmp short loc_6ae50e
loc_6ae506:
lea ecx, [eax + 030h]
jmp short loc_6ae4fd
loc_6ae50b:
lea eax, [ebx + 4]
loc_6ae50e:
fld dword ptr [esp + 020h]
sub esp, 010h
fsub dword ptr [edx + 8]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 02Ch]
fsub dword ptr [ecx + 4]
mov ecx, ebx
fstp dword ptr [esp + 8]
fld dword ptr [esp + 028h]
fsub dword ptr [eax]
fstp dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b40]
fstp dword ptr [esp]
push 0
push 0
call near ptr sub_65da70
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp ebx, eax
jne short loc_6ae56f
push 0
push 046h
push 012Ch
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad10StartShakeEshj
loc_6ae56f:
mov edi, dword ptr [esp + 010h]
loc_6ae573:
inc ebp
cmp ebp, 4
db 0Fh,08Ch,0D3h,0FCh,0FFh,0FFh ; jl 0x6ae250
jmp near ptr loc_6ae816
loc_6ae582:
mov eax, dword ptr [esp + 014h]
test eax, eax
je near ptr loc_6ae81a
mov edi, dword ptr [esp + 010h]
xor ebp, ebp
mov esi, eax
jmp short loc_6ae5a0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_6ae5a0:
mov al, byte ptr [esi + ebp*1 + 074Ch]
test al, al
jne near ptr loc_6ae80c
fld dword ptr [esi + ebp*8 + 0710h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_6ae80c
mov eax, ebp
sub eax, 0
je short loc_6ae60a
dec eax
jne short loc_6ae64d
movsx ecx, word ptr [esi + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edx + 014h]
mov dword ptr [esp + 040h], 0
mov ecx, dword ptr [esp + 040h]
fld dword ptr [eax + 4]
mov dword ptr [esp + 048h], 0
fmul dword ptr ds:[unk_858c98]
mov eax, dword ptr [esp + 048h]
fstp dword ptr [esp + 044h]
mov edx, dword ptr [esp + 044h]
jmp short loc_6ae641
loc_6ae60a:
movsx ecx, word ptr [esi + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edx + 014h]
mov dword ptr [esp + 058h], 0
mov ecx, dword ptr [esp + 058h]
fld dword ptr [eax + 010h]
mov dword ptr [esp + 060h], 0
fmul dword ptr ds:[unk_858c98]
mov eax, dword ptr [esp + 060h]
fstp dword ptr [esp + 05Ch]
mov edx, dword ptr [esp + 05Ch]
loc_6ae641:
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 028h], edx
mov dword ptr [esp + 02Ch], eax
loc_6ae64d:
mov eax, dword ptr [esi + 014h]
lea ecx, [esp + 024h]
push ecx
push eax
lea edx, [esp + 090h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 024h], ecx
mov ecx, dword ptr [edi + 014h]
add esp, 0Ch
test ecx, ecx
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 01Ch], edx
lea eax, [ecx + 030h]
jne short loc_6ae687
lea eax, [edi + 4]
loc_6ae687:
fld dword ptr [esp + 020h]
fsub dword ptr [eax + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
lea eax, [ecx + 030h]
jp short loc_6ae6b0
test ecx, ecx
jne short loc_6ae6a5
lea eax, [edi + 4]
loc_6ae6a5:
fld dword ptr [esp + 020h]
fsub dword ptr [eax + 8]
fchs
jmp short loc_6ae6be
loc_6ae6b0:
test ecx, ecx
jne short loc_6ae6b7
lea eax, [edi + 4]
loc_6ae6b7:
fld dword ptr [esp + 020h]
fsub dword ptr [eax + 8]
loc_6ae6be:
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jp near ptr loc_6ae80c
test ecx, ecx
je short loc_6ae6d8
lea edi, [ecx + 030h]
jmp short loc_6ae6db
loc_6ae6d8:
add edi, 4
loc_6ae6db:
test ecx, ecx
je short loc_6ae6e4
lea esi, [ecx + 030h]
jmp short loc_6ae6eb
loc_6ae6e4:
mov esi, dword ptr [esp + 010h]
add esi, 4
loc_6ae6eb:
test ecx, ecx
je short loc_6ae6f4
lea edx, [ecx + 030h]
jmp short loc_6ae6fb
loc_6ae6f4:
mov edx, dword ptr [esp + 010h]
add edx, 4
loc_6ae6fb:
test ecx, ecx
je short loc_6ae704
lea eax, [ecx + 030h]
jmp short loc_6ae70b
loc_6ae704:
mov eax, dword ptr [esp + 010h]
add eax, 4
loc_6ae70b:
fld dword ptr [esp + 01Ch]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 01Ch]
fsub dword ptr [edx + 4]
fmulp st(1), st(0)
fld dword ptr [esp + 018h]
fsub dword ptr [esi]
fld dword ptr [esp + 018h]
fsub dword ptr [edi]
fmulp st(1), st(0)
faddp st(1), st(0)
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_6ae804
call near ptr _ZN13CLocalisation5BloodEv
test al, al
mov esi, dword ptr [esp + 014h]
je short loc_6ae760
push 0
push 078h
lea ecx, [esi + 0138h]
mov byte ptr [esi + ebp*1 + 074Ch], 1
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEif
loc_6ae760:
fld dword ptr [esi + 08Ch]
fcomp dword ptr ds:[unk_858628]
fnstsw ax
test ah, 041h
jne near ptr loc_6ae804
push 041200000h
push 0
push 0
mov ecx, esi
call near ptr sub_4abba0
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_6ae7a0
lea edx, [esi + 4]
lea ecx, [esi + 4]
loc_6ae797:
test eax, eax
je short loc_6ae7a5
add eax, 030h
jmp short loc_6ae7a8
loc_6ae7a0:
lea ecx, [eax + 030h]
jmp short loc_6ae797
loc_6ae7a5:
lea eax, [esi + 4]
loc_6ae7a8:
fld dword ptr [esp + 020h]
sub esp, 0Ch
fsub dword ptr [edx + 8]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 028h]
fsub dword ptr [ecx + 4]
mov ecx, esi
fstp dword ptr [esp + 4]
fld dword ptr [esp + 024h]
fsub dword ptr [eax]
fstp dword ptr [esp]
push 041200000h
push 0
push 0
call near ptr sub_65da70
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
jne short loc_6ae804
push 0
push 046h
push 012Ch
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad10StartShakeEshj
loc_6ae804:
mov edi, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 014h]
loc_6ae80c:
inc ebp
cmp ebp, 2
jl near ptr loc_6ae5a0
loc_6ae816:
mov ebp, dword ptr [esp + 010h]
loc_6ae81a:
mov eax, dword ptr [esp + 030h]
test eax, eax
db 0Fh,085h,0D3h,0F8h,0FFh,0FFh ; jne 0x6ae0f9
pop edi
pop esi
loc_6ae828:
pop ebp
pop ebx
add esp, 084h
ret 4
db 090h
loc_6ae834:
dd offset loc_6ae287
db 0CAh,0E2h,06Ah,00h,0FEh,0E2h,06Ah,00h,02Eh,0E3h,06Ah,00h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
