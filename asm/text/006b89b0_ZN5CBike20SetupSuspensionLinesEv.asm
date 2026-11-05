.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern fOne:byte
extern unk_858b8c:byte
extern unk_858b90:byte
extern unk_858c84:byte
extern unk_858ee8:byte
extern unk_85c654:byte
public _ZN5CBike20SetupSuspensionLinesEv
public loc_6b89f9
public loc_6b8a08
public loc_6b8a10
public loc_6b8a20
public loc_6b8a5c
public loc_6b8a6b
public loc_6b8a77
public loc_6b8a88
public loc_6b8a93
public loc_6b8aa4
public loc_6b8aad
public loc_6b8ab3
public loc_6b8ab7
public loc_6b8ad6
public loc_6b8afa
public loc_6b8afc
public loc_6b8b00
public loc_6b8b2a
public loc_6b8b60
public loc_6b8b84
public loc_6b8b86
public loc_6b8b8a
public loc_6b8bb2
public loc_6b8bbc
public loc_6b8bc8
public loc_6b8c0c
public loc_6b8c15
public loc_6b8c1c
public loc_6b8cc3
public loc_6b8ce1
public loc_6b8cf5
public loc_6b8d40
public loc_6b8d4a
public loc_6b8d4d
public loc_6b8d84
public loc_6b8df3
public loc_6b8e02
public loc_6b8e04
public loc_6b8e40
public loc_6b8e86
public loc_6b8e89
public loc_6b8e9a
public loc_6b8ea5
public loc_6b8eb0
.text segment byte public use32 'CODE'
_ZN5CBike20SetupSuspensionLinesEv:
sub esp, 068h
push ebx
mov ebx, ecx
movsx eax, word ptr [ebx + 022h]
push ebp
push esi
mov esi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [esi + 014h]
push edi
mov edi, dword ptr [eax + 02Ch]
mov dword ptr [esp + 028h], eax
mov eax, dword ptr [edi + 010h]
mov edx, dword ptr [eax + 028h]
mov ecx, 047C34FFFh
xor ebp, ebp
cmp edx, ecx
mov dword ptr [esp + 020h], esi
mov dword ptr [esp + 01Ch], edi
mov dword ptr [esp + 014h], 0
mov byte ptr [esp + 013h], 1
je short loc_6b89f9
mov byte ptr [esp + 013h], 0
loc_6b89f9:
cmp dword ptr [eax + 8], ecx
mov byte ptr [esp + 012h], 1
jne short loc_6b8a08
mov byte ptr [esp + 012h], 0
loc_6b8a08:
xor edx, edx
mov dword ptr [esp + 018h], edx
jmp short loc_6b8a20
loc_6b8a10:
mov esi, dword ptr [esp + 020h]
mov edi, dword ptr [esp + 01Ch]
jmp short loc_6b8a20
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6b8a20:
mov al, byte ptr [esp + 012h]
test al, al
movsx eax, dx
je short loc_6b8a6b
mov ecx, dword ptr [edi + 010h]
shl eax, 5
add eax, ecx
cmp dx, 2
mov ecx, dword ptr [eax]
mov dword ptr [esp + 02Ch], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 030h], ecx
mov dword ptr [esp + 034h], eax
jge short loc_6b8a5c
mov ecx, dword ptr [ebx + 0768h]
mov dword ptr [esp + 034h], ecx
db 0E9h,06Ch,01h,00h,00h ; jmp 0x6b8bc8
loc_6b8a5c:
mov eax, dword ptr [ebx + 076Ch]
mov dword ptr [esp + 034h], eax
db 0E9h,05Dh,01h,00h,00h ; jmp 0x6b8bc8
loc_6b8a6b:
cmp eax, 3
db 077h,047h ; ja 0x6b8ab7
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6b8eb0]
dd offset loc_6b8eb0
loc_6b8a77:
fld dword ptr [esi + 040h]
mov ebp, dword ptr [ebx + 05B0h]
fmul dword ptr ds:[unk_858c84]
jmp short loc_6b8ab3
loc_6b8a88:
mov ebp, dword ptr [ebx + 05B0h]
fld dword ptr [esi + 040h]
jmp short loc_6b8aad
loc_6b8a93:
fld dword ptr [esi + 044h]
mov ebp, dword ptr [ebx + 05B4h]
fmul dword ptr ds:[unk_858c84]
jmp short loc_6b8ab3
loc_6b8aa4:
mov ebp, dword ptr [ebx + 05B4h]
fld dword ptr [esi + 044h]
loc_6b8aad:
fmul dword ptr ds:[unk_85c654]
loc_6b8ab3:
fstp dword ptr [esp + 014h]
loc_6b8ab7:
mov ecx, dword ptr [ebx + 018h]
mov eax, dword ptr [ecx + 4]
lea esi, [ebp + 010h]
mov ecx, 010h
lea edi, [esp + 038h]
rep movsd
mov ebp, dword ptr [ebp + 4]
test ebp, ebp
mov dword ptr [esp + 024h], eax
je short loc_6b8b00
loc_6b8ad6:
push 2
lea ecx, [ebp + 010h]
push ecx
lea edx, [esp + 040h]
push edx
call near ptr _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType
mov ebp, dword ptr [ebp + 4]
mov eax, dword ptr [esp + 030h]
add esp, 0Ch
cmp ebp, eax
je short loc_6b8afa
test ebp, ebp
jne short loc_6b8ad6
jmp short loc_6b8afc
loc_6b8afa:
xor ebp, ebp
loc_6b8afc:
mov edx, dword ptr [esp + 018h]
loc_6b8b00:
test dx, dx
mov eax, dword ptr [esp + 068h]
mov ecx, dword ptr [esp + 06Ch]
mov dword ptr [esp + 02Ch], eax
mov eax, dword ptr [esp + 070h]
mov dword ptr [esp + 030h], ecx
mov dword ptr [esp + 034h], eax
jne short loc_6b8b2a
mov ecx, eax
mov dword ptr [ebx + 0768h], ecx
jmp near ptr loc_6b8bbc
loc_6b8b2a:
cmp dx, 2
jne near ptr loc_6b8bbc
mov eax, dword ptr [esp + 070h]
mov dword ptr [ebx + 076Ch], eax
mov eax, dword ptr [ebx + 05ACh]
test eax, eax
je short loc_6b8bb2
lea esi, [eax + 010h]
mov ecx, 010h
lea edi, [esp + 038h]
rep movsd
mov ebp, dword ptr [eax + 4]
test ebp, ebp
je short loc_6b8b8a
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6b8b60:
push 2
lea ecx, [ebp + 010h]
push ecx
lea edx, [esp + 040h]
push edx
call near ptr _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType
mov ebp, dword ptr [ebp + 4]
mov eax, dword ptr [esp + 030h]
add esp, 0Ch
cmp ebp, eax
je short loc_6b8b84
test ebp, ebp
jne short loc_6b8b60
jmp short loc_6b8b86
loc_6b8b84:
xor ebp, ebp
loc_6b8b86:
mov edx, dword ptr [esp + 018h]
loc_6b8b8a:
fld dword ptr [esp + 030h]
fsub dword ptr [esp + 06Ch]
fld dword ptr [esp + 034h]
fsub dword ptr [esp + 070h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fstp dword ptr [ebx + 0798h]
jmp short loc_6b8bbc
loc_6b8bb2:
mov dword ptr [ebx + 0798h], 0
loc_6b8bbc:
fld dword ptr [esp + 030h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 030h]
loc_6b8bc8:
mov eax, dword ptr [ebx + 0384h]
fld dword ptr [esp + 034h]
fadd dword ptr [eax + 0B8h]
mov esi, dword ptr [esp + 01Ch]
mov esi, dword ptr [esi + 010h]
mov edi, dword ptr [esp + 02Ch]
movsx ecx, dx
fstp dword ptr [esp + 034h]
mov eax, ecx
shl eax, 5
add esi, eax
test dx, dx
mov dword ptr [esi], edi
mov edi, dword ptr [esp + 030h]
mov dword ptr [esi + 4], edi
mov edi, dword ptr [esp + 034h]
mov dword ptr [esi + 8], edi
je short loc_6b8c0c
cmp dx, 1
jne short loc_6b8c15
loc_6b8c0c:
mov esi, dword ptr [esp + 020h]
fld dword ptr [esi + 040h]
jmp short loc_6b8c1c
loc_6b8c15:
mov esi, dword ptr [esp + 020h]
fld dword ptr [esi + 044h]
loc_6b8c1c:
mov esi, dword ptr [ebx + 0384h]
fld dword ptr [esi + 0BCh]
mov edi, dword ptr [esp + 02Ch]
fsub dword ptr [esi + 0B8h]
mov esi, dword ptr [esp + 01Ch]
mov esi, dword ptr [esi + 010h]
fxch st(1)
fmul dword ptr ds:[unk_858b8c]
lea esi, [eax + esi*1 + 010h]
mov dword ptr [esi], edi
mov edi, dword ptr [esp + 030h]
fsubp st(1), st(0)
mov dword ptr [esi + 4], edi
fadd dword ptr [esp + 034h]
fstp dword ptr [esp + 034h]
mov edi, dword ptr [esp + 034h]
mov dword ptr [esi + 8], edi
mov esi, dword ptr [ebx + 0384h]
fld dword ptr [esi + 0B8h]
fsub dword ptr [esi + 0BCh]
mov esi, dword ptr [esp + 01Ch]
fstp dword ptr [ebx + ecx*4 + 0770h]
mov esi, dword ptr [esi + 010h]
fld dword ptr [eax + esi*1 + 8]
add eax, esi
fsub dword ptr [eax + 018h]
inc edx
cmp dx, 4
mov dword ptr [esp + 018h], edx
fstp dword ptr [ebx + ecx*4 + 0780h]
db 0Fh,08Ch,072h,0FDh,0FFh,0FFh ; jl 0x6b8a10
mov al, byte ptr [esp + 012h]
test al, al
jne short loc_6b8cf5
mov eax, dword ptr [ebx + 05A8h]
lea esi, [eax + 010h]
mov ecx, 010h
lea edi, [esp + 038h]
rep movsd
mov esi, dword ptr [eax + 4]
test esi, esi
mov ebp, eax
je short loc_6b8ce1
loc_6b8cc3:
push 2
lea ecx, [esi + 010h]
push ecx
lea edx, [esp + 040h]
push edx
call near ptr _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType
mov esi, dword ptr [esi + 4]
add esp, 0Ch
cmp esi, ebp
je short loc_6b8ce1
test esi, esi
jne short loc_6b8cc3
loc_6b8ce1:
mov eax, dword ptr [esp + 06Ch]
mov ecx, dword ptr [esp + 070h]
mov dword ptr [ebx + 079Ch], eax
mov dword ptr [ebx + 07A0h], ecx
loc_6b8cf5:
mov edx, dword ptr [ebx + 0384h]
fld dword ptr [edx + 0ACh]
mov ecx, dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858b90]
mov esi, dword ptr [esp + 01Ch]
mov eax, dword ptr [esi + 010h]
fdivr dword ptr ds:[fOne]
fsubr dword ptr ds:[fOne]
fmul dword ptr [ebx + 0770h]
fld dword ptr [ecx + 040h]
fmul dword ptr ds:[unk_858b8c]
fsub dword ptr [eax + 8]
xor eax, eax
faddp st(1), st(0)
fstp dword ptr [ebx + 0790h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6b8d40:
test ax, ax
jne short loc_6b8d4a
fld dword ptr [ecx + 040h]
jmp short loc_6b8d4d
loc_6b8d4a:
fld dword ptr [ecx + 044h]
loc_6b8d4d:
fmul dword ptr ds:[unk_858b8c]
movsx edx, ax
inc eax
db 066h,03Dh,02h,00h ; cmp ax, 2
fsub dword ptr [ebx + 0790h]
fstp dword ptr [ebx + edx*4 + 0760h]
jl short loc_6b8d40
mov edx, dword ptr [esi + 010h]
fld dword ptr [edx + 018h]
mov ecx, dword ptr [esp + 028h]
fcomp dword ptr [ecx + 8]
fnstsw ax
test ah, 5
jp short loc_6b8d84
mov eax, dword ptr [edx + 018h]
mov dword ptr [ecx + 8], eax
loc_6b8d84:
fld dword ptr [ecx + 8]
fld dword ptr [ecx + 4]
fld dword ptr [ecx]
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
fld dword ptr [ecx + 014h]
fld dword ptr [ecx + 010h]
fld dword ptr [ecx + 0Ch]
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
fld st(1)
fcompp
fnstsw ax
test ah, 041h
je short loc_6b8df3
fstp st(0)
fld dword ptr [ecx + 014h]
fld dword ptr [ecx + 010h]
fld dword ptr [ecx + 0Ch]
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
loc_6b8df3:
fcom dword ptr [ecx + 024h]
fnstsw ax
test ah, 041h
jne short loc_6b8e02
fstp dword ptr [ecx + 024h]
jmp short loc_6b8e04
loc_6b8e02:
fstp st(0)
loc_6b8e04:
mov ecx, dword ptr [ebx + 0384h]
test dword ptr [ecx + 0CCh], 040000000h
je near ptr loc_6b8ea5
mov al, byte ptr [esp + 013h]
test al, al
je near ptr loc_6b8ea5
fld dword ptr ds:[unk_858c84]
xor edi, edi
cmp word ptr [esi], di
fsub dword ptr [ebx + 0790h]
fstp dword ptr [esp + 020h]
jle short loc_6b8ea5
xor edx, edx
nop
loc_6b8e40:
mov eax, dword ptr [esi + 8]
fld dword ptr [edx + eax*1 + 8]
lea ecx, [edx + eax*1]
fsub dword ptr [ecx + 0Ch]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_6b8e9a
fld dword ptr [ecx + 0Ch]
fcomp dword ptr ds:[unk_858ee8]
fnstsw ax
test ah, 041h
jne short loc_6b8e89
fld dword ptr [ecx + 8]
fsub dword ptr [esp + 020h]
fld dword ptr ds:[unk_858ee8]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6b8e86
fstp st(0)
fld dword ptr ds:[unk_858ee8]
loc_6b8e86:
fstp dword ptr [ecx + 0Ch]
loc_6b8e89:
mov ecx, dword ptr [esi + 8]
fld dword ptr [esp + 020h]
fadd dword ptr [edx + ecx*1 + 0Ch]
lea eax, [edx + ecx*1]
fstp dword ptr [eax + 8]
loc_6b8e9a:
movsx eax, word ptr [esi]
inc edi
add edx, 014h
cmp edi, eax
jl short loc_6b8e40
loc_6b8ea5:
pop edi
pop esi
pop ebp
pop ebx
add esp, 068h
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6b8eb0:
dd offset loc_6b8a77
dd offset loc_6b8a88
dd offset loc_6b8a93
dd offset loc_6b8aa4
.text ends
end
