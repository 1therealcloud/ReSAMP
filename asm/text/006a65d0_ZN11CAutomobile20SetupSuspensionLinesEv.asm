.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr6MallocEj:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZNK8CVehicle20GetVehicleAppearanceEv:near
extern fOne:byte
extern fZero:byte
extern unk_858b8c:byte
extern unk_858b90:byte
extern unk_858c84:byte
extern unk_858cc4:byte
extern unk_858ee8:byte
extern unk_858fcc:byte
extern unk_85a6f0:byte
public _ZN11CAutomobile20SetupSuspensionLinesEv
public loc_6a6610
public loc_6a6614
public loc_6a662e
public loc_6a6640
public loc_6a667b
public loc_6a6681
public loc_6a6685
public loc_6a66c8
public loc_6a66d1
public loc_6a66d8
public loc_6a676d
public loc_6a67f0
public loc_6a67fb
public loc_6a6800
public loc_6a6803
public loc_6a6836
public loc_6a68a5
public loc_6a68b4
public loc_6a68b6
public loc_6a68d2
public loc_6a68e5
public loc_6a6919
public loc_6a6930
public loc_6a6976
public loc_6a6979
public loc_6a698a
public loc_6a6995
public loc_6a69b0
public loc_6a69c0
public loc_6a6ad4
.text segment byte public use32 'CODE'
_ZN11CAutomobile20SetupSuspensionLinesEv:
sub esp, 05Ch
push ebx
push ebp
push esi
push edi
mov edi, ecx
movsx eax, word ptr [edi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov dword ptr [esp + 014h], ecx
mov ecx, edi
call near ptr _ZN7CEntity11GetColModelEv
mov esi, dword ptr [eax + 02Ch]
mov dword ptr [esp + 020h], eax
mov eax, dword ptr [esi + 010h]
test eax, eax
mov byte ptr [esp + 013h], 0
jne short loc_6a662e
cmp word ptr [edi + 022h], 01B0h
jne short loc_6a6610
mov byte ptr [esi + 6], 0Ch
jmp short loc_6a6614
loc_6a6610:
mov byte ptr [esi + 6], 4
loc_6a6614:
movsx edx, byte ptr [esi + 6]
shl edx, 5
push 0
push edx
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
mov dword ptr [esi + 010h], eax
mov byte ptr [esp + 013h], 1
loc_6a662e:
xor ebx, ebx
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 018h], ebx
lea ebp, [edi + 0878h]
mov edi, edi
loc_6a6640:
mov ecx, dword ptr [esp + 018h]
push 0
lea eax, [esp + 028h]
push eax
push ecx
mov ecx, dword ptr [esp + 020h]
call near ptr _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb
cmp dword ptr [edi + 0594h], 2
jne short loc_6a6685
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
jne short loc_6a667b
fadd dword ptr ds:[unk_858fcc]
jmp short loc_6a6681
loc_6a667b:
fsub dword ptr ds:[unk_858fcc]
loc_6a6681:
fstp dword ptr [esp + 024h]
loc_6a6685:
mov edx, dword ptr [esp + 02Ch]
fld dword ptr [esp + 02Ch]
mov dword ptr [ebp - 040h], edx
mov eax, dword ptr [edi + 0384h]
fadd dword ptr [eax + 0B8h]
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [esp + 024h]
add ecx, ebx
fstp dword ptr [esp + 02Ch]
mov dword ptr [ecx], edx
mov eax, dword ptr [esp + 028h]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 01Ch]
test cx, cx
je short loc_6a66c8
cmp cx, 2
jne short loc_6a66d1
loc_6a66c8:
mov eax, dword ptr [esp + 014h]
fld dword ptr [eax + 040h]
jmp short loc_6a66d8
loc_6a66d1:
mov edx, dword ptr [esp + 014h]
fld dword ptr [edx + 044h]
loc_6a66d8:
mov eax, dword ptr [edi + 0384h]
fld dword ptr [eax + 0BCh]
inc ecx
fsub dword ptr [eax + 0B8h]
mov eax, dword ptr [esi + 010h]
fxch st(1)
lea edx, [eax + ebx*1 + 010h]
fmul dword ptr ds:[unk_858b8c]
mov eax, dword ptr [esp + 024h]
add ebp, 4
mov dword ptr [esp + 01Ch], ecx
fsubp st(1), st(0)
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 02Ch]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 028h]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [edi + 0384h]
fld dword ptr [eax + 0B8h]
fsub dword ptr [eax + 0BCh]
fstp dword ptr [ebp - 4]
mov edx, dword ptr [esi + 010h]
fld dword ptr [edx + ebx*1 + 8]
lea eax, [edx + ebx*1]
fsub dword ptr [eax + 018h]
mov edx, dword ptr [esp + 018h]
inc edx
add ebx, 020h
cmp cx, 4
fstp dword ptr [ebp + 0Ch]
mov dword ptr [esp + 018h], edx
jl near ptr loc_6a6640
mov ecx, edi
call near ptr _ZNK8CVehicle20GetVehicleAppearanceEv
cmp eax, 5
je short loc_6a676d
mov ecx, edi
call near ptr _ZNK8CVehicle20GetVehicleAppearanceEv
loc_6a676d:
mov eax, dword ptr [edi + 0384h]
fld dword ptr [eax + 0ACh]
mov edx, dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b90]
mov ecx, dword ptr [esi + 010h]
fdivr dword ptr ds:[fOne]
fsubr dword ptr ds:[fOne]
fmul dword ptr [edi + 0878h]
fld dword ptr [edx + 040h]
fmul dword ptr ds:[unk_858b8c]
fsub dword ptr [ecx + 8]
lea ecx, [edi + 0838h]
faddp st(1), st(0)
fstp dword ptr [edi + 0898h]
fld dword ptr [eax + 0ACh]
mov eax, dword ptr [esi + 010h]
fmul dword ptr ds:[unk_858b90]
fdivr dword ptr ds:[fOne]
fsubr dword ptr ds:[fOne]
fmul dword ptr [edi + 0884h]
fld dword ptr [edx + 044h]
fmul dword ptr ds:[unk_858b8c]
fsub dword ptr [eax + 068h]
xor eax, eax
faddp st(1), st(0)
fstp dword ptr [edi + 089Ch]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6a67f0:
test ax, ax
je short loc_6a67fb
db 066h,03Dh,02h,00h ; cmp ax, 2
jne short loc_6a6800
loc_6a67fb:
fld dword ptr [edx + 040h]
jmp short loc_6a6803
loc_6a6800:
fld dword ptr [edx + 044h]
loc_6a6803:
fmul dword ptr ds:[unk_858b8c]
inc eax
add ecx, 4
db 066h,03Dh,04h,00h ; cmp ax, 4
fsub dword ptr [edi + 0898h]
fstp dword ptr [ecx - 4]
jl short loc_6a67f0
mov edx, dword ptr [esi + 010h]
fld dword ptr [edx + 018h]
mov ecx, dword ptr [esp + 020h]
fcomp dword ptr [ecx + 8]
fnstsw ax
test ah, 5
jp short loc_6a6836
mov edx, dword ptr [edx + 018h]
mov dword ptr [ecx + 8], edx
loc_6a6836:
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
je short loc_6a68a5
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
loc_6a68a5:
fcom dword ptr [ecx + 024h]
fnstsw ax
test ah, 041h
jne short loc_6a68b4
fstp dword ptr [ecx + 024h]
jmp short loc_6a68b6
loc_6a68b4:
fstp st(0)
loc_6a68b6:
cmp word ptr [edi + 022h], 01B9h
mov ebx, 040000000h
jne short loc_6a68e5
xor eax, eax
mov dword ptr [ecx + 024h], ebx
cmp word ptr [esi], ax
jle short loc_6a68e5
mov edx, 03E99999Ah
loc_6a68d2:
mov ebp, dword ptr [esi + 8]
movsx ecx, ax
lea ecx, [ecx + ecx*4]
inc eax
mov dword ptr [ebp + ecx*4 + 0Ch], edx
cmp ax, word ptr [esi]
jl short loc_6a68d2
loc_6a68e5:
mov edx, dword ptr [edi + 0384h]
test dword ptr [edx + 0CCh], ebx
je near ptr loc_6a6995
mov al, byte ptr [esp + 013h]
test al, al
je near ptr loc_6a6995
cmp word ptr [edi + 022h], 023Bh
fld dword ptr ds:[unk_858c84]
jne short loc_6a6919
fstp st(0)
fld dword ptr ds:[unk_85a6f0]
loc_6a6919:
fsub dword ptr [edi + 0898h]
xor ebx, ebx
cmp word ptr [esi], bx
fstp dword ptr [esp + 018h]
jle short loc_6a6995
xor edx, edx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6a6930:
mov eax, dword ptr [esi + 8]
fld dword ptr [eax + edx*1 + 8]
lea ecx, [eax + edx*1]
fsub dword ptr [ecx + 0Ch]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_6a698a
fld dword ptr [ecx + 0Ch]
fcomp dword ptr ds:[unk_858ee8]
fnstsw ax
test ah, 041h
jne short loc_6a6979
fld dword ptr [ecx + 8]
fsub dword ptr [esp + 018h]
fld dword ptr ds:[unk_858ee8]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6a6976
fstp st(0)
fld dword ptr ds:[unk_858ee8]
loc_6a6976:
fstp dword ptr [ecx + 0Ch]
loc_6a6979:
mov ecx, dword ptr [esi + 8]
fld dword ptr [esp + 018h]
fadd dword ptr [ecx + edx*1 + 0Ch]
lea eax, [ecx + edx*1]
fstp dword ptr [eax + 8]
loc_6a698a:
movsx eax, word ptr [esi]
inc ebx
add edx, 014h
cmp ebx, eax
jl short loc_6a6930
loc_6a6995:
cmp word ptr [edi + 022h], 01B0h
jne near ptr loc_6a6ad4
xor edx, edx
xor eax, eax
jmp short loc_6a69b0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_6a69b0:
mov dword ptr [esp + 018h], 1
mov edi, 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6a69c0:
mov ecx, dword ptr [esi + 010h]
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858cc4]
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fxch st(1)
fld st(0)
fmul dword ptr [ecx + eax*1 + 020h]
fld st(1)
fmul dword ptr [ecx + eax*1 + 024h]
fld st(2)
fmul dword ptr [ecx + eax*1 + 028h]
fstp dword ptr [esp + 068h]
fld st(3)
fmul dword ptr [ecx + eax*1]
fld st(4)
fmul dword ptr [ecx + eax*1 + 4]
fstp dword ptr [esp + 04Ch]
fld st(4)
fmul dword ptr [ecx + eax*1 + 8]
lea ecx, [ecx + edx*1 + 080h]
fstp dword ptr [esp + 050h]
fadd st(0), st(2)
fstp dword ptr [esp + 024h]
mov ebx, dword ptr [esp + 024h]
fld dword ptr [esp + 04Ch]
mov dword ptr [ecx], ebx
fadd st(0), st(1)
fstp dword ptr [esp + 028h]
mov ebx, dword ptr [esp + 028h]
fstp st(0)
mov dword ptr [ecx + 4], ebx
fstp st(0)
fld dword ptr [esp + 050h]
fadd dword ptr [esp + 068h]
fstp dword ptr [esp + 02Ch]
mov ebx, dword ptr [esp + 02Ch]
fld st(0)
mov dword ptr [ecx + 8], ebx
mov ecx, dword ptr [esi + 010h]
fmul dword ptr [ecx + eax*1 + 030h]
fstp dword ptr [esp + 030h]
fld st(0)
fmul dword ptr [ecx + eax*1 + 034h]
fstp dword ptr [esp + 034h]
fmul dword ptr [ecx + eax*1 + 038h]
fstp dword ptr [esp + 038h]
fld st(0)
fmul dword ptr [ecx + eax*1 + 010h]
fstp dword ptr [esp + 054h]
fld st(0)
fmul dword ptr [ecx + eax*1 + 014h]
fstp dword ptr [esp + 058h]
fmul dword ptr [ecx + eax*1 + 018h]
lea ecx, [ecx + edx*1 + 090h]
fld dword ptr [esp + 054h]
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 03Ch]
mov ebx, dword ptr [esp + 03Ch]
fld dword ptr [esp + 058h]
mov dword ptr [ecx], ebx
fadd dword ptr [esp + 034h]
fstp dword ptr [esp + 040h]
mov ebx, dword ptr [esp + 040h]
fadd dword ptr [esp + 038h]
mov dword ptr [ecx + 4], ebx
fstp dword ptr [esp + 044h]
mov ebx, dword ptr [esp + 044h]
mov dword ptr [ecx + 8], ebx
mov ebx, dword ptr [esp + 018h]
add edx, 020h
inc ebx
dec edi
mov dword ptr [esp + 018h], ebx
jne near ptr loc_6a69c0
add eax, 040h
cmp eax, 080h
jl near ptr loc_6a69b0
loc_6a6ad4:
pop edi
pop esi
pop ebp
pop ebx
add esp, 05Ch
ret
db 090h,090h,090h,090h
.text ends
end
