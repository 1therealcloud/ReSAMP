.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__GetMatrix:near
extern CVector__Add:near
extern CVector__MagnitudeSqr:near
extern CVector__Scale:near
extern CVector__Sub:near
extern _Pi:byte
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN10CPlaceable9SetMatrixERK7CMatrix:near
extern _ZN5CBike19CalculateLeanMatrixEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CMatrix12UpdateMatrixEP11RwMatrixTag:near
extern _ZN7CMatrix16ResetOrientationEv:near
extern _ZN7CMatrix16SetTranslateOnlyEfff:near
extern _ZN7CMatrixC2ERKS_:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _ZN9CPhysical10ApplyForceE7CVectorS0_b:near
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _ZN9CPhysical8GetSpeedE7CVector:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _ZmlRK7CMatrixS1_:near
extern _eh_handler_546ff0:near
extern _minusPi:byte
extern _twoPi:byte
extern dotProduct:near
extern fOne:byte
extern fZero:byte
extern randomf:near
extern sub_411a80:near
extern sub_541e90:near
extern sub_5442f0:near
extern sub_5446a0:near
extern unk_858b1c:byte
extern unk_858b38:byte
extern unk_858b90:byte
extern unk_858c58:byte
extern unk_858ca0:byte
extern unk_858cb0:byte
extern unk_863b90:byte
extern unk_863b94:byte
extern unk_863b98:byte
extern unk_863c18:byte
extern unk_863c1c:byte
extern unk_8cd7dc:byte
extern unk_8cd7e0:byte
public sub_546ff0
public loc_547063
public loc_5470b4
public loc_5470e7
public loc_547141
public loc_547182
public loc_5471cf
public loc_5473ce
public loc_5473f3
public loc_5473fb
public loc_547409
public loc_54742f
public loc_547483
public loc_547497
public loc_54749e
public loc_5474b7
public loc_5474e4
public loc_547501
public loc_547537
public loc_547561
public loc_547587
public loc_5475e6
public loc_54771d
public loc_547740
public loc_547757
public loc_54778b
public loc_5477f4
public loc_54780f
public loc_547815
public loc_54792c
public loc_54794d
public loc_547959
public loc_54795c
public loc_5479d3
public loc_5479ee
public loc_5479f1
public loc_547a06
public loc_547a09
public loc_547a20
public loc_547a33
public loc_547a4a
public loc_547a67
public loc_547a7e
public loc_547a95
public loc_547aa2
public loc_547aae
public loc_547ab1
public loc_547b1f
public loc_547b5b
.text segment byte public use32 'CODE'
sub_546ff0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_546ff0
push eax
mov dword ptr fs:[0], esp
sub esp, 019Ch
push ebp
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esi + 0FCh]
xor ebp, ebp
cmp edi, ebp
je near ptr loc_547b5b
mov dword ptr [esp + 088h], ebp
mov dword ptr [esp + 08Ch], ebp
mov dword ptr [esp + 01B0h], ebp
mov dword ptr [esp + 0158h], ebp
mov dword ptr [esp + 015Ch], ebp
cmp dword ptr [edi + 014h], ebp
mov byte ptr [esp + 01B0h], 1
jne short loc_547063
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [edi + 014h]
push eax
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_547063:
mov edi, dword ptr [edi + 014h]
push edi
lea ecx, [esp + 0D4h]
call near ptr _ZN7CMatrixC2ERKS_
mov ecx, dword ptr [esi + 0FCh]
mov dl, byte ptr [ecx + 036h]
and dl, 7
cmp dl, 2
mov byte ptr [esp + 01B0h], 2
jne short loc_5470b4
cmp dword ptr [ecx + 0590h], 9
jne short loc_5470b4
call near ptr _ZN5CBike19CalculateLeanMatrixEv
mov eax, dword ptr [esi + 0FCh]
add eax, 05CCh
push eax
lea ecx, [esp + 0D4h]
call near ptr _ZN7CMatrixaSERKS_
jmp short loc_5470e7
loc_5470b4:
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 4
jne short loc_5470e7
cmp word ptr [ecx + 022h], 0212h
jne short loc_5470e7
mov ecx, dword ptr [ecx + 0698h]
cmp ecx, ebp
je short loc_5470e7
push ecx
call near ptr _Z13RwFrameGetLTMP7RwFrame
add esp, 4
push eax
lea ecx, [esp + 0D4h]
call near ptr _ZN7CMatrix12UpdateMatrixEP11RwMatrixTag
loc_5470e7:
fld dword ptr [esi + 0118h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_5471cf
fld dword ptr [esi + 011Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_5471cf
fld dword ptr [esi + 0120h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_5471cf
test byte ptr [esi + 040h], 040h
je short loc_547141
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esp + 04Ch]
call near ptr _ZN7CMatrixaSERKS_
jmp short loc_547182
loc_547141:
lea ecx, [esp + 0118h]
call near ptr _ZN7CMatrix16ResetOrientationEv
lea eax, [esi + 010Ch]
push eax
lea ecx, [esp + 011Ch]
call near ptr sub_541e90
lea ecx, [esp + 0D0h]
push ecx
lea ecx, [esp + 04Ch]
call near ptr _ZN7CMatrixaSERKS_
lea edx, [esp + 0118h]
push edx
lea ecx, [esp + 04Ch]
call near ptr sub_411a80
loc_547182:
lea eax, [esi + 0100h]
push eax
lea ecx, [esp + 0D4h]
push ecx
lea edx, [esp + 044h]
push edx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
fld dword ptr [esp + 0114h]
fadd dword ptr [eax + 8]
add esp, 0Ch
fld dword ptr [esp + 0104h]
fadd dword ptr [eax + 4]
fld dword ptr [esp + 0100h]
fadd dword ptr [eax]
fstp dword ptr [esp + 078h]
fstp dword ptr [esp + 07Ch]
fstp dword ptr [esp + 080h]
jmp near ptr loc_5473ce
loc_5471cf:
fld dword ptr [esi + 011Ch]
fld dword ptr [esi + 0118h]
fld dword ptr [esi + 0120h]
fld dword ptr [esi + 0124h]
fld st(2)
fmul st(0), st(3)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fdivr dword ptr ds:[unk_858ca0]
fstp st(4)
fstp st(0)
fstp st(0)
fstp st(0)
fld st(0)
fmul dword ptr [esi + 0118h]
fld st(1)
fmul dword ptr [esi + 011Ch]
fstp dword ptr [esp + 01Ch]
fxch st(1)
fmul dword ptr [esi + 0120h]
fld st(1)
fmul dword ptr [esi + 0124h]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esi + 0124h]
fstp dword ptr [esp + 028h]
fld st(0)
fmul dword ptr [esi + 0124h]
fstp dword ptr [esp + 02Ch]
fld st(1)
fmul dword ptr [esi + 0118h]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esi + 011Ch]
fstp dword ptr [esp + 034h]
fld st(0)
fmul dword ptr [esi + 0120h]
fstp dword ptr [esp + 038h]
fmul dword ptr [esi + 011Ch]
fstp dword ptr [esp + 03Ch]
fmul dword ptr [esi + 0120h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esi + 0118h]
fld dword ptr [esp + 038h]
fadd dword ptr [esp + 034h]
fsubr dword ptr ds:[fOne]
fstp dword ptr [esp + 090h]
fld dword ptr [esp + 02Ch]
fadd st(0), st(1)
fstp dword ptr [esp + 094h]
fld st(1)
fsub dword ptr [esp + 028h]
fstp dword ptr [esp + 098h]
fsub dword ptr [esp + 02Ch]
fstp dword ptr [esp + 0A0h]
fld dword ptr [esp + 038h]
fadd dword ptr [esp + 030h]
lea eax, [esp + 090h]
push eax
lea ecx, [esp + 04Ch]
fsubr dword ptr ds:[fOne]
mov dword ptr [esp + 0C4h], 0
mov dword ptr [esp + 0C8h], 0
fstp dword ptr [esp + 0A8h]
mov dword ptr [esp + 0CCh], 0
fld dword ptr [esp + 040h]
mov dword ptr [esp + 0A0h], 3
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 0ACh]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 0B4h]
fld dword ptr [esp + 040h]
fsub dword ptr [esp + 028h]
fstp dword ptr [esp + 0B8h]
fld dword ptr [esp + 038h]
fadd dword ptr [esp + 034h]
fsubr dword ptr ds:[fOne]
fstp dword ptr [esp + 0BCh]
call near ptr _ZN7CMatrix12UpdateMatrixEP11RwMatrixTag
lea ecx, [esp + 048h]
push ecx
lea edx, [esp + 0D4h]
push edx
lea eax, [esp + 0168h]
push eax
call near ptr _ZmlRK7CMatrixS1_
add esp, 0Ch
push eax
lea ecx, [esp + 04Ch]
mov byte ptr [esp + 01B4h], 3
call near ptr _ZN7CMatrixaSERKS_
lea ecx, [esp + 0160h]
mov byte ptr [esp + 01B0h], 2
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esi + 0100h]
push ecx
lea edx, [esp + 0D4h]
push edx
lea eax, [esp + 020h]
push eax
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 024h]
add esp, 0Ch
push ecx
push edx
push eax
lea ecx, [esp + 054h]
call near ptr _ZN7CMatrix16SetTranslateOnlyEfff
loc_5473ce:
lea ecx, [esp + 048h]
push ecx
mov ecx, esi
call near ptr _ZN10CPlaceable9SetMatrixERK7CMatrix
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 4
jne short loc_547409
mov eax, dword ptr [esi + 01Ch]
db 084h,0C2h ; test dl, al
jne short loc_5473f3
test eax, 040000h
je short loc_5473fb
loc_5473f3:
mov eax, dword ptr [esi]
push ebp
mov ecx, esi
call dword ptr [eax + 010h]
loc_5473fb:
or dword ptr [esi + 040h], 02000000h
mov byte ptr [esi + 0B8h], 0
loc_547409:
mov edi, dword ptr [esi + 0FCh]
mov cl, byte ptr [edi + 036h]
and cl, 7
cmp cl, 2
jne near ptr loc_54771d
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 4
je short loc_54742f
db 03Ah,0C1h ; cmp al, cl
jne near ptr loc_54771d
loc_54742f:
mov cx, word ptr [edi + 022h]
cmp cx, 0196h
je short loc_54749e
cmp cx, 0212h
je short loc_547497
cmp al, 2
jne near ptr loc_547740
mov ecx, edi
call near ptr CPlaceable__GetMatrix
fld dword ptr [eax + 8]
fabs
fcomp dword ptr ds:[unk_863c1c]
fnstsw ax
test ah, 041h
je short loc_547483
mov ecx, dword ptr [esi + 0FCh]
call near ptr CPlaceable__GetMatrix
fld dword ptr [eax + 018h]
fabs
fcomp dword ptr ds:[unk_863c1c]
fnstsw ax
test ah, 041h
jne near ptr loc_547740
loc_547483:
push ebp
push 03F800000h
push ebp
push ebp
mov ecx, esi
call near ptr sub_5442f0
jmp near ptr loc_547b1f
loc_547497:
cmp cx, 0196h
jne short loc_5474e4
loc_54749e:
mov ax, word ptr [edi + 086Ch]
cmp ax, bp
je short loc_5474b7
cmp ax, word ptr [edi + 086Eh]
jne near ptr loc_5475e6
loc_5474b7:
fld dword ptr [esi + 0D8h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_547537
mov eax, dword ptr [esi + 0DCh]
cmp eax, ebp
je short loc_547537
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 1
jne short loc_547537
jmp near ptr loc_5475e6
loc_5474e4:
cmp cx, 0212h
jne short loc_547537
cmp word ptr [edi + 086Ch], bp
jne short loc_547501
cmp word ptr [edi + 086Eh], bp
jne near ptr loc_5475e6
loc_547501:
fld dword ptr [esi + 0D8h]
fld dword ptr ds:[unk_863b98]
fmul dword ptr [esi + 08Ch]
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
jne short loc_547537
mov eax, dword ptr [esi + 0DCh]
cmp eax, ebp
je short loc_547537
mov dl, byte ptr [eax + 036h]
and dl, 7
cmp dl, 1
je near ptr loc_5475e6
loc_547537:
fld dword ptr [edi + 0D8h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_547561
mov eax, dword ptr [edi + 014h]
fld dword ptr [eax + 028h]
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 5
jnp near ptr loc_5475e6
loc_547561:
fld dword ptr [edi + 0D8h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_547587
mov eax, dword ptr [edi + 014h]
fld dword ptr [eax + 018h]
fcomp dword ptr ds:[unk_863c18]
fnstsw ax
test ah, 041h
je short loc_5475e6
loc_547587:
fld dword ptr [edi + 0D8h]
fcomp dword ptr ds:[unk_863b90]
fnstsw ax
test ah, 041h
jne near ptr loc_547740
mov eax, dword ptr [edi + 014h]
add eax, 020h
push eax
lea eax, [edi + 0E0h]
push eax
call near ptr dotProduct
fcomp dword ptr ds:[unk_858cb0]
add esp, 8
fnstsw ax
test ah, 5
jp near ptr loc_547740
lea ecx, [edi + 044h]
call near ptr CVector__MagnitudeSqr
fld dword ptr ds:[unk_863b94]
fmul dword ptr ds:[unk_863b94]
fcompp
fnstsw ax
test ah, 041h
jne near ptr loc_547740
loc_5475e6:
mov ecx, esi
call near ptr sub_5446a0
test byte ptr [esi + 040h], 4
jne near ptr loc_547b1f
push 03F800000h
push 0BF800000h
call near ptr randomf
fstp dword ptr [esp + 018h]
add esp, 8
mov ecx, edi
call near ptr CPlaceable__GetMatrix
fld dword ptr [esp + 010h]
fmul dword ptr [eax + 8]
mov ecx, edi
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 010h]
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 010h]
fmul dword ptr [eax]
fstp dword ptr [esp + 018h]
call near ptr CPlaceable__GetMatrix
fld dword ptr [esp + 010h]
sub esp, 0Ch
fmul dword ptr [eax + 018h]
mov ecx, esp
fld dword ptr [esp + 01Ch]
fmul dword ptr [eax + 014h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [eax + 010h]
fstp dword ptr [esp + 048h]
fxch st(1)
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 048h]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 048h]
fld dword ptr [esi + 08Ch]
fmul dword ptr ds:[unk_858c58]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 020h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 020h]
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 020h]
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [ecx], edx
fstp dword ptr [esp + 028h]
mov eax, dword ptr [esp + 028h]
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [ecx + 8], edx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
mov ax, word ptr [edi + 086Ch]
cmp ax, word ptr [edi + 086Eh]
jbe near ptr loc_547b1f
mov ecx, edi
call near ptr CPlaceable__GetMatrix
fld dword ptr [esi + 08Ch]
fmul dword ptr ds:[unk_858b38]
add eax, 020h
push eax
push ecx
lea ecx, [esp + 044h]
fstp dword ptr [esp]
push ecx
call near ptr CVector__Scale
mov ecx, dword ptr [eax]
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
jmp near ptr loc_547b1f
loc_54771d:
cmp word ptr [esi + 022h], 016Bh
jne short loc_547740
cmp cl, 4
jne short loc_547740
test byte ptr [edi + 01Ch], 1
jne short loc_547740
mov ecx, esi
call near ptr sub_5446a0
or dword ptr [esi + 01Ch], 1
jmp near ptr loc_547b1f
loc_547740:
test byte ptr [esi + 040h], 040h
je near ptr loc_547a7e
mov ecx, dword ptr [esi + 014h]
cmp ecx, ebp
lea eax, [ecx + 030h]
jne short loc_547757
lea eax, [esi + 4]
loc_547757:
cmp ecx, ebp
fld dword ptr [eax + 8]
fsub dword ptr [esi + 0114h]
fstp dword ptr [esp + 014h]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 0110h]
fstp dword ptr [esp + 010h]
fld dword ptr [eax]
lea eax, [ecx + 030h]
fsub dword ptr [esi + 010Ch]
fld dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
jne short loc_54778b
lea eax, [esi + 4]
loc_54778b:
mov edx, dword ptr [eax]
fld st(2)
fmul st(0), st(3)
mov dword ptr [esi + 010Ch], edx
fld dword ptr [esp + 010h]
mov edx, dword ptr [eax + 4]
fmul dword ptr [esp + 010h]
mov dword ptr [esi + 0110h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esi + 0114h], eax
faddp st(1), st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fst dword ptr [esp + 0Ch]
fcomp dword ptr ds:[unk_858b90]
fnstsw ax
test ah, 041h
jne short loc_5477f4
fstp st(0)
fstp st(0)
fld dword ptr [esp + 0Ch]
fsqrt
fdivr dword ptr ds:[unk_858ca0]
fst dword ptr [esp + 0Ch]
fmulp st(1), st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 014h]
loc_5477f4:
fld dword ptr ds:[fOne]
fcomp dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fnstsw ax
test ah, 041h
jne short loc_54780f
fld dword ptr ds:[fOne]
jmp short loc_547815
loc_54780f:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
loc_547815:
fld dword ptr ds:[fOne]
fdiv st(0), st(1)
fstp dword ptr [esp + 0Ch]
fstp st(0)
fmul dword ptr [esp + 0Ch]
fstp dword ptr [esp + 014h]
mov eax, dword ptr [esp + 014h]
fmul dword ptr [esp + 0Ch]
mov dword ptr [esp + 038h], eax
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
fmul st(0), st(1)
mov dword ptr [esp + 034h], edx
fstp dword ptr [esp + 030h]
fstp st(0)
fld dword ptr [esp + 014h]
fsub dword ptr [esi + 04Ch]
fld dword ptr [esp + 010h]
fsub dword ptr [esi + 048h]
fld dword ptr [esp + 030h]
fsub dword ptr [esi + 044h]
fstp dword ptr [esp + 018h]
mov edx, dword ptr [esp + 018h]
mov dword ptr [esp + 024h], edx
fstp dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 028h], eax
mov eax, dword ptr [esp + 030h]
fstp dword ptr [esp + 020h]
fld dword ptr [esi + 08Ch]
mov edx, dword ptr [esp + 020h]
fchs
mov dword ptr [esp + 02Ch], edx
fld dword ptr [esp + 018h]
mov edx, dword ptr [esp + 034h]
fmul st(0), st(1)
mov dword ptr [esi + 044h], eax
mov eax, dword ptr [esp + 038h]
mov dword ptr [esi + 048h], edx
fstp dword ptr [esp + 024h]
lea edx, [esi + 0A4h]
fld dword ptr [esp + 028h]
push edx
fmul st(0), st(1)
mov dword ptr [esi + 04Ch], eax
push ecx
lea eax, [esp + 038h]
fstp dword ptr [esp + 030h]
push eax
fld dword ptr [esp + 038h]
fmul st(0), st(1)
fstp dword ptr [esp + 038h]
fstp st(0)
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov edx, dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 040h]
add esp, 0Ch
push 1
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 048h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 038h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 048h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, esi
call near ptr _ZN9CPhysical10ApplyForceE7CVectorS0_b
mov edi, dword ptr [esi + 0FCh]
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 2
je short loc_54792c
cmp al, 4
jne near ptr loc_547b1f
loc_54792c:
test byte ptr [edi + 01Ch], 1
je near ptr loc_5479d3
test byte ptr [edi + 040h], 4
jne near ptr loc_5479d3
mov eax, dword ptr [edi + 014h]
cmp eax, ebp
lea ecx, [eax + 030h]
jne short loc_54794d
lea ecx, [edi + 4]
loc_54794d:
mov eax, dword ptr [esi + 014h]
cmp eax, ebp
je short loc_547959
add eax, 030h
jmp short loc_54795c
loc_547959:
lea eax, [esi + 4]
loc_54795c:
fld dword ptr [esp + 02Ch]
push ecx
fchs
push eax
fld dword ptr [esp + 030h]
lea edx, [esp + 038h]
fchs
push edx
fld dword ptr [esp + 030h]
lea eax, [esp + 048h]
fchs
push eax
fstp dword ptr [esp + 028h]
fstp dword ptr [esp + 02Ch]
fstp dword ptr [esp + 030h]
call near ptr CVector__Add
add esp, 0Ch
push eax
lea ecx, [esp + 02Ch]
push ecx
call near ptr CVector__Sub
mov ecx, dword ptr [eax]
add esp, 0Ch
push 1
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 02Ch]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 03Ch]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, edi
call near ptr _ZN9CPhysical10ApplyForceE7CVectorS0_b
loc_5479d3:
mov ecx, dword ptr [esi + 0FCh]
mov eax, dword ptr [ecx + 014h]
cmp eax, ebp
je short loc_5479ee
fld dword ptr [eax + 014h]
fld dword ptr [eax + 010h]
fchs
fxch st(1)
fpatan
jmp short loc_5479f1
loc_5479ee:
fld dword ptr [ecx + 010h]
loc_5479f1:
mov eax, dword ptr [esi + 014h]
cmp eax, ebp
je short loc_547a06
fld dword ptr [eax + 014h]
fld dword ptr [eax + 010h]
fchs
fxch st(1)
fpatan
jmp short loc_547a09
loc_547a06:
fld dword ptr [esi + 010h]
loc_547a09:
fsubp st(1), st(0)
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_547a20
fsub dword ptr ds:[_twoPi]
jmp short loc_547a33
loc_547a20:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_547a33
fadd dword ptr ds:[_twoPi]
loc_547a33:
fcom dword ptr ds:[unk_8cd7e0]
fnstsw ax
test ah, 041h
jne short loc_547a4a
fstp st(0)
fld dword ptr ds:[unk_8cd7e0]
jmp short loc_547a67
loc_547a4a:
fld dword ptr ds:[unk_8cd7e0]
fchs
fstp dword ptr [esp + 0Ch]
fcom dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp short loc_547a67
fstp st(0)
fld dword ptr [esp + 0Ch]
loc_547a67:
fmul dword ptr ds:[unk_8cd7dc]
fmul dword ptr [esi + 08Ch]
fadd dword ptr [esi + 058h]
fstp dword ptr [esi + 058h]
jmp near ptr loc_547b1f
loc_547a7e:
mov ecx, dword ptr [esi + 0FCh]
mov al, byte ptr [ecx + 036h]
and al, 7
cmp al, 2
je short loc_547a95
cmp al, 4
jne near ptr loc_547b1f
loc_547a95:
mov eax, dword ptr [ecx + 014h]
cmp eax, ebp
lea edx, [eax + 030h]
jne short loc_547aa2
lea edx, [ecx + 4]
loc_547aa2:
mov eax, dword ptr [esi + 014h]
cmp eax, ebp
je short loc_547aae
add eax, 030h
jmp short loc_547ab1
loc_547aae:
lea eax, [esi + 4]
loc_547ab1:
fld dword ptr [eax + 8]
sub esp, 0Ch
fsub dword ptr [edx + 8]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax]
mov eax, esp
fsub dword ptr [edx]
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [eax], edx
fstp dword ptr [esp + 028h]
mov edx, dword ptr [esp + 028h]
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [eax + 8], edx
lea eax, [esp + 048h]
push eax
call near ptr _ZN9CPhysical8GetSpeedE7CVector
mov edx, dword ptr [eax]
lea ecx, [esi + 044h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esi + 0FCh]
add ecx, 050h
mov edx, dword ptr [ecx]
add esi, 050h
mov dword ptr [esi], edx
mov eax, dword ptr [ecx + 4]
mov dword ptr [esi + 4], eax
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esi + 8], ecx
loc_547b1f:
lea ecx, [esp + 0D0h]
mov byte ptr [esp + 01B0h], 1
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 0118h]
mov byte ptr [esp + 01B0h], 0
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 048h]
mov dword ptr [esp + 01B0h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
loc_547b5b:
mov ecx, dword ptr [esp + 01A8h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebp
add esp, 01A8h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
