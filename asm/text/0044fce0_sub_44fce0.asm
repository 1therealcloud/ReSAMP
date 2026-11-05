.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern unk_858b3c:byte
extern unk_858c48:byte
public sub_44fce0
public loc_44fd28
public loc_44fd30
public loc_44fd60
public loc_44fd85
public loc_44fd89
public loc_44fda0
public loc_44fe65
public loc_44fe6d
public loc_44fea2
public loc_44fea4
public loc_44feb0
.text segment byte public use32 'CODE'
sub_44fce0:
fld dword ptr [esp + 018h]
sub esp, 01Ch
fmul dword ptr [esp + 034h]
fld dword ptr [esp + 038h]
fmul dword ptr [esp + 038h]
faddp st(1), st(0)
fsqrt
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_44fd28
fld dword ptr ds:[fOne]
fdiv st(0), st(1)
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fstp st(0)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [esp + 034h]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [esp + 038h]
fstp dword ptr [esp + 038h]
jmp short loc_44fd30
loc_44fd28:
fstp st(0)
fld dword ptr ds:[fOne]
loc_44fd30:
push ebx
push ebp
mov ebp, dword ptr [esp + 038h]
push esi
mov esi, dword ptr [esp + 03Ch]
push edi
mov word ptr [esp + 018h], 0FFFFh
mov dword ptr [esp + 014h], 0461C4000h
xor ebx, ebx
lea edi, [ecx + 010C4h]
jmp short loc_44fd60
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_44fd60:
mov edx, dword ptr [edi - 08C0h]
test edx, edx
je near ptr loc_44feb0
movzx eax, byte ptr [esp + 040h]
sub eax, 0
je short loc_44fd85
dec eax
jne short loc_44fd89
mov ebp, dword ptr [edi]
mov esi, dword ptr [edi - 0120h]
jmp short loc_44fd89
loc_44fd85:
mov esi, dword ptr [edi]
xor ebp, ebp
loc_44fd89:
cmp ebp, esi
mov ecx, ebp
jge near ptr loc_44feb0
mov eax, ebp
imul eax, eax, 01Ch
lea edx, [eax + edx*1 + 8]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_44fda0:
movsx eax, word ptr [edx]
mov dword ptr [esp + 044h], eax
movsx eax, word ptr [edx + 2]
fild dword ptr [esp + 044h]
mov dword ptr [esp + 044h], eax
movsx eax, word ptr [edx + 4]
fmul dword ptr ds:[unk_858c48]
fst dword ptr [esp + 020h]
fild dword ptr [esp + 044h]
mov dword ptr [esp + 044h], eax
fmul dword ptr ds:[unk_858c48]
fst dword ptr [esp + 010h]
fild dword ptr [esp + 044h]
fmul dword ptr ds:[unk_858c48]
fsub dword ptr [esp + 03Ch]
fabs
fmul dword ptr ds:[unk_858b3c]
fxch st(1)
fsub dword ptr [esp + 038h]
fabs
fxch st(1)
fxch st(1)
faddp st(1), st(0)
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 034h]
fabs
fst dword ptr [esp + 044h]
faddp st(1), st(0)
fst dword ptr [esp + 01Ch]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp near ptr loc_44fea2
fsub dword ptr [esp + 034h]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 038h]
fld st(0)
fmul st(0), st(1)
fld dword ptr [esp + 044h]
fmul dword ptr [esp + 044h]
faddp st(1), st(0)
fsqrt
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_44fe65
fld dword ptr ds:[fOne]
fdiv st(0), st(1)
fstp dword ptr [esp + 010h]
fstp st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 044h]
fld dword ptr [esp + 010h]
fmulp st(2), st(0)
jmp short loc_44fe6d
loc_44fe65:
fstp st(0)
fld dword ptr ds:[fOne]
loc_44fe6d:
fmul st(0), st(2)
fxch st(1)
fmul dword ptr [esp + 048h]
faddp st(1), st(0)
fsub dword ptr ds:[fOne]
fmul dword ptr ds:[g_blendDist_]
fsubr dword ptr [esp + 01Ch]
fcom dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_44fea2
fstp dword ptr [esp + 014h]
mov word ptr [esp + 018h], bx
mov word ptr [esp + 01Ah], cx
jmp short loc_44fea4
loc_44fea2:
fstp st(0)
loc_44fea4:
inc ecx
add edx, 01Ch
cmp ecx, esi
jl near ptr loc_44fda0
loc_44feb0:
inc ebx
add edi, 4
cmp ebx, 048h
jl near ptr loc_44fd60
mov eax, dword ptr [esp + 030h]
fstp st(0)
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
pop ebp
mov dword ptr [eax], ecx
pop ebx
add esp, 01Ch
ret 01Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
