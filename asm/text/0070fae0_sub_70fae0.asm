.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15TransformPointsP5RwV3diRK7CMatrixPKS_:near
extern _Z6InvertRK7CMatrixRS_:near
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN5CBike19CalculateLeanMatrixEv:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CMatrixD2Ev:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _eh_handler_70fae0:near
extern fZero:byte
extern pointIn:byte
extern pointOut:byte
extern sub_40f640:near
extern sub_70fa70:near
extern unk_8d5244:byte
extern unk_8d5248:byte
extern unk_8d524c:byte
extern unk_c6a170:byte
public sub_70fae0
public loc_70fb20
public loc_70fb2a
public loc_70fb32
public loc_70fb4f
public loc_70fb56
public loc_70fb6e
public loc_70fb9a
public loc_70fcd0
public loc_70fd01
public loc_70fd25
public loc_70fd30
public loc_70ffa4
public loc_7100db
public loc_7100ff
public loc_710153
public loc_710160
public loc_7102d8
public loc_7102f2
.text segment byte public use32 'CODE'
sub_70fae0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_70fae0
push eax
mov dword ptr fs:[0], esp
sub esp, 0148h
push ebx
push esi
mov esi, dword ptr [esp + 0160h]
push edi
mov edi, dword ptr [esi]
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 2
jne short loc_70fb2a
mov eax, dword ptr [edi + 0594h]
cmp eax, 4
je short loc_70fb20
cmp eax, 3
jne short loc_70fb2a
loc_70fb20:
mov dword ptr [esp + 018h], 042200000h
jmp short loc_70fb32
loc_70fb2a:
mov dword ptr [esp + 018h], 040A00000h
loc_70fb32:
mov ecx, edi
call near ptr _ZN7CEntity11GetColModelEv
mov eax, dword ptr [eax + 02Ch]
xor ebx, ebx
cmp eax, ebx
mov dword ptr [esp + 064h], eax
je short loc_70fb4f
movsx ecx, word ptr [esi + 4]
cmp dword ptr [eax + 020h], ecx
je short loc_70fb56
loc_70fb4f:
xor al, al
jmp near ptr loc_7102f2
loc_70fb56:
cmp dword ptr [edi + 014h], ebx
jne short loc_70fb6e
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [edi + 014h]
push edx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_70fb6e:
mov cl, byte ptr [edi + 036h]
mov eax, dword ptr [edi + 014h]
and cl, 7
cmp cl, 2
mov dword ptr [esp + 010h], eax
jne short loc_70fb9a
cmp dword ptr [edi + 0590h], 9
jne short loc_70fb9a
mov ecx, edi
call near ptr _ZN5CBike19CalculateLeanMatrixEv
add edi, 05CCh
mov dword ptr [esp + 010h], edi
loc_70fb9a:
push ebp
mov dword ptr [esp + 0150h], ebx
mov dword ptr [esp + 0154h], ebx
mov eax, dword ptr [esp + 014h]
lea edx, [esp + 0110h]
push edx
push eax
mov dword ptr [esp + 0168h], ebx
call near ptr _Z6InvertRK7CMatrixRS_
mov ecx, dword ptr ds:[unk_8d5248]
mov edx, dword ptr ds:[unk_8d524c]
mov eax, dword ptr ds:[unk_8d5244]
mov dword ptr [esp + 038h], ecx
mov dword ptr [esp + 050h], ecx
lea ecx, [esp + 040h]
mov dword ptr [esp + 03Ch], edx
mov dword ptr [esp + 054h], edx
push ecx
lea edx, [esp + 011Ch]
mov dword ptr [esp + 038h], eax
mov dword ptr [esp + 050h], eax
push edx
lea eax, [esp + 0D8h]
push eax
mov dword ptr [esp + 04Ch], 0
mov dword ptr [esp + 050h], 0
mov dword ptr [esp + 054h], 0
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 04Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 050h], edx
mov eax, dword ptr [eax + 8]
lea ecx, [esp + 058h]
push ecx
lea edx, [esp + 0128h]
mov dword ptr [esp + 058h], eax
push edx
lea eax, [esp + 0E4h]
push eax
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov ebp, dword ptr ds:[unk_c6a170]
mov dword ptr [esp + 064h], ecx
mov edx, dword ptr [eax + 4]
movsx ecx, word ptr [esi + 4]
mov dword ptr [esp + 068h], edx
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [esp + 088h]
mov dword ptr [esp + 06Ch], eax
mov dword ptr [esi + 0Ch], ebx
fld dword ptr [esp + 06Ch]
mov eax, dword ptr [edx + 024h]
fsub dword ptr [esp + 060h]
mov edi, dword ptr ds:[pointIn]
add esp, 020h
test eax, eax
fstp dword ptr [esp + 06Ch]
mov dword ptr [esp + 050h], ebx
fld dword ptr [esp + 048h]
mov ebx, dword ptr ds:[pointOut]
fsub dword ptr [esp + 03Ch]
mov dword ptr [esp + 028h], ecx
mov dword ptr [esp + 054h], ebp
mov dword ptr [esp + 070h], edi
fstp dword ptr [esp + 058h]
mov dword ptr [esp + 010h], eax
fld dword ptr [esp + 044h]
mov dword ptr [esp + 018h], 0
fsub dword ptr [esp + 038h]
fstp dword ptr [esp + 0F8h]
jle short loc_70fd01
mov dword ptr [esp + 020h], edi
loc_70fcd0:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 020h]
push eax
push ecx
mov ecx, dword ptr [esp + 070h]
call near ptr sub_40f640
mov eax, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 010h]
inc eax
add edx, 0Ch
cmp eax, ecx
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 020h], edx
jl short loc_70fcd0
mov eax, ecx
loc_70fd01:
mov edx, dword ptr [esp + 014h]
push edi
push edx
push eax
push ebx
call near ptr _Z15TransformPointsP5RwV3diRK7CMatrixPKS_
mov ecx, dword ptr [esp + 038h]
xor eax, eax
add esp, 010h
test ecx, ecx
mov dword ptr [esp + 024h], eax
jle near ptr loc_7100ff
jmp short loc_70fd30
loc_70fd25:
mov edi, dword ptr [esp + 070h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_70fd30:
mov ecx, dword ptr [esp + 068h]
mov edx, dword ptr [ecx + 02Ch]
lea eax, [edx + eax*8]
xor ecx, ecx
mov cx, word ptr [eax]
xor edx, edx
mov dx, word ptr [eax + 2]
mov ax, word ptr [eax + 4]
mov word ptr [esp + 014h], ax
movzx eax, cx
mov dword ptr [esp + 018h], ecx
lea eax, [eax + eax*2]
shl eax, 2
lea ecx, [eax + edi*1]
mov ebp, dword ptr [ecx]
mov dword ptr [esp + 074h], ebp
mov ebp, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 07Ch], ecx
movzx ecx, dx
mov dword ptr [esp + 020h], edx
lea ecx, [ecx + ecx*2]
shl ecx, 2
lea edx, [ecx + edi*1]
mov dword ptr [esp + 078h], ebp
mov ebp, dword ptr [edx]
mov dword ptr [esp + 080h], ebp
mov ebp, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 088h], edx
movzx edx, word ptr [esp + 014h]
fld dword ptr [esp + 088h]
fsub dword ptr [esp + 07Ch]
lea edx, [edx + edx*2]
shl edx, 2
add edi, edx
mov dword ptr [esp + 084h], ebp
mov ebp, dword ptr [edi]
fld dword ptr [esp + 084h]
mov dword ptr [esp + 08Ch], ebp
fsub dword ptr [esp + 078h]
mov ebp, dword ptr [edi + 4]
mov edi, dword ptr [edi + 8]
fld dword ptr [esp + 080h]
fsub dword ptr [esp + 074h]
mov dword ptr [esp + 094h], edi
add eax, ebx
fld dword ptr [esp + 094h]
mov edi, dword ptr [eax]
fsub dword ptr [esp + 07Ch]
mov dword ptr [esp + 090h], ebp
mov dword ptr [esp + 0A4h], edi
fld dword ptr [esp + 090h]
mov edi, dword ptr [eax + 4]
fsub dword ptr [esp + 078h]
mov eax, dword ptr [eax + 8]
add ecx, ebx
mov dword ptr [esp + 0ACh], eax
mov eax, dword ptr [ecx]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 08Ch]
mov dword ptr [esp + 0B0h], eax
fsub dword ptr [esp + 074h]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
add edx, ebx
fstp dword ptr [esp + 0ECh]
mov dword ptr [esp + 0B4h], eax
mov eax, dword ptr [edx]
fld st(0)
mov dword ptr [esp + 0B8h], ecx
mov ecx, dword ptr [edx + 4]
fmul st(0), st(3)
fld dword ptr [esp + 010h]
mov edx, dword ptr [edx + 8]
fmul st(0), st(5)
mov dword ptr [esp + 0A8h], edi
mov dword ptr [esp + 0BCh], eax
mov dword ptr [esp + 0C0h], ecx
mov dword ptr [esp + 0C4h], edx
fsubp st(1), st(0)
fstp dword ptr [esp + 0D4h]
fld dword ptr [esp + 0ECh]
fmul st(0), st(4)
fxch st(1)
fmul st(0), st(2)
fsubp st(1), st(0)
fstp dword ptr [esp + 0D8h]
fld dword ptr [esp + 010h]
fmul st(0), st(1)
fld dword ptr [esp + 0ECh]
fmul st(0), st(3)
fsubp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 06Ch]
fmul st(0), st(1)
fld dword ptr [esp + 0D8h]
fmul dword ptr [esp + 058h]
faddp st(1), st(0)
fld dword ptr [esp + 0D4h]
fmul dword ptr [esp + 0F8h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
fstp st(0)
test ah, 1
jne near ptr loc_70ffa4
mov eax, dword ptr [esp + 020h]
mov ebp, dword ptr [esp + 054h]
mov edi, dword ptr [esp + 018h]
push eax
lea edx, [esp + 054h]
mov ecx, ebp
call near ptr sub_70fa70
mov ecx, dword ptr [esp + 018h]
mov edi, dword ptr [esp + 024h]
push ecx
lea edx, [esp + 058h]
mov ecx, ebp
call near ptr sub_70fa70
mov edx, dword ptr [esp + 020h]
mov edi, dword ptr [esp + 01Ch]
push edx
lea edx, [esp + 05Ch]
call near ptr sub_70fa70
mov eax, dword ptr [esi + 0Ch]
mov edx, dword ptr [esi + 8]
lea ecx, [eax + 3]
add esp, 0Ch
cmp ecx, edx
jge near ptr loc_7100ff
lea edx, [eax + eax*2]
mov eax, dword ptr [esi + 010h]
lea eax, [eax + edx*4]
mov edx, dword ptr [esp + 0A4h]
mov ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 0A8h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 0ACh]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 0BCh]
add eax, 0Ch
mov ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 0C0h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 0C4h]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 0B0h]
mov edx, dword ptr [esp + 0B4h]
add eax, 0Ch
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 0B8h]
jmp near ptr loc_7100db
loc_70ffa4:
fld dword ptr [esp + 034h]
mov eax, dword ptr [esi + 0Ch]
fmul dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 054h]
lea ecx, [eax + 3]
fst dword ptr [esp + 010h]
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 01Ch]
fst dword ptr [esp + 014h]
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 01Ch]
fst dword ptr [esp + 018h]
fst dword ptr [esp + 0104h]
mov edx, dword ptr [esp + 018h]
fld dword ptr [esp + 0ACh]
mov dword ptr [esp + 0C8h], edx
fadd dword ptr [esp + 010h]
mov edx, dword ptr [esi + 8]
cmp ecx, edx
fld dword ptr [esp + 0A8h]
fadd dword ptr [esp + 014h]
fld dword ptr [esp + 0104h]
fadd dword ptr [esp + 0A4h]
fstp dword ptr [esp + 038h]
fstp dword ptr [esp + 03Ch]
fstp dword ptr [esp + 040h]
fld st(2)
fld st(2)
fstp dword ptr [esp + 010h]
fxch st(1)
fstp dword ptr [esp + 0E0h]
fadd dword ptr [esp + 0B8h]
fld dword ptr [esp + 0B4h]
fadd dword ptr [esp + 010h]
fld dword ptr [esp + 0B0h]
fadd dword ptr [esp + 0E0h]
fstp dword ptr [esp + 05Ch]
fstp dword ptr [esp + 060h]
fstp dword ptr [esp + 064h]
fxch st(1)
fstp dword ptr [esp + 010h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 0C4h]
fadd dword ptr [esp + 010h]
fld dword ptr [esp + 0C0h]
fadd dword ptr [esp + 014h]
fld dword ptr [esp + 0BCh]
fadd dword ptr [esp + 0C8h]
fstp dword ptr [esp + 044h]
fstp dword ptr [esp + 048h]
fstp dword ptr [esp + 04Ch]
jge short loc_7100ff
lea edx, [eax + eax*2]
mov eax, dword ptr [esi + 010h]
lea eax, [eax + edx*4]
mov edx, dword ptr [esp + 038h]
mov ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 03Ch]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 040h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 044h]
add eax, 0Ch
mov ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 048h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 04Ch]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 05Ch]
mov edx, dword ptr [esp + 060h]
add eax, 0Ch
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 064h]
loc_7100db:
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [esp + 028h]
add eax, 3
mov dword ptr [esi + 0Ch], eax
mov eax, dword ptr [esp + 024h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 024h], eax
jl near ptr loc_70fd25
loc_7100ff:
movzx eax, word ptr [esp + 050h]
xor ecx, ecx
test eax, eax
mov dword ptr [esp + 010h], eax
jle near ptr loc_7102d8
fld dword ptr [esp + 034h]
fmul dword ptr [esp + 01Ch]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 030h]
mov edx, dword ptr [esp + 028h]
fmul dword ptr [esp + 01Ch]
mov dword ptr [esp + 06Ch], edx
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 024h]
fmul dword ptr [esp + 01Ch]
mov dword ptr [esp + 070h], eax
fstp dword ptr [esp + 018h]
mov edx, dword ptr [esp + 018h]
mov dword ptr [esp + 0E0h], edx
jmp short loc_710160
loc_710153:
mov ebp, dword ptr [esp + 054h]
jmp short loc_710160
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_710160:
mov ax, word ptr [ebp + ecx*4]
fld dword ptr [esp + 028h]
mov bp, word ptr [ebp + ecx*4 + 2]
movzx eax, ax
lea eax, [eax + eax*2]
lea edx, [ebx + eax*4]
mov edi, dword ptr [edx]
mov eax, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 078h], eax
movzx eax, bp
lea eax, [eax + eax*2]
mov dword ptr [esp + 07Ch], edx
lea edx, [ebx + eax*4]
fadd dword ptr [esp + 07Ch]
mov eax, edx
mov edx, dword ptr [eax]
fld dword ptr [esp + 078h]
mov ebp, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 088h], eax
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 058h], eax
mov eax, dword ptr [esp + 018h]
mov dword ptr [esp + 0C8h], eax
fadd dword ptr [esp + 058h]
mov eax, dword ptr [esi + 0Ch]
fld dword ptr [esp + 0C8h]
mov dword ptr [esp + 074h], edi
mov dword ptr [esp + 084h], ebp
fadd dword ptr [esp + 074h]
mov dword ptr [esp + 080h], edx
lea ebp, [eax + 6]
cmp ebp, dword ptr [esi + 8]
fstp dword ptr [esp + 02Ch]
fstp dword ptr [esp + 030h]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 088h]
fadd dword ptr [esp + 06Ch]
fld dword ptr [esp + 084h]
fadd dword ptr [esp + 070h]
fld dword ptr [esp + 080h]
fadd dword ptr [esp + 0E0h]
fstp dword ptr [esp + 05Ch]
fstp dword ptr [esp + 060h]
fstp dword ptr [esp + 064h]
jge near ptr loc_7102d8
mov ebp, dword ptr [esi + 010h]
lea eax, [eax + eax*2]
lea eax, [ebp + eax*4]
mov ebp, eax
mov dword ptr [ebp], edi
mov edi, dword ptr [esp + 078h]
mov dword ptr [ebp + 4], edi
mov edi, dword ptr [esp + 07Ch]
mov dword ptr [ebp + 8], edi
mov ebp, dword ptr [esp + 084h]
add eax, 0Ch
mov edi, eax
mov dword ptr [edi], edx
mov dword ptr [edi + 4], ebp
mov ebp, dword ptr [esp + 088h]
mov dword ptr [edi + 8], ebp
mov edi, dword ptr [esp + 02Ch]
add eax, 0Ch
mov ebp, eax
mov dword ptr [ebp], edi
mov edi, dword ptr [esp + 030h]
mov dword ptr [ebp + 4], edi
mov edi, dword ptr [esp + 034h]
mov dword ptr [ebp + 8], edi
add eax, 0Ch
mov ebp, eax
mov dword ptr [ebp], edx
mov edx, dword ptr [esp + 084h]
mov dword ptr [ebp + 4], edx
mov edx, dword ptr [esp + 088h]
mov dword ptr [ebp + 8], edx
mov ebp, dword ptr [esp + 05Ch]
add eax, 0Ch
mov edx, eax
mov dword ptr [edx], ebp
mov ebp, dword ptr [esp + 060h]
mov dword ptr [edx + 4], ebp
mov ebp, dword ptr [esp + 064h]
mov dword ptr [edx + 8], ebp
mov edx, dword ptr [esp + 02Ch]
add eax, 0Ch
mov dword ptr [eax], edx
mov edx, dword ptr [esp + 030h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], edi
mov edi, dword ptr [esi + 0Ch]
mov eax, dword ptr [esp + 010h]
add edi, 6
inc ecx
cmp ecx, eax
mov dword ptr [esi + 0Ch], edi
jl near ptr loc_710153
loc_7102d8:
lea ecx, [esp + 0110h]
mov dword ptr [esp + 0160h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov al, 1
pop ebp
loc_7102f2:
mov ecx, dword ptr [esp + 0154h]
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 0154h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
