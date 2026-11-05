.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Create@CBuffer@D3DXCore@@SGJKPAPAV12@@Z:near
extern ModuleName:byte
extern _D3DXGetTargetDescByVersion@12:near
extern _ZdlPv:near
extern _Znwj:near
extern __imp__GetModuleHandleA@4:byte
extern __imp__GetProcAddress@8:byte
extern __imp__LoadLibraryA@4:byte
extern aDirect3dshader:byte
extern aInternalErr_21:byte
extern aInternalErr_22:byte
extern aMaximumNumbe_0:byte
extern aMaximumNumberO:byte
extern aOverlappingOut:byte
extern aSTargetDoesNot:byte
extern sub_7899a1:near
extern sub_79092d:near
extern sub_7ad6b6:near
extern sub_7affb1:near
extern sub_7b0021:near
extern sub_7b00be:near
extern sub_7b00fc:near
extern sub_7b25ab:near
extern sub_7b25d6:near
extern sub_7b2c7b:near
public sub_7b32c6
public loc_7b3316
public loc_7b3330
public loc_7b3334
public loc_7b3347
public loc_7b334d
public loc_7b3381
public loc_7b33a2
public loc_7b33d6
public loc_7b340b
public loc_7b341f
public loc_7b3437
public loc_7b3442
public loc_7b3460
public loc_7b3465
public loc_7b346e
public loc_7b3477
public loc_7b3482
public loc_7b34ca
public loc_7b34e7
public loc_7b351e
public loc_7b3545
public loc_7b3553
public loc_7b356a
public loc_7b357d
public loc_7b3590
public loc_7b35a8
public loc_7b35b0
public loc_7b3670
public loc_7b368c
public loc_7b36a0
public loc_7b36af
public loc_7b36b5
public loc_7b36bb
public loc_7b36c3
public loc_7b36da
public loc_7b36ef
public loc_7b36f5
public loc_7b3700
public loc_7b371f
public loc_7b3740
public loc_7b3746
public loc_7b3752
public loc_7b375a
public loc_7b3760
public loc_7b3793
public loc_7b37b5
public loc_7b37e7
public loc_7b37ee
public loc_7b37f3
public loc_7b37fa
public loc_7b37fc
public loc_7b382f
public loc_7b3843
public loc_7b384b
public loc_7b385e
public loc_7b3868
public loc_7b38b0
public loc_7b38da
public loc_7b38e5
public loc_7b38f3
public loc_7b3906
public loc_7b390c
public loc_7b3919
public loc_7b393d
public loc_7b3959
public loc_7b396f
public loc_7b398c
public loc_7b3994
public loc_7b39ac
public loc_7b39c9
public loc_7b39cf
public loc_7b39e3
public loc_7b3a02
public loc_7b3a0a
public loc_7b3a11
public loc_7b3a1b
public loc_7b3a22
public loc_7b3a38
public loc_7b3a4c
public loc_7b3a57
public loc_7b3a60
public loc_7b3aaa
public loc_7b3ae9
public loc_7b3b3e
public loc_7b3b40
public loc_7b3bb7
public loc_7b3bc0
public loc_7b3bd3
.text segment byte public use32 'CODE'
sub_7b32c6:
push ebp
mov ebp, esp
sub esp, 03Ch
push ebx
push esi
xor esi, esi
push edi
push dword ptr [ebp + 0Ch]
mov ebx, ecx
push dword ptr [ebp + 8]
mov dword ptr [ebx + 09Ch], esi
mov dword ptr [ebp - 4], esi
mov dword ptr [ebp - 8], esi
mov dword ptr [ebp - 02Ch], esi
mov dword ptr [ebp - 018h], esi
mov dword ptr [ebp - 024h], esi
mov dword ptr [ebp - 0Ch], esi
mov dword ptr [ebp - 010h], esi
mov dword ptr [ebp - 020h], esi
mov dword ptr [ebp - 030h], esi
mov dword ptr [ebp - 014h], esi
mov dword ptr [ebp - 01Ch], esi
call near ptr sub_79092d
mov edi, eax
cmp edi, esi
jl near ptr loc_7b3b40
xor edi, edi
cmp dword ptr [ebx + 8], esi
jbe short loc_7b334d
loc_7b3316:
mov eax, dword ptr [ebx + 014h]
mov ecx, dword ptr [eax + edi*4]
mov eax, dword ptr [ecx]
mov edx, dword ptr [ebx + 010h]
mov eax, dword ptr [edx + eax*4]
mov eax, dword ptr [eax + 4]
test al, 8
je short loc_7b3330
test ah, 1
je short loc_7b3334
loc_7b3330:
test al, 010h
je short loc_7b3347
loc_7b3334:
mov eax, dword ptr [ebx]
push esi
push ecx
mov ecx, ebx
call dword ptr [eax + 8]
test eax, eax
jl near ptr loc_7b3a11
xor esi, esi
loc_7b3347:
inc edi
cmp edi, dword ptr [ebx + 8]
jb short loc_7b3316
loc_7b334d:
mov eax, dword ptr [ebx + 0108h]
cmp eax, esi
mov dword ptr [ebx + 0A0h], esi
mov dword ptr [ebx + 0A4h], esi
mov dword ptr [ebx + 0A8h], esi
mov dword ptr [ebx + 0B0h], esi
mov dword ptr [ebx + 0B4h], esi
je short loc_7b3381
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov dword ptr [ebx + 0108h], esi
loc_7b3381:
test byte ptr [ebx + 034h], 4
jne short loc_7b33d6
mov edi, offset ModuleName
push edi
call dword ptr ds:[__imp__GetModuleHandleA@4]
cmp eax, esi
jne short loc_7b33a2
push edi
call dword ptr ds:[__imp__LoadLibraryA@4]
cmp eax, esi
je short loc_7b33d6
loc_7b33a2:
push offset aDirect3dshader
push eax
call dword ptr ds:[__imp__GetProcAddress@8]
cmp eax, esi
je short loc_7b33d6
call eax
cmp eax, esi
mov dword ptr [ebx + 0108h], eax
je short loc_7b33d6
mov ecx, dword ptr [eax]
push 1
push ebx
push offset sub_7b0021
push eax
call dword ptr [ecx + 0Ch]
mov edi, eax
cmp edi, esi
jl near ptr loc_7b3b40
loc_7b33d6:
test byte ptr [ebx + 034h], 1
je short loc_7b340b
mov eax, dword ptr [ebx + 0Ch]
lea eax, [eax + eax*2]
shl eax, 4
push eax
call near ptr _Znwj
cmp eax, esi
pop ecx
mov dword ptr [ebx + 0B8h], eax
je near ptr loc_7b385e
mov eax, dword ptr [ebx + 0Ch]
shl eax, 1
mov dword ptr [ebx + 0BCh], esi
mov dword ptr [ebx + 0C0h], eax
loc_7b340b:
or dword ptr [ebx + 0CCh], 0FFFFFFFFh
xor eax, eax
cmp dword ptr [ebx + 8], esi
mov dword ptr [ebx + 0E0h], esi
jbe short loc_7b3437
loc_7b341f:
mov ecx, dword ptr [ebx + 014h]
mov ecx, dword ptr [ecx + eax*4]
mov dword ptr [ecx + 01Ch], esi
mov ecx, dword ptr [ebx + 014h]
mov ecx, dword ptr [ecx + eax*4]
inc eax
mov dword ptr [ecx + 020h], esi
cmp eax, dword ptr [ebx + 8]
jb short loc_7b341f
loc_7b3437:
cmp dword ptr [ebx + 8], esi
mov dword ptr [ebp - 028h], esi
mov dword ptr [ebp + 0Ch], esi
jbe short loc_7b3482
loc_7b3442:
mov ecx, dword ptr [ebp + 0Ch]
mov eax, dword ptr [ebx + 014h]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [eax]
mov edx, dword ptr [ebx + 010h]
mov edi, dword ptr [edx + ecx*4]
mov ecx, dword ptr [edi + 4]
test cl, 8
je short loc_7b3460
test ch, 1
je short loc_7b3465
loc_7b3460:
test cl, 010h
je short loc_7b346e
loc_7b3465:
mov edx, dword ptr [ebx]
push esi
push eax
mov ecx, ebx
call dword ptr [edx + 8]
loc_7b346e:
test byte ptr [edi + 4], 040h
je short loc_7b3477
inc dword ptr [ebp - 028h]
loc_7b3477:
inc dword ptr [ebp + 0Ch]
mov eax, dword ptr [ebp + 0Ch]
cmp eax, dword ptr [ebx + 8]
jb short loc_7b3442
loc_7b3482:
mov eax, dword ptr [ebp - 028h]
cmp eax, dword ptr [ebx + 088h]
jbe short loc_7b34e7
lea eax, [ebp - 03Ch]
push eax
push esi
push dword ptr [ebx + 030h]
call near ptr _D3DXGetTargetDescByVersion@12
test eax, eax
jl near ptr loc_7b3a11
mov eax, dword ptr [ebx + 088h]
test eax, eax
je short loc_7b34ca
push eax
push dword ptr [ebp - 03Ch]
push offset aMaximumNumberO
push 0119Eh
push 0
push ebx
call near ptr sub_7899a1
add esp, 018h
jmp near ptr loc_7b3a11
loc_7b34ca:
push dword ptr [ebp - 03Ch]
push offset aSTargetDoesNot
push 011C1h
push 0
push ebx
call near ptr sub_7899a1
add esp, 014h
jmp near ptr loc_7b3a11
loc_7b34e7:
mov ecx, dword ptr [ebx + 030h]
mov eax, 0FFFF0000h
and ecx, eax
cmp ecx, 0FFFE0000h
jne short loc_7b351e
push 076h
push 0100h
push 8
push dword ptr [ebx + 06Ch]
mov ecx, ebx
push dword ptr [ebx + 058h]
call near ptr sub_7ad6b6
mov edi, eax
cmp edi, esi
jl near ptr loc_7b3b40
mov eax, 0FFFF0000h
loc_7b351e:
mov ecx, dword ptr [ebx + 030h]
and ecx, eax
cmp ecx, eax
jne short loc_7b3545
push 073h
push esi
push 040h
push dword ptr [ebx + 088h]
mov ecx, ebx
push -1
call near ptr sub_7ad6b6
mov edi, eax
cmp edi, esi
jl near ptr loc_7b3b40
loc_7b3545:
cmp dword ptr [ebx + 8], esi
jbe short loc_7b35b0
mov eax, dword ptr [ebx + 8]
mov edi, dword ptr [ebx + 014h]
mov dword ptr [ebp + 0Ch], eax
loc_7b3553:
mov eax, dword ptr [edi]
mov ecx, dword ptr [eax]
cmp dword ptr [ebx + 060h], ecx
jne short loc_7b356a
mov edx, dword ptr [eax + 8]
inc edx
cmp edx, dword ptr [ebp - 02Ch]
jbe short loc_7b356a
mov dword ptr [ebp - 02Ch], edx
jmp short loc_7b35a8
loc_7b356a:
cmp dword ptr [ebx + 058h], ecx
jne short loc_7b357d
mov edx, dword ptr [eax + 8]
inc edx
cmp edx, dword ptr [ebp - 4]
jbe short loc_7b357d
mov dword ptr [ebp - 4], edx
jmp short loc_7b35a8
loc_7b357d:
cmp dword ptr [ebx + 05Ch], ecx
jne short loc_7b3590
mov edx, dword ptr [eax + 8]
inc edx
cmp edx, dword ptr [ebp - 8]
jbe short loc_7b3590
mov dword ptr [ebp - 8], edx
jmp short loc_7b35a8
loc_7b3590:
mov edx, dword ptr [ebx + 010h]
mov ecx, dword ptr [edx + ecx*4]
test byte ptr [ecx + 4], 040h
je short loc_7b35a8
mov eax, dword ptr [eax + 8]
inc eax
cmp eax, dword ptr [ebp - 018h]
jbe short loc_7b35a8
mov dword ptr [ebp - 018h], eax
loc_7b35a8:
add edi, 4
dec dword ptr [ebp + 0Ch]
jne short loc_7b3553
loc_7b35b0:
mov eax, dword ptr [ebp - 4]
shl eax, 2
push eax
mov dword ptr [ebp - 028h], eax
call near ptr _Znwj
cmp eax, esi
pop ecx
mov dword ptr [ebp - 0Ch], eax
je near ptr loc_7b385e
mov edi, dword ptr [ebp - 8]
shl edi, 2
push edi
mov dword ptr [ebp + 0Ch], edi
call near ptr _Znwj
cmp eax, esi
pop ecx
mov dword ptr [ebp - 010h], eax
je near ptr loc_7b385e
mov eax, dword ptr [ebp - 018h]
shl eax, 2
push eax
mov dword ptr [ebp - 02Ch], eax
call near ptr _Znwj
cmp eax, esi
pop ecx
mov dword ptr [ebp - 020h], eax
je near ptr loc_7b385e
push dword ptr [ebp - 028h]
call near ptr _Znwj
cmp eax, esi
pop ecx
mov dword ptr [ebp - 030h], eax
je near ptr loc_7b385e
push edi
call near ptr _Znwj
cmp eax, esi
pop ecx
mov dword ptr [ebp - 014h], eax
je near ptr loc_7b385e
mov ecx, dword ptr [ebp - 028h]
mov edi, dword ptr [ebp - 0Ch]
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov ecx, dword ptr [ebp + 0Ch]
mov edi, dword ptr [ebp - 010h]
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov ecx, dword ptr [ebp - 02Ch]
mov edi, dword ptr [ebp - 020h]
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
xor edx, edx
cmp dword ptr [ebx + 8], esi
jbe short loc_7b36bb
loc_7b3670:
mov eax, dword ptr [ebx + 014h]
mov eax, dword ptr [eax + edx*4]
mov ecx, dword ptr [eax]
cmp dword ptr [ebx + 05Ch], ecx
jne short loc_7b368c
cmp dword ptr [eax + 050h], -1
je near ptr loc_7b37e7
mov edi, dword ptr [ebp - 010h]
jmp short loc_7b36af
loc_7b368c:
cmp dword ptr [ebx + 058h], ecx
jne short loc_7b36a0
cmp dword ptr [eax + 050h], -1
je near ptr loc_7b37ee
mov edi, dword ptr [ebp - 0Ch]
jmp short loc_7b36af
loc_7b36a0:
mov edi, dword ptr [ebx + 010h]
mov ecx, dword ptr [edi + ecx*4]
test byte ptr [ecx + 4], 040h
je short loc_7b36b5
mov edi, dword ptr [ebp - 020h]
loc_7b36af:
mov ecx, dword ptr [eax + 8]
mov dword ptr [edi + ecx*4], eax
loc_7b36b5:
inc edx
cmp edx, dword ptr [ebx + 8]
jb short loc_7b3670
loc_7b36bb:
cmp dword ptr [ebx + 8], esi
mov dword ptr [ebp + 0Ch], esi
jbe short loc_7b3700
loc_7b36c3:
mov eax, dword ptr [ebx + 014h]
mov ecx, dword ptr [ebp + 0Ch]
mov edx, dword ptr [eax + ecx*4]
mov eax, dword ptr [ebx + 058h]
cmp eax, dword ptr [edx]
jne short loc_7b36f5
xor eax, eax
cmp dword ptr [ebp - 4], esi
jbe short loc_7b36f5
loc_7b36da:
mov ecx, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ecx + eax*4]
cmp ecx, esi
je short loc_7b36ef
mov edi, dword ptr [edx + 050h]
cmp edi, dword ptr [ecx + 050h]
jne short loc_7b36ef
mov dword ptr [edx + 8], eax
loc_7b36ef:
inc eax
cmp eax, dword ptr [ebp - 4]
jb short loc_7b36da
loc_7b36f5:
inc dword ptr [ebp + 0Ch]
mov eax, dword ptr [ebp + 0Ch]
cmp eax, dword ptr [ebx + 8]
jb short loc_7b36c3
loc_7b3700:
mov ecx, dword ptr [ebp - 028h]
mov edx, dword ptr [ebp - 0Ch]
mov esi, ecx
shr ecx, 2
xor eax, eax
mov edi, edx
rep stosd
mov ecx, esi
and ecx, 3
xor esi, esi
rep stosb
cmp dword ptr [ebx + 8], esi
jbe short loc_7b3746
loc_7b371f:
mov eax, dword ptr [ebx + 014h]
mov eax, dword ptr [eax + esi*4]
mov ecx, dword ptr [eax]
mov edi, dword ptr [ebx + 010h]
mov edi, dword ptr [edi + ecx*4]
mov ecx, dword ptr [edi + 4]
test cl, 8
je short loc_7b3740
test ch, 1
jne short loc_7b3740
mov ecx, dword ptr [eax + 8]
mov dword ptr [edx + ecx*4], eax
loc_7b3740:
inc esi
cmp esi, dword ptr [ebx + 8]
jb short loc_7b371f
loc_7b3746:
xor ecx, ecx
xor eax, eax
cmp dword ptr [ebp - 4], ecx
mov dword ptr [ebp - 02Ch], ecx
jbe short loc_7b3760
loc_7b3752:
cmp dword ptr [edx + eax*4], ecx
je short loc_7b375a
inc dword ptr [ebp - 02Ch]
loc_7b375a:
inc eax
cmp eax, dword ptr [ebp - 4]
jb short loc_7b3752
loc_7b3760:
mov ecx, ebx
call near ptr sub_7b00fc
mov edi, eax
xor esi, esi
cmp edi, esi
jl near ptr loc_7b3b40
mov eax, dword ptr [ebx]
mov ecx, ebx
call dword ptr [eax + 030h]
mov edi, eax
cmp edi, esi
jl near ptr loc_7b3b40
test byte ptr [ebx + 034h], 8
je short loc_7b3793
test byte ptr [ebx + 092h], 010h
je short loc_7b37b5
loc_7b3793:
mov ecx, ebx
call near ptr sub_7b00be
mov edi, eax
cmp edi, esi
jl near ptr loc_7b3b40
mov eax, dword ptr [ebx]
mov ecx, ebx
call dword ptr [eax + 02Ch]
mov edi, eax
cmp edi, esi
jl near ptr loc_7b3b40
loc_7b37b5:
push 063h
push 040h
push 0100h
push dword ptr [ebx + 078h]
mov ecx, ebx
push dword ptr [ebx + 054h]
call near ptr sub_7ad6b6
mov edi, eax
cmp edi, esi
jl near ptr loc_7b3b40
cmp dword ptr [ebx + 0Ch], esi
mov dword ptr [ebx + 09Ch], esi
jbe short loc_7b37fa
mov eax, dword ptr [ebx + 018h]
mov eax, dword ptr [eax]
jmp short loc_7b37fc
loc_7b37e7:
push offset aInternalErr_21
jmp short loc_7b37f3
loc_7b37ee:
push offset aInternalErr_22
loc_7b37f3:
push esi
push esi
jmp near ptr loc_7b3bd3
loc_7b37fa:
xor eax, eax
loc_7b37fc:
mov dword ptr [ebx + 098h], eax
mov eax, dword ptr [ebx]
mov ecx, ebx
mov dword ptr [ebx + 094h], esi
call dword ptr [eax + 038h]
mov edi, eax
cmp edi, esi
jl near ptr loc_7b3b40
and dword ptr [ebp + 0Ch], 0
cmp dword ptr [ebx + 8], 0
jbe short loc_7b384b
mov eax, dword ptr [ebx + 8]
mov edx, dword ptr [ebx + 010h]
mov ecx, dword ptr [ebx + 014h]
mov dword ptr [ebp - 028h], eax
loc_7b382f:
mov eax, dword ptr [ecx]
mov edi, dword ptr [eax]
mov edi, dword ptr [edx + edi*4]
test byte ptr [edi + 4], 080h
je short loc_7b3843
cmp dword ptr [eax + 4], -1
jne short loc_7b3843
inc esi
loc_7b3843:
add ecx, 4
dec dword ptr [ebp - 028h]
jne short loc_7b382f
loc_7b384b:
mov edi, esi
shl edi, 4
push edi
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 01Ch], eax
jne short loc_7b3868
loc_7b385e:
mov edi, 08007000Eh
jmp near ptr loc_7b3b40
loc_7b3868:
shl esi, 2
push esi
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 024h], eax
je near ptr loc_7b3a11
mov ecx, edi
mov edi, dword ptr [ebp - 01Ch]
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov ecx, esi
mov esi, dword ptr [ebp - 024h]
mov edx, ecx
shr ecx, 2
xor eax, eax
mov edi, esi
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
xor edi, edi
cmp dword ptr [ebx + 8], edi
jbe short loc_7b390c
loc_7b38b0:
mov eax, dword ptr [ebx + 014h]
mov eax, dword ptr [eax + edi*4]
mov ecx, dword ptr [eax]
mov edx, dword ptr [ebx + 010h]
mov ecx, dword ptr [edx + ecx*4]
test byte ptr [ecx + 4], 080h
je short loc_7b3906
cmp dword ptr [eax + 4], -1
jne short loc_7b3906
cmp dword ptr [eax + 024h], -1
jne short loc_7b3906
xor ecx, ecx
cmp dword ptr [ebp + 0Ch], ecx
jbe short loc_7b38e5
mov edx, dword ptr [eax + 8]
loc_7b38da:
cmp dword ptr [esi + ecx*4], edx
je short loc_7b38e5
inc ecx
cmp ecx, dword ptr [ebp + 0Ch]
jb short loc_7b38da
loc_7b38e5:
cmp ecx, dword ptr [ebp + 0Ch]
jne short loc_7b38f3
mov edx, dword ptr [eax + 8]
inc dword ptr [ebp + 0Ch]
mov dword ptr [esi + ecx*4], edx
loc_7b38f3:
fld qword ptr [eax + 010h]
mov eax, dword ptr [eax + 0Ch]
lea eax, [eax + ecx*4]
fld st(0)
mov ecx, dword ptr [ebp - 01Ch]
fstp dword ptr [ecx + eax*4]
fstp st(0)
loc_7b3906:
inc edi
cmp edi, dword ptr [ebx + 8]
jb short loc_7b38b0
loc_7b390c:
xor esi, esi
cmp dword ptr [ebp + 0Ch], esi
jbe short loc_7b393d
mov eax, dword ptr [ebp - 01Ch]
mov dword ptr [ebp - 028h], eax
loc_7b3919:
push dword ptr [ebp - 028h]
mov ecx, dword ptr [ebp - 024h]
push dword ptr [ecx + esi*4]
mov eax, dword ptr [ebx]
mov ecx, ebx
call dword ptr [eax + 03Ch]
mov edi, eax
test edi, edi
jl near ptr loc_7b3b40
add dword ptr [ebp - 028h], 010h
inc esi
cmp esi, dword ptr [ebp + 0Ch]
jb short loc_7b3919
loc_7b393d:
mov eax, dword ptr [ebp - 02Ch]
cmp eax, dword ptr [ebx + 080h]
jbe short loc_7b3959
push offset aMaximumNumbe_0
push 0119Ah
push 0
jmp near ptr loc_7b3bd3
loc_7b3959:
mov eax, dword ptr [ebp - 4]
and dword ptr [ebp + 0Ch], 0
test eax, eax
jbe short loc_7b3994
mov edi, dword ptr [ebp - 0Ch]
mov esi, dword ptr [ebp - 030h]
sub esi, edi
mov dword ptr [ebp - 02Ch], eax
loc_7b396f:
mov eax, dword ptr [edi]
test eax, eax
je short loc_7b398c
mov edx, dword ptr [ebx]
lea ecx, [esi + edi*1]
push ecx
push eax
mov ecx, ebx
call dword ptr [edx + 040h]
test eax, eax
jge short loc_7b398c
mov dword ptr [ebp + 0Ch], 1
loc_7b398c:
add edi, 4
dec dword ptr [ebp - 02Ch]
jne short loc_7b396f
loc_7b3994:
mov eax, dword ptr [ebx]
mov ecx, ebx
call dword ptr [eax + 048h]
mov edi, eax
xor esi, esi
cmp edi, esi
jl near ptr loc_7b3b40
cmp dword ptr [ebp - 018h], esi
jbe short loc_7b39cf
loc_7b39ac:
mov eax, dword ptr [ebp - 020h]
mov eax, dword ptr [eax + esi*4]
test eax, eax
je short loc_7b39c9
mov edx, dword ptr [ebx]
push eax
mov ecx, ebx
call dword ptr [edx + 044h]
test eax, eax
jge short loc_7b39c9
mov dword ptr [ebp + 0Ch], 1
loc_7b39c9:
inc esi
cmp esi, dword ptr [ebp - 018h]
jb short loc_7b39ac
loc_7b39cf:
cmp dword ptr [ebp - 8], 0
jbe short loc_7b3a0a
mov edi, dword ptr [ebp - 010h]
mov esi, dword ptr [ebp - 014h]
mov eax, dword ptr [ebp - 8]
sub esi, edi
mov dword ptr [ebp - 02Ch], eax
loc_7b39e3:
mov eax, dword ptr [edi]
test eax, eax
je short loc_7b3a02
mov edx, dword ptr [ebx]
push 0
lea ecx, [esi + edi*1]
push ecx
push eax
mov ecx, ebx
call dword ptr [edx + 05Ch]
test eax, eax
jge short loc_7b3a02
mov dword ptr [ebp + 0Ch], 1
loc_7b3a02:
add edi, 4
dec dword ptr [ebp - 02Ch]
jne short loc_7b39e3
loc_7b3a0a:
xor ecx, ecx
cmp dword ptr [ebp + 0Ch], ecx
je short loc_7b3a1b
loc_7b3a11:
mov edi, 080004005h
jmp near ptr loc_7b3b40
loc_7b3a1b:
xor esi, esi
cmp dword ptr [ebp - 8], ecx
jbe short loc_7b3a60
loc_7b3a22:
mov edx, dword ptr [ebp - 010h]
cmp dword ptr [ecx + edx*1], 0
je short loc_7b3a57
and dword ptr [ebp + 0Ch], 0
test ecx, ecx
jbe short loc_7b3a57
mov eax, dword ptr [ebp - 014h]
sub edx, eax
loc_7b3a38:
cmp dword ptr [edx + eax*1], 0
je short loc_7b3a4c
mov edi, dword ptr [ebp - 014h]
mov edi, dword ptr [ecx + edi*1]
cmp edi, dword ptr [eax]
je near ptr loc_7b3bc0
loc_7b3a4c:
inc dword ptr [ebp + 0Ch]
add eax, 4
cmp dword ptr [ebp + 0Ch], esi
jb short loc_7b3a38
loc_7b3a57:
inc esi
add ecx, 4
cmp esi, dword ptr [ebp - 8]
jb short loc_7b3a22
loc_7b3a60:
mov ecx, ebx
call near ptr sub_7b00be
mov edi, eax
test edi, edi
jl near ptr loc_7b3b40
mov eax, dword ptr [ebx]
mov ecx, ebx
call dword ptr [eax + 028h]
mov edi, eax
test edi, edi
jl near ptr loc_7b3b40
mov ecx, ebx
call near ptr sub_7b25d6
mov edi, eax
test edi, edi
jl near ptr loc_7b3b40
test byte ptr [ebx + 034h], 1
je short loc_7b3aaa
mov ecx, ebx
call near ptr sub_7b2c7b
mov edi, eax
test edi, edi
jl near ptr loc_7b3b40
loc_7b3aaa:
push 0FFFFh
mov ecx, ebx
call near ptr sub_7b25ab
mov edi, eax
test edi, edi
jl near ptr loc_7b3b40
mov ecx, ebx
call near ptr sub_7affb1
mov edi, eax
test edi, edi
jl short loc_7b3b40
mov eax, dword ptr [ebx + 0108h]
test eax, eax
je short loc_7b3ae9
cmp dword ptr [ebx + 038h], 0
jne short loc_7b3ae9
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 014h]
mov edi, eax
test edi, edi
jl short loc_7b3b40
loc_7b3ae9:
cmp dword ptr [ebp + 8], 0
je short loc_7b3b3e
lea eax, [ebp + 0Ch]
push eax
mov eax, dword ptr [ebx + 0A4h]
shl eax, 2
push eax
call near ptr ?Create@CBuffer@D3DXCore@@SGJKPAPAV12@@Z
mov edi, eax
test edi, edi
jl short loc_7b3b40
mov eax, dword ptr [ebx + 0A4h]
mov esi, dword ptr [ebx + 0A0h]
shl eax, 2
mov dword ptr [ebp - 02Ch], eax
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 0Ch]
mov edi, eax
mov eax, dword ptr [ebp - 02Ch]
mov ecx, eax
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp + 8]
mov dword ptr [ecx], eax
loc_7b3b3e:
xor edi, edi
loc_7b3b40:
push dword ptr [ebp - 0Ch]
call near ptr _ZdlPv
push dword ptr [ebp - 010h]
call near ptr _ZdlPv
push dword ptr [ebp - 030h]
call near ptr _ZdlPv
push dword ptr [ebp - 014h]
call near ptr _ZdlPv
push 0
call near ptr _ZdlPv
push dword ptr [ebp - 01Ch]
call near ptr _ZdlPv
push dword ptr [ebp - 024h]
call near ptr _ZdlPv
push dword ptr [ebp - 020h]
call near ptr _ZdlPv
lea esi, [ebx + 0A0h]
push dword ptr [esi]
call near ptr _ZdlPv
and dword ptr [esi], 0
lea esi, [ebx + 0B8h]
push dword ptr [esi]
call near ptr _ZdlPv
and dword ptr [esi], 0
add ebx, 0108h
mov eax, dword ptr [ebx]
add esp, 028h
test eax, eax
je short loc_7b3bb7
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
and dword ptr [ebx], 0
loc_7b3bb7:
mov eax, edi
pop edi
pop esi
pop ebx
leave
ret 8
loc_7b3bc0:
mov eax, dword ptr [ebp - 010h]
mov eax, dword ptr [eax + esi*4]
push offset aOverlappingOut
push 01198h
push dword ptr [eax + 04Ch]
loc_7b3bd3:
push ebx
call near ptr sub_7899a1
add esp, 010h
jmp near ptr loc_7b3a11
.text ends
end
