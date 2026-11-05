.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ThePaths:byte
extern fOne:byte
extern fZero:byte
extern sub_42b470:near
extern sub_44fce0:near
extern unk_858c48:byte
extern unk_96f854:byte
extern unk_96fa94:byte
public _ZN8CCarCtrl21JoinCarWithRoadSystemEP8CVehicle
public loc_42f5f5
public loc_42f690
public loc_42f758
public loc_42f75a
public loc_42f7ad
public loc_42f836
public loc_42f83a
public loc_42f864
.text segment byte public use32 'CODE'
_ZN8CCarCtrl21JoinCarWithRoadSystemEP8CVehicle:
sub esp, 054h
push ebx
push ebp
mov ebx, 0FFFFh
push esi
mov esi, dword ptr [esp + 064h]
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
push edi
mov word ptr [esp + 010h], bx
mov word ptr [esi + 0398h], bx
mov word ptr [esi + 0390h], bx
mov word ptr [esi + 0394h], bx
mov word ptr [esi + 03A4h], bx
mov word ptr [esi + 03A8h], bx
mov word ptr [esi + 03A6h], bx
mov word ptr [esi + 0418h], 0
lea eax, [ecx + 030h]
jne short loc_42f5f5
lea eax, [esi + 4]
loc_42f5f5:
mov edx, dword ptr [ecx + 014h]
mov ecx, dword ptr [ecx + 010h]
push edx
push ecx
mov ecx, dword ptr [eax]
push 0
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
lea ecx, [esp + 080h]
push ecx
mov ecx, offset ThePaths
mov dword ptr [edx + 8], eax
call near ptr sub_44fce0
mov ebp, dword ptr [eax]
cmp bp, bx
mov dword ptr [esp + 068h], ebp
je near ptr loc_42f864
movzx eax, bp
shl eax, 2
mov ecx, dword ptr [eax + unk_96f854]
test ecx, ecx
je near ptr loc_42f864
mov edx, ebp
shr edx, 010h
imul edx, edx, 01Ch
add ecx, edx
mov dl, byte ptr [ecx + 018h]
and dl, 0Fh
movzx dx, dl
test dx, dx
mov dword ptr [esp + 068h], 0497423FEh
mov word ptr [esp + 010h], bx
jle near ptr loc_42f864
movsx edi, word ptr [ecx + 010h]
mov eax, dword ptr [eax + unk_96fa94]
movzx edx, dx
lea edi, [eax + edi*4]
mov dword ptr [esp + 014h], edx
jmp short loc_42f690
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_42f690:
mov edx, dword ptr [edi]
movzx eax, dx
mov eax, dword ptr [eax*4 + unk_96f854]
test eax, eax
mov dword ptr [esp + 018h], edx
je near ptr loc_42f75a
mov ebx, edx
shr ebx, 010h
imul ebx, ebx, 01Ch
add eax, ebx
movsx ebx, word ptr [eax + 8]
movsx eax, word ptr [eax + 0Ah]
mov dword ptr [esp + 018h], ebx
movsx ebx, word ptr [ecx + 8]
fild dword ptr [esp + 018h]
mov dword ptr [esp + 018h], ebx
fmul dword ptr ds:[unk_858c48]
mov ebx, 0FFFFh
fst dword ptr [esp + 028h]
fild dword ptr [esp + 018h]
mov dword ptr [esp + 018h], eax
movsx eax, word ptr [ecx + 0Ah]
fmul dword ptr ds:[unk_858c48]
fst dword ptr [esp + 034h]
fxch st(1)
fstp dword ptr [esp + 01Ch]
fild dword ptr [esp + 018h]
mov dword ptr [esp + 018h], eax
fmul dword ptr ds:[unk_858c48]
fst dword ptr [esp + 050h]
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c48]
fst dword ptr [esp + 05Ch]
fxch st(1)
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 01Ch]
fsubrp st(2), st(0)
fld dword ptr [esp + 028h]
fsub dword ptr [esp + 034h]
fmulp st(2), st(0)
fld dword ptr [esp + 044h]
fsub st(0), st(1)
fld dword ptr [esp + 050h]
fsub dword ptr [esp + 05Ch]
fmulp st(1), st(0)
faddp st(2), st(0)
fxch st(1)
fsqrt
fstp st(1)
fcom dword ptr [esp + 068h]
fnstsw ax
test ah, 5
jp short loc_42f758
fstp dword ptr [esp + 068h]
mov dword ptr [esp + 010h], edx
jmp short loc_42f75a
loc_42f758:
fstp st(0)
loc_42f75a:
mov eax, dword ptr [esp + 014h]
add edi, 4
dec eax
mov dword ptr [esp + 014h], eax
jne near ptr loc_42f690
mov dx, word ptr [esp + 010h]
cmp dx, bx
je near ptr loc_42f864
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 010h]
mov eax, dword ptr [eax + 014h]
fcom dword ptr ds:[fZero]
mov dword ptr [esp + 068h], eax
fnstsw ax
test ah, 044h
jp short loc_42f7ad
fld dword ptr [esp + 068h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_42f7ad
fstp st(0)
fld dword ptr ds:[fOne]
loc_42f7ad:
movsx eax, word ptr [ecx + 8]
movsx ecx, word ptr [ecx + 0Ah]
mov dword ptr [esp + 018h], eax
movzx eax, word ptr [esp + 012h]
fild dword ptr [esp + 018h]
imul eax, eax, 01Ch
fmul dword ptr ds:[unk_858c48]
movzx edx, dx
mov edx, dword ptr [edx*4 + unk_96f854]
add eax, edx
movsx edx, word ptr [eax + 8]
mov dword ptr [esp + 018h], edx
movsx edx, word ptr [eax + 0Ah]
fild dword ptr [esp + 018h]
mov dword ptr [esp + 018h], ecx
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 018h]
mov dword ptr [esp + 018h], edx
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c48]
fxch st(3)
fsub st(0), st(2)
fmul st(0), st(4)
fxch st(1)
fsub st(0), st(3)
fmul dword ptr [esp + 068h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fstp st(1)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_42f836
mov eax, dword ptr [esp + 010h]
mov ecx, ebp
mov ebp, eax
jmp short loc_42f83a
loc_42f836:
mov ecx, dword ptr [esp + 010h]
loc_42f83a:
push esi
mov word ptr [esi + 0398h], bx
mov dword ptr [esi + 0390h], ecx
mov dword ptr [esi + 0394h], ebp
call near ptr sub_42b470
add esp, 4
mov byte ptr [esi + 03B7h], 0
mov byte ptr [esi + 03B8h], 0
loc_42f864:
pop edi
pop esi
pop ebp
pop ebx
add esp, 054h
ret
db 090h,090h,090h,090h
.text ends
end
