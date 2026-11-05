.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZmlRK7CMatrixRK7CVector:near
extern sub_411590:near
extern sub_506ee0:near
extern sub_71b620:near
extern unk_858fd8:byte
public sub_71bc40
public loc_71bcde
public loc_71bce6
public loc_71bcfb
public loc_71bcff
public loc_71bd10
public loc_71bd2d
public loc_71bd35
public loc_71bd4a
public loc_71bd4e
public loc_71bd5f
public loc_71bd69
public loc_71bda0
public loc_71bdd0
public loc_71bdd2
public loc_71be09
public loc_71be5a
public loc_71be94
public loc_71be97
public loc_71bf8d
public loc_71bf96
public loc_71bf99
public loc_71c084
public loc_71c0a3
public loc_71c0bd
.text segment byte public use32 'CODE'
sub_71bc40:
sub esp, 068h
push esi
mov esi, dword ptr [esp + 070h]
mov eax, dword ptr [esi + 0140h]
test al, 020h
push edi
jne near ptr loc_71c0bd
or eax, 010h
mov dword ptr [esi + 0140h], eax
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx + 014h]
mov eax, dword ptr [edx + 02Ch]
test eax, eax
je near ptr loc_71c0a3
cmp word ptr [eax + 4], 2
jne near ptr loc_71c0a3
mov edi, dword ptr [eax + 014h]
lea eax, [esp + 040h]
push edi
push eax
call near ptr sub_411590
lea ecx, [edi + 6]
push ecx
lea edx, [esp + 058h]
push edx
call near ptr sub_411590
lea eax, [edi + 0Ch]
push eax
lea ecx, [esp + 06Ch]
push ecx
call near ptr sub_411590
add edi, 012h
lea edx, [esp + 07Ch]
push edi
push edx
call near ptr sub_411590
fld dword ptr [esp + 080h]
fcomp dword ptr [esp + 08Ch]
add esp, 020h
fnstsw ax
test ah, 5
jp short loc_71bcde
mov eax, dword ptr [esp + 060h]
mov dword ptr [esp + 074h], eax
jmp short loc_71bce6
loc_71bcde:
mov ecx, dword ptr [esp + 06Ch]
mov dword ptr [esp + 074h], ecx
loc_71bce6:
fld dword ptr [esp + 048h]
fcomp dword ptr [esp + 054h]
fnstsw ax
test ah, 5
jp short loc_71bcfb
fld dword ptr [esp + 048h]
jmp short loc_71bcff
loc_71bcfb:
fld dword ptr [esp + 054h]
loc_71bcff:
fcom dword ptr [esp + 074h]
fnstsw ax
test ah, 5
jnp short loc_71bd10
fstp st(0)
fld dword ptr [esp + 074h]
loc_71bd10:
fst dword ptr [esp + 074h]
fld dword ptr [esp + 060h]
fcomp dword ptr [esp + 06Ch]
fnstsw ax
test ah, 041h
jne short loc_71bd2d
mov edx, dword ptr [esp + 060h]
mov dword ptr [esp + 8], edx
jmp short loc_71bd35
loc_71bd2d:
mov eax, dword ptr [esp + 06Ch]
mov dword ptr [esp + 8], eax
loc_71bd35:
fld dword ptr [esp + 048h]
fcomp dword ptr [esp + 054h]
fnstsw ax
test ah, 041h
jne short loc_71bd4a
fld dword ptr [esp + 048h]
jmp short loc_71bd4e
loc_71bd4a:
fld dword ptr [esp + 054h]
loc_71bd4e:
fcom dword ptr [esp + 8]
fnstsw ax
test ah, 041h
jne short loc_71bd5f
fstp dword ptr [esp + 8]
jmp short loc_71bd69
loc_71bd5f:
mov ecx, dword ptr [esp + 8]
fstp st(0)
mov dword ptr [esp + 8], ecx
loc_71bd69:
fld dword ptr [esp + 04Ch]
mov edi, 1
fsub dword ptr [esp + 040h]
mov ecx, 2
fld dword ptr [esp + 050h]
lea edx, [esp + 058h]
fsub dword ptr [esp + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fstp dword ptr [esp + 0Ch]
jmp short loc_71bda0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_71bda0:
fld dword ptr [edx]
fsub dword ptr [esp + 040h]
fld dword ptr [edx + 4]
fsub dword ptr [esp + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcom dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_71bdd0
fstp dword ptr [esp + 0Ch]
mov edi, ecx
jmp short loc_71bdd2
loc_71bdd0:
fstp st(0)
loc_71bdd2:
inc ecx
add edx, 0Ch
cmp ecx, 3
jle short loc_71bda0
mov eax, dword ptr [esp + 044h]
fstp dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 040h]
mov dword ptr [esp + 038h], eax
mov eax, dword ptr [esi + 014h]
test eax, eax
mov dword ptr [esp + 034h], edx
jne short loc_71be09
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_71be09:
mov eax, dword ptr [esi + 014h]
lea edx, [esp + 034h]
push edx
push eax
lea ecx, [esp + 018h]
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [esp + 080h]
lea eax, [edi + edi*2]
shl eax, 2
fld dword ptr [esp + eax*1 + 04Ch]
add esp, 0Ch
fstp dword ptr [esp + 034h]
mov dword ptr [esp + 03Ch], edx
fld dword ptr [esp + eax*1 + 044h]
mov eax, dword ptr [esi + 014h]
test eax, eax
fstp dword ptr [esp + 038h]
jne short loc_71be5a
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_71be5a:
mov edx, dword ptr [esi + 014h]
lea ecx, [esp + 034h]
push ecx
push edx
lea eax, [esp + 024h]
push eax
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [esp + 084h]
fcomp dword ptr ds:[unk_858fd8]
add esp, 0Ch
fnstsw ax
test ah, 041h
mov eax, dword ptr [esi + 014h]
jne near ptr loc_71bf8d
test eax, eax
je short loc_71be94
add eax, 030h
jmp short loc_71be97
loc_71be94:
lea eax, [esi + 4]
loc_71be97:
push eax
push 07Eh
mov ecx, offset AudioEngine
call near ptr sub_506ee0
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 010h]
mov edx, dword ptr [esi + 0140h]
mov ecx, dword ptr [esp + 094h]
push 0
shr edx, 4
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 024h]
push 1
fsub dword ptr [esp + 01Ch]
push ecx
mov ecx, dword ptr [esp + 094h]
and edx, 0FFFFFF01h
push edx
mov edx, dword ptr [esp + 09Ch]
push 03DCCCCCDh
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 0B0h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 09Ch]
mov ecx, dword ptr [esp + 0A0h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 0B0h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 054h]
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 050h]
mov eax, dword ptr [esp + 058h]
fsub dword ptr [esp + 044h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 068h]
mov edx, dword ptr [esp + 068h]
fld dword ptr [esp + 040h]
fsub dword ptr [esp + 0ACh]
mov dword ptr [ecx + 8], edx
sub esp, 0Ch
mov eax, esp
mov dword ptr [esp + 078h], 0
fstp dword ptr [esp + 080h]
mov ecx, dword ptr [esp + 078h]
mov dword ptr [esp + 07Ch], 0
mov edx, dword ptr [esp + 07Ch]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 080h]
sub esp, 0Ch
mov dword ptr [eax + 4], edx
mov edx, esp
push 0
jmp near ptr loc_71c084
loc_71bf8d:
test eax, eax
je short loc_71bf96
add eax, 030h
jmp short loc_71bf99
loc_71bf96:
lea eax, [esi + 4]
loc_71bf99:
push eax
push 07Eh
mov ecx, offset AudioEngine
call near ptr sub_506ee0
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 010h]
mov edx, dword ptr [esi + 0140h]
mov ecx, dword ptr [esp + 094h]
push 0
shr edx, 4
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 024h]
push 1
fsub dword ptr [esp + 01Ch]
push ecx
mov ecx, dword ptr [esp + 094h]
and edx, 0FFFFFF01h
push edx
mov edx, dword ptr [esp + 09Ch]
push 03DCCCCCDh
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 0B0h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 09Ch]
mov ecx, dword ptr [esp + 0A0h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 0B0h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 060h]
fstp dword ptr [esp + 064h]
fld dword ptr [esp + 050h]
mov eax, dword ptr [esp + 064h]
fsub dword ptr [esp + 044h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 074h]
mov edx, dword ptr [esp + 074h]
fld dword ptr [esp + 040h]
fsub dword ptr [esp + 0ACh]
mov dword ptr [ecx + 8], edx
sub esp, 0Ch
mov eax, esp
mov dword ptr [esp + 06Ch], 0
fstp dword ptr [esp + 074h]
mov ecx, dword ptr [esp + 06Ch]
mov dword ptr [esp + 070h], 0
mov edx, dword ptr [esp + 070h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 074h]
sub esp, 0Ch
mov dword ptr [eax + 4], edx
mov edx, esp
push 1
loc_71c084:
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 064h]
mov ecx, dword ptr [esp + 068h]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 06Ch]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
call near ptr sub_71b620
add esp, 054h
loc_71c0a3:
mov ecx, dword ptr [esi + 0140h]
mov eax, dword ptr [esi + 01Ch]
or ecx, 020h
and eax, 0FFFFFF7Eh
mov dword ptr [esi + 0140h], ecx
mov dword ptr [esi + 01Ch], eax
loc_71c0bd:
pop edi
pop esi
add esp, 068h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
