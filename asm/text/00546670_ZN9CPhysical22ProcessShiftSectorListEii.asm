.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZNK7CEntity13GetIsTouchingERK7CVectorf:near
extern _ZNK7CEntity14GetBoundCentreER7CVector:near
extern fOne:byte
extern fZero:byte
extern gravity:byte
extern sub_532d40:near
extern unk_858b1c:byte
extern unk_858b4c:byte
extern unk_858c24:byte
extern unk_858f40:byte
extern unk_8cd7d0:byte
extern unk_8cd7d4:byte
extern unk_8cd7d8:byte
public _ZN9CPhysical22ProcessShiftSectorListEii
public loc_5466fe
public loc_546719
public loc_546750
public loc_546765
public loc_54676f
public loc_546775
public loc_54677e
public loc_546785
public loc_546793
public loc_5467b4
public loc_5467d1
public loc_5467da
public loc_5467de
public loc_5467e0
public loc_546816
public loc_546863
public loc_54686d
public loc_546891
public loc_5468a0
public loc_5468b0
public loc_5468d8
public loc_5468f6
public loc_546908
public loc_546951
public loc_546974
public loc_5469b7
public loc_5469de
public loc_5469ee
public loc_546a03
public loc_546a2b
public loc_546a37
public loc_546a3f
public loc_546aa1
public loc_546aa3
public loc_546b07
public loc_546b37
public loc_546b3b
public loc_546b55
public loc_546b76
public loc_546baa
public loc_546bc6
public loc_546bd3
public loc_546c0c
public loc_546c19
public loc_546c5c
public loc_546cc7
public loc_546cda
public loc_546cf0
.text segment byte public use32 'CODE'
_ZN9CPhysical22ProcessShiftSectorListEii:
sub esp, 05D4h
push ebx
push ebp
push esi
push edi
mov edi, ecx
movsx eax, word ptr [edi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov byte ptr [esp + 012h], 0
mov byte ptr [esp + 013h], 0
mov byte ptr [esp + 02Fh], 0
mov byte ptr [esp + 02Eh], 0
mov edx, dword ptr [ecx + 014h]
mov eax, dword ptr [edx + 024h]
lea ecx, [esp + 058h]
push ecx
mov ecx, edi
mov dword ptr [esp + 040h], 4
mov dword ptr [esp + 034h], 0
mov dword ptr [esp + 038h], 0
mov dword ptr [esp + 03Ch], 0
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 054h], eax
call near ptr _ZNK7CEntity14GetBoundCentreER7CVector
mov edx, dword ptr [esp + 05E8h]
xor eax, eax
test edx, edx
setle al
dec eax
and eax, edx
mov esi, eax
cmp esi, 077h
jl short loc_5466fe
mov esi, 077h
loc_5466fe:
mov eax, dword ptr [esp + 05ECh]
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and ecx, eax
cmp ecx, 077h
jl short loc_546719
mov ecx, 077h
loc_546719:
fld dword ptr [esp + 038h]
imul ecx, ecx, 078h
fld dword ptr [esp + 030h]
fld dword ptr [esp + 034h]
and eax, 0Fh
add ecx, esi
shl eax, 4
and edx, 0Fh
add eax, edx
lea ebp, [eax + eax*2]
lea ecx, [ecx*8 + _ZN6CWorld11ms_aSectorsE]
lea ebp, [ebp*4 + _ZN6CWorld17ms_aRepeatSectorsE]
mov dword ptr [esp + 054h], ecx
mov dword ptr [esp + 04Ch], ebp
mov edi, edi
loc_546750:
mov eax, dword ptr [esp + 03Ch]
dec eax
cmp eax, 3
mov dword ptr [esp + 03Ch], eax
db 077h,027h ; ja 0x546785
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x546cf0]
dd offset loc_546cf0
loc_546765:
mov edx, dword ptr [esp + 054h]
mov dword ptr [esp + 014h], edx
jmp short loc_546785
loc_54676f:
mov dword ptr [esp + 014h], ebp
jmp short loc_546785
loc_546775:
lea eax, [ebp + 4]
mov dword ptr [esp + 014h], eax
jmp short loc_546785
loc_54677e:
lea ecx, [ebp + 8]
mov dword ptr [esp + 014h], ecx
loc_546785:
mov edx, dword ptr [esp + 014h]
mov ebx, dword ptr [edx]
test ebx, ebx
je near ptr loc_546a3f
loc_546793:
mov esi, dword ptr [ebx]
mov ebx, dword ptr [ebx + 4]
mov byte ptr [esp + 013h], 0
mov byte ptr [esp + 012h], 0
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
je short loc_5467de
cmp al, 4
jne short loc_5467b4
test byte ptr [esi + 040h], al
jne short loc_5467de
loc_5467b4:
mov cl, byte ptr [edi + 036h]
and cl, 7
cmp cl, 3
jne short loc_5467da
cmp al, 4
jne short loc_5467da
mov eax, dword ptr [esi + 01Ch]
test al, 4
jne short loc_5467d1
test eax, 040000h
je short loc_5467da
loc_5467d1:
test byte ptr [esi + 0140h], 040h
je short loc_5467de
loc_5467da:
xor al, al
jmp short loc_5467e0
loc_5467de:
mov al, 1
loc_5467e0:
cmp esi, edi
je near ptr loc_546a37
mov dx, word ptr [esi + 02Ch]
cmp dx, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
je near ptr loc_546a37
test byte ptr [esi + 01Ch], 1
je near ptr loc_546a37
mov ecx, dword ptr [edi + 01Ch]
shr ecx, 0Ch
test cl, 1
je short loc_546816
test al, al
je near ptr loc_546a37
loc_546816:
mov edx, dword ptr [esp + 050h]
fstp st(0)
push edx
fstp st(0)
lea eax, [esp + 05Ch]
fstp st(0)
push eax
mov ecx, esi
call near ptr _ZNK7CEntity13GetIsTouchingERK7CVectorf
test al, al
je near ptr loc_546a2b
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 1
jne near ptr loc_5468d8
mov edx, dword ptr [edi + 040h]
test dl, 4
mov byte ptr [esp + 013h], 0
je short loc_54686d
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 2
jne short loc_546863
cmp dword ptr [edi + 0594h], 6
jne short loc_54686d
loc_546863:
mov byte ptr [esp + 012h], 1
jmp near ptr loc_5468f6
loc_54686d:
mov ecx, dword ptr [edi + 0FCh]
test ecx, ecx
je short loc_546891
mov al, byte ptr [ecx + 036h]
and al, 7
cmp al, 1
jbe short loc_546891
cmp al, 5
jae short loc_546891
test byte ptr [ecx + 040h], 4
je short loc_546891
mov byte ptr [esp + 012h], 1
jmp short loc_5468f6
loc_546891:
cmp dword ptr [edi + 0128h], esi
jne short loc_5468a0
mov byte ptr [esp + 012h], 1
jmp short loc_5468f6
loc_5468a0:
test dl, dl
jns short loc_5468b0
test dl, 2
jne short loc_5468b0
mov byte ptr [esp + 012h], 1
jmp short loc_5468f6
loc_5468b0:
test edx, 01000000h
je short loc_5468f6
mov al, byte ptr [edi + 036h]
shr al, 3
test al, al
je short loc_5468f6
cmp al, 8
je short loc_5468f6
mov ecx, esi
call near ptr sub_532d40
test al, al
je short loc_5468f6
mov byte ptr [esp + 012h], 1
jmp short loc_5468f6
loc_5468d8:
mov edx, dword ptr [edi]
lea eax, [esp + 02Fh]
push eax
lea ecx, [esp + 032h]
push ecx
lea eax, [esp + 01Bh]
push eax
lea ecx, [esp + 01Eh]
push ecx
push 1
push esi
mov ecx, edi
call dword ptr [edx + 03Ch]
loc_5468f6:
mov dl, byte ptr [edi + 036h]
and dl, 7
cmp dl, 3
jne short loc_546908
or dword ptr [edi + 040h], 01000h
loc_546908:
mov al, byte ptr [esp + 013h]
test al, al
jne near ptr loc_546a2b
mov al, byte ptr [esp + 012h]
test al, al
jne near ptr loc_546a2b
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
mov word ptr [esi + 02Ch], ax
mov edx, dword ptr [edi]
lea eax, [esp + 064h]
push eax
push esi
mov ecx, edi
call dword ptr [edx + 058h]
test eax, eax
jle near ptr loc_546a2b
fld dword ptr [esp + 038h]
lea edx, [esp + 07Ch]
fld dword ptr [esp + 030h]
mov ebp, eax
fld dword ptr [esp + 034h]
loc_546951:
fld dword ptr [edx + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_546a03
mov al, byte ptr [edx + 0Ch]
cmp al, 0Dh
jb short loc_546974
cmp al, 010h
jbe near ptr loc_546a03
loc_546974:
inc dword ptr [esp + 024h]
mov cl, byte ptr [edi + 036h]
and cl, 7
cmp cl, 2
jne short loc_5469b7
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 3
jne short loc_5469b7
fld dword ptr [edx]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5469b7
fld dword ptr [edx - 8]
fld dword ptr [edx]
fmul dword ptr ds:[fZero]
fstp dword ptr [esp + 020h]
faddp st(2), st(0)
fadd dword ptr [edx - 4]
fld dword ptr [esp + 020h]
faddp st(3), st(0)
jmp short loc_5469ee
loc_5469b7:
cmp cl, 3
jne short loc_5469de
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 4
jne short loc_5469de
test byte ptr [esi + 040h], 020h
je short loc_5469de
fld dword ptr [edx]
fabs
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
je short loc_546a03
loc_5469de:
fxch st(1)
fadd dword ptr [edx - 8]
fxch st(1)
fadd dword ptr [edx - 4]
fxch st(2)
fadd dword ptr [edx]
fxch st(2)
loc_5469ee:
fld dword ptr [edx + 010h]
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 041h
jne short loc_546a03
mov eax, dword ptr [edx + 010h]
mov dword ptr [esp + 028h], eax
loc_546a03:
add edx, 02Ch
dec ebp
jne near ptr loc_546951
mov ebp, dword ptr [esp + 04Ch]
fst dword ptr [esp + 034h]
fxch st(2)
fst dword ptr [esp + 038h]
fxch st(2)
fst dword ptr [esp + 034h]
fxch st(1)
fst dword ptr [esp + 030h]
fxch st(1)
jmp short loc_546a37
loc_546a2b:
fld dword ptr [esp + 038h]
fld dword ptr [esp + 030h]
fld dword ptr [esp + 034h]
loc_546a37:
test ebx, ebx
jne near ptr loc_546793
loc_546a3f:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 03Ch]
add ecx, 4
test eax, eax
mov dword ptr [esp + 014h], ecx
db 0Fh,085h,0FAh,0FCh,0FFh,0FFh ; jne 0x546750
mov eax, dword ptr [esp + 024h]
test eax, eax
jbe near ptr loc_546cda
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fsqrt
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_546aa1
fdivr dword ptr ds:[fOne]
fld st(0)
fmulp st(3), st(0)
fxch st(2)
fst dword ptr [esp + 030h]
fxch st(2)
fxch st(1)
fmul st(0), st(1)
fst dword ptr [esp + 034h]
fxch st(1)
fmulp st(3), st(0)
jmp short loc_546aa3
loc_546aa1:
fstp st(0)
loc_546aa3:
fld st(2)
fcomp dword ptr ds:[unk_858f40]
fnstsw ax
test ah, 5
jp short loc_546b07
fld st(1)
fmul dword ptr [esp + 028h]
fstp dword ptr [esp + 018h]
fmul dword ptr [esp + 028h]
fld st(2)
fmul dword ptr [esp + 028h]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_8cd7d8]
fstp dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 018h]
fxch st(1)
mov dword ptr [esp + 040h], ecx
fmul dword ptr ds:[unk_8cd7d8]
fstp dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_8cd7d8]
mov dword ptr [esp + 044h], edx
fstp dword ptr [esp + 020h]
mov eax, dword ptr [esp + 020h]
mov dword ptr [esp + 048h], eax
jmp near ptr loc_546bc6
loc_546b07:
mov cl, byte ptr [edi + 036h]
and cl, 7
cmp cl, 3
jne short loc_546b76
fld dword ptr ds:[unk_8cd7d4]
fmul dword ptr [esp + 028h]
fstp dword ptr [esp + 024h]
fld dword ptr ds:[unk_858b4c]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
jne short loc_546b55
fld dword ptr ds:[unk_858b4c]
loc_546b37:
fstp dword ptr [esp + 014h]
loc_546b3b:
fld dword ptr [esp + 014h]
fmul st(0), st(2)
fstp dword ptr [esp + 018h]
fmul dword ptr [esp + 014h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
fmul st(0), st(2)
jmp short loc_546baa
loc_546b55:
fld dword ptr [esp + 024h]
fld dword ptr ds:[unk_858c24]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jp short loc_546b37
fstp st(0)
mov dword ptr [esp + 014h], 03E99999Ah
jmp short loc_546b3b
loc_546b76:
fld st(1)
fmul dword ptr [esp + 028h]
fstp dword ptr [esp + 018h]
fmul dword ptr [esp + 028h]
fld st(2)
fmul dword ptr [esp + 028h]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_8cd7d4]
fstp dword ptr [esp + 018h]
fxch st(1)
fmul dword ptr ds:[unk_8cd7d4]
fstp dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_8cd7d4]
loc_546baa:
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 01Ch]
fstp dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esp + 040h], edx
mov dword ptr [esp + 044h], eax
mov dword ptr [esp + 048h], ecx
loc_546bc6:
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_546bd3
lea eax, [edi + 4]
loc_546bd3:
test ecx, ecx
fld dword ptr [esp + 040h]
fadd dword ptr [eax]
fld dword ptr [esp + 044h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 048h]
fadd dword ptr [eax + 8]
mov eax, dword ptr [esp + 01Ch]
fstp dword ptr [esp + 024h]
je short loc_546c0c
fstp dword ptr [ecx + 030h]
mov edx, dword ptr [edi + 014h]
mov dword ptr [edx + 034h], eax
mov ecx, dword ptr [edi + 014h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [ecx + 038h], edx
jmp short loc_546c19
loc_546c0c:
mov ecx, dword ptr [esp + 024h]
fstp dword ptr [edi + 4]
mov dword ptr [edi + 8], eax
mov dword ptr [edi + 0Ch], ecx
loc_546c19:
mov dl, byte ptr [edi + 036h]
and dl, 7
cmp dl, 2
jne near ptr loc_546cc7
fld dword ptr ds:[unk_8cd7d0]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_546cc7
fld st(1)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_546c5c
fstp st(0)
fstp st(0)
fld dword ptr ds:[fZero]
fld dword ptr [esp + 030h]
loc_546c5c:
fmul dword ptr ds:[gravity]
mov al, 1
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 034h]
fmul dword ptr ds:[gravity]
fstp dword ptr [esp + 01Ch]
fmul dword ptr ds:[gravity]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 01Ch]
fxch st(1)
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 020h]
fadd dword ptr [edi + 044h]
fstp dword ptr [edi + 044h]
fld dword ptr [esp + 01Ch]
fadd dword ptr [edi + 048h]
fstp dword ptr [edi + 048h]
fld dword ptr [esp + 020h]
fadd dword ptr [edi + 04Ch]
fstp dword ptr [edi + 04Ch]
pop edi
pop esi
pop ebp
pop ebx
add esp, 05D4h
ret 8
loc_546cc7:
pop edi
fstp st(0)
pop esi
fstp st(0)
pop ebp
mov al, 1
pop ebx
add esp, 05D4h
ret 8
loc_546cda:
pop edi
fstp st(0)
pop esi
fstp st(0)
pop ebp
fstp st(0)
xor al, al
pop ebx
add esp, 05D4h
ret 8
nop
loc_546cf0:
dd offset loc_546765
dd offset loc_54676f
dd offset loc_546775
dd offset loc_54677e
.text ends
end
