.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern aInvalidCombina:byte
extern fOne:byte
extern unk_c979bc:byte
public _Z32RwMatrixRotateOneMinusCosineSineP11RwMatrixTagPK5RwV3dff15RwOpCombineType
public loc_7f1e8b
public loc_7f1ed6
public loc_7f1f00
public loc_7f1f08
public loc_7f1f51
public loc_7f1f7d
public loc_7f1f83
public loc_7f1faf
.text segment byte public use32 'CODE'
_Z32RwMatrixRotateOneMinusCosineSineP11RwMatrixTagPK5RwV3dff15RwOpCombineType:
sub esp, 0A4h
mov eax, dword ptr [esp + 0ACh]
push ebx
push esi
push edi
fld dword ptr [eax]
fld st(0)
fmulp st(1), st(0)
fsubr dword ptr ds:[fOne]
fld dword ptr [eax + 4]
fld st(0)
fmulp st(1), st(0)
fsubr dword ptr ds:[fOne]
fld dword ptr [eax + 8]
fld st(0)
fmul st(0), st(1)
fsubr dword ptr ds:[fOne]
fstp dword ptr [esp + 02Ch]
fstp st(0)
fxch st(1)
fmul dword ptr [esp + 0BCh]
fstp dword ptr [esp + 024h]
fmul dword ptr [esp + 0BCh]
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 0BCh]
fld dword ptr [eax + 4]
fmul dword ptr [eax + 8]
fld dword ptr [eax + 8]
fmul dword ptr [eax]
fld dword ptr [eax + 4]
fmul dword ptr [eax]
fstp dword ptr [esp + 020h]
fxch st(1)
fmul dword ptr [esp + 0BCh]
fstp dword ptr [esp + 018h]
fmul dword ptr [esp + 0BCh]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 0BCh]
fld dword ptr [esp + 0C0h]
fmul dword ptr [eax]
fstp dword ptr [esp + 0Ch]
fld dword ptr [eax + 4]
fmul dword ptr [esp + 0C0h]
fstp dword ptr [esp + 010h]
fld dword ptr [eax + 8]
fmul dword ptr [esp + 0C0h]
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 024h]
fstp dword ptr [esp + 030h]
fld st(0)
fadd st(0), st(2)
fstp dword ptr [esp + 034h]
fld st(2)
fsub dword ptr [esp + 010h]
mov eax, dword ptr [esp + 0C4h]
mov dword ptr [esp + 060h], 0
sub eax, 0
mov dword ptr [esp + 064h], 0
fstp dword ptr [esp + 038h]
fxch st(1)
fsub st(0), st(1)
mov dword ptr [esp + 068h], 0
mov dword ptr [esp + 03Ch], 3
fstp dword ptr [esp + 040h]
fstp st(0)
fld dword ptr ds:[fOne]
fsub st(0), st(3)
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 0Ch]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 010h]
fadd st(0), st(1)
fstp dword ptr [esp + 050h]
fstp st(0)
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 0Ch]
fstp dword ptr [esp + 054h]
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fstp dword ptr [esp + 058h]
fstp st(0)
fstp st(0)
je near ptr loc_7f1faf
dec eax
je near ptr loc_7f1f08
dec eax
je short loc_7f1e8b
push offset aInvalidCombina
push 080000003h
mov dword ptr [esp + 014h], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 018h], eax
lea eax, [esp + 014h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebx
add esp, 0A4h
ret
loc_7f1e8b:
mov ecx, dword ptr ds:[unk_c979bc]
mov edx, dword ptr ds:[_RwEngineInstance]
mov ebx, dword ptr [esp + 0B4h]
mov eax, dword ptr [ecx + edx*1 + 4]
mov esi, dword ptr [ebx + 0Ch]
and eax, 020000h
db 085h,0C6h ; test esi, eax
je short loc_7f1ed6
mov ecx, 010h
lea esi, [esp + 030h]
lea edi, [esp + 070h]
mov eax, ebx
rep movsd
lea esi, [esp + 070h]
mov edi, ebx
mov ecx, 010h
rep movsd
pop edi
pop esi
pop ebx
add esp, 0A4h
ret
loc_7f1ed6:
test al, 3
je short loc_7f1f00
mov ecx, 010h
mov esi, ebx
lea edi, [esp + 070h]
mov eax, ebx
rep movsd
lea esi, [esp + 070h]
mov edi, ebx
mov ecx, 010h
rep movsd
pop edi
pop esi
pop ebx
add esp, 0A4h
ret
loc_7f1f00:
lea eax, [esp + 030h]
push eax
push ebx
jmp short loc_7f1f83
loc_7f1f08:
mov ecx, dword ptr ds:[unk_c979bc]
mov edx, dword ptr ds:[_RwEngineInstance]
mov ebx, dword ptr [esp + 0B4h]
mov eax, dword ptr [ecx + edx*1 + 4]
mov esi, dword ptr [ebx + 0Ch]
and eax, 020000h
test al, 3
je short loc_7f1f51
mov ecx, 010h
mov esi, ebx
lea edi, [esp + 070h]
mov eax, ebx
rep movsd
lea esi, [esp + 070h]
mov edi, ebx
mov ecx, 010h
rep movsd
pop edi
pop esi
pop ebx
add esp, 0A4h
ret
loc_7f1f51:
db 085h,0C6h ; test esi, eax
je short loc_7f1f7d
mov ecx, 010h
lea esi, [esp + 030h]
lea edi, [esp + 070h]
mov eax, ebx
rep movsd
lea esi, [esp + 070h]
mov edi, ebx
mov ecx, 010h
rep movsd
pop edi
pop esi
pop ebx
add esp, 0A4h
ret
loc_7f1f7d:
lea eax, [esp + 030h]
push ebx
push eax
loc_7f1f83:
lea eax, [esp + 078h]
push eax
call dword ptr [ecx + edx*1 + 8]
add esp, 0Ch
and esi, 3
mov dword ptr [esp + 07Ch], esi
lea esi, [esp + 070h]
mov edi, ebx
mov ecx, 010h
rep movsd
pop edi
mov eax, ebx
pop esi
pop ebx
add esp, 0A4h
ret
loc_7f1faf:
mov eax, dword ptr [esp + 0B4h]
lea esi, [esp + 030h]
mov edi, eax
mov ecx, 010h
rep movsd
pop edi
pop esi
pop ebx
add esp, 0A4h
ret
db 090h,090h,090h
.text ends
end
