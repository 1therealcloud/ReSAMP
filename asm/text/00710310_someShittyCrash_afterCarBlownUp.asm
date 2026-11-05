.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15TransformPointsP5RwV3diRK7CMatrixPKS_:near
extern _Z6InvertRK7CMatrixRS_:near
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CMatrixD2Ev:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _eh_handler_710310:near
extern fZero:byte
extern pointIn:byte
extern pointOut:byte
extern sub_40f640:near
extern sub_70fa70:near
extern unk_858b34:byte
extern unk_8d5244:byte
extern unk_8d5248:byte
extern unk_8d524c:byte
extern unk_c6a170:byte
public someShittyCrash_afterCarBlownUp
public loc_710354
public loc_71035b
public loc_710373
public loc_7104b0
public loc_7104e1
public loc_710505
public loc_710510
public loc_71077e
public loc_7108bb
public loc_7108df
public loc_710939
public loc_710940
public loc_710ab2
public loc_710acc
.text segment byte public use32 'CODE'
someShittyCrash_afterCarBlownUp:
push -1
push offset _eh_handler_710310
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0144h
push ebx
push esi
mov esi, dword ptr [esp + 015Ch]
mov ebx, dword ptr [esi]
push edi
mov ecx, ebx
call near ptr _ZN7CEntity11GetColModelEv
mov eax, dword ptr [eax + 02Ch]
xor edi, edi
cmp eax, edi
mov dword ptr [esp + 050h], eax
je short loc_710354
movsx ecx, word ptr [esi + 4]
cmp dword ptr [eax + 020h], ecx
je short loc_71035b
loc_710354:
xor al, al
jmp near ptr loc_710acc
loc_71035b:
cmp dword ptr [ebx + 014h], edi
jne short loc_710373
mov ecx, ebx
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [ebx + 014h]
push edx
lea ecx, [ebx + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_710373:
mov eax, dword ptr [ebx + 014h]
push ebp
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 014Ch], edi
mov dword ptr [esp + 0150h], edi
lea ecx, [esp + 010Ch]
push ecx
push eax
mov dword ptr [esp + 0164h], edi
call near ptr _Z6InvertRK7CMatrixRS_
mov edx, dword ptr ds:[unk_8d524c]
mov eax, dword ptr ds:[unk_8d5244]
mov ecx, dword ptr ds:[unk_8d5248]
mov dword ptr [esp + 038h], edx
mov dword ptr [esp + 044h], edx
lea edx, [esp + 048h]
mov dword ptr [esp + 030h], eax
mov dword ptr [esp + 03Ch], eax
push edx
lea eax, [esp + 0118h]
mov dword ptr [esp + 038h], ecx
mov dword ptr [esp + 044h], ecx
push eax
lea ecx, [esp + 0D4h]
push ecx
mov dword ptr [esp + 054h], 0
mov dword ptr [esp + 058h], 0
mov dword ptr [esp + 05Ch], 0
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [eax]
mov dword ptr [esp + 054h], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 058h], ecx
mov edx, dword ptr [eax + 8]
lea eax, [esp + 048h]
push eax
lea ecx, [esp + 0124h]
mov dword ptr [esp + 060h], edx
push ecx
lea edx, [esp + 0E0h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov ebp, dword ptr ds:[unk_c6a170]
mov dword ptr [esp + 054h], ecx
mov edx, dword ptr [eax + 4]
movsx ecx, word ptr [esi + 4]
mov dword ptr [esp + 058h], edx
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [esp + 074h]
mov dword ptr [esp + 05Ch], eax
mov dword ptr [esi + 0Ch], edi
fld dword ptr [esp + 05Ch]
mov eax, dword ptr [edx + 024h]
fsub dword ptr [esp + 068h]
mov ebx, dword ptr ds:[pointOut]
mov dword ptr [esp + 06Ch], edi
mov edi, dword ptr ds:[pointIn]
fstp dword ptr [esp + 080h]
add esp, 020h
test eax, eax
fld dword ptr [esp + 038h]
fsub dword ptr [esp + 044h]
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 050h], ebp
mov dword ptr [esp + 058h], edi
fstp dword ptr [esp + 05Ch]
mov dword ptr [esp + 018h], eax
fld dword ptr [esp + 034h]
mov dword ptr [esp + 010h], 0
fsub dword ptr [esp + 040h]
fstp dword ptr [esp + 0F4h]
jle short loc_7104e1
mov dword ptr [esp + 01Ch], edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_7104b0:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 01Ch]
push eax
push ecx
mov ecx, dword ptr [esp + 05Ch]
call near ptr sub_40f640
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 018h]
inc eax
add edx, 0Ch
cmp eax, ecx
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 01Ch], edx
jl short loc_7104b0
mov eax, ecx
loc_7104e1:
mov edx, dword ptr [esp + 020h]
push edi
push edx
push eax
push ebx
call near ptr _Z15TransformPointsP5RwV3diRK7CMatrixPKS_
mov ecx, dword ptr [esp + 034h]
xor eax, eax
add esp, 010h
test ecx, ecx
mov dword ptr [esp + 020h], eax
jle near ptr loc_7108df
jmp short loc_710510
loc_710505:
mov edi, dword ptr [esp + 058h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_710510:
mov ecx, dword ptr [esp + 054h]
mov edx, dword ptr [ecx + 02Ch]
lea eax, [edx + eax*8]
xor ecx, ecx
mov cx, word ptr [eax]
xor edx, edx
mov dx, word ptr [eax + 2]
mov ax, word ptr [eax + 4]
mov word ptr [esp + 01Ch], ax
movzx eax, cx
mov dword ptr [esp + 014h], ecx
lea eax, [eax + eax*2]
shl eax, 2
lea ecx, [eax + edi*1]
mov ebp, dword ptr [ecx]
mov dword ptr [esp + 070h], ebp
mov ebp, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 078h], ecx
movzx ecx, dx
mov dword ptr [esp + 010h], edx
lea ecx, [ecx + ecx*2]
shl ecx, 2
lea edx, [ecx + edi*1]
mov dword ptr [esp + 074h], ebp
mov ebp, dword ptr [edx]
mov dword ptr [esp + 07Ch], ebp
mov ebp, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 084h], edx
movzx edx, word ptr [esp + 01Ch]
fld dword ptr [esp + 084h]
fsub dword ptr [esp + 078h]
lea edx, [edx + edx*2]
shl edx, 2
add edi, edx
mov dword ptr [esp + 080h], ebp
mov ebp, dword ptr [edi]
fld dword ptr [esp + 080h]
mov dword ptr [esp + 088h], ebp
fsub dword ptr [esp + 074h]
mov ebp, dword ptr [edi + 4]
mov edi, dword ptr [edi + 8]
fld dword ptr [esp + 07Ch]
fsub dword ptr [esp + 070h]
mov dword ptr [esp + 090h], edi
add eax, ebx
fld dword ptr [esp + 090h]
mov edi, dword ptr [eax]
fsub dword ptr [esp + 078h]
mov dword ptr [esp + 08Ch], ebp
mov dword ptr [esp + 0A0h], edi
fld dword ptr [esp + 08Ch]
mov edi, dword ptr [eax + 4]
fsub dword ptr [esp + 074h]
mov eax, dword ptr [eax + 8]
add ecx, ebx
mov dword ptr [esp + 0A8h], eax
mov eax, dword ptr [ecx]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 088h]
mov dword ptr [esp + 0ACh], eax
fsub dword ptr [esp + 070h]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
add edx, ebx
fstp dword ptr [esp + 0E8h]
mov dword ptr [esp + 0B0h], eax
mov eax, dword ptr [edx]
fld st(0)
mov dword ptr [esp + 0B4h], ecx
mov ecx, dword ptr [edx + 4]
fmul st(0), st(3)
fld dword ptr [esp + 018h]
mov edx, dword ptr [edx + 8]
fmul st(0), st(5)
mov dword ptr [esp + 0A4h], edi
mov dword ptr [esp + 0B8h], eax
mov dword ptr [esp + 0BCh], ecx
mov dword ptr [esp + 0C0h], edx
fsubp st(1), st(0)
fstp dword ptr [esp + 0D0h]
fld dword ptr [esp + 0E8h]
fmul st(0), st(4)
fxch st(1)
fmul st(0), st(2)
fsubp st(1), st(0)
fstp dword ptr [esp + 0D4h]
fld dword ptr [esp + 018h]
fmul st(0), st(1)
fld dword ptr [esp + 0E8h]
fmul st(0), st(3)
fsubp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 060h]
fmul st(0), st(1)
fld dword ptr [esp + 0D4h]
fmul dword ptr [esp + 05Ch]
faddp st(1), st(0)
fld dword ptr [esp + 0D0h]
fmul dword ptr [esp + 0F4h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
fstp st(0)
test ah, 1
jne near ptr loc_71077e
mov eax, dword ptr [esp + 010h]
mov ebp, dword ptr [esp + 050h]
mov edi, dword ptr [esp + 014h]
push eax
lea edx, [esp + 050h]
mov ecx, ebp
call near ptr sub_70fa70
mov ecx, dword ptr [esp + 020h]
mov edi, dword ptr [esp + 014h]
push ecx
lea edx, [esp + 054h]
mov ecx, ebp
call near ptr sub_70fa70
mov edx, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 024h]
push edx
lea edx, [esp + 058h]
call near ptr sub_70fa70
mov eax, dword ptr [esi + 0Ch]
mov edx, dword ptr [esi + 8]
lea ecx, [eax + 3]
add esp, 0Ch
cmp ecx, edx
jge near ptr loc_7108df
lea edx, [eax + eax*2]
mov eax, dword ptr [esi + 010h]
lea eax, [eax + edx*4]
mov edx, dword ptr [esp + 0A0h]
mov ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 0A4h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 0A8h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 0B8h]
add eax, 0Ch
mov ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 0BCh]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 0C0h]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 0ACh]
mov edx, dword ptr [esp + 0B0h]
add eax, 0Ch
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 0B4h]
jmp near ptr loc_7108bb
loc_71077e:
fld dword ptr [esp + 030h]
mov eax, dword ptr [esi + 0Ch]
fmul dword ptr ds:[unk_858b34]
mov ebp, dword ptr [esp + 050h]
lea ecx, [eax + 3]
fst dword ptr [esp + 014h]
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b34]
fst dword ptr [esp + 018h]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858b34]
fst dword ptr [esp + 010h]
fst dword ptr [esp + 0100h]
mov edx, dword ptr [esp + 010h]
fld dword ptr [esp + 0A8h]
mov dword ptr [esp + 0C4h], edx
fadd dword ptr [esp + 014h]
mov edx, dword ptr [esi + 8]
cmp ecx, edx
fld dword ptr [esp + 0A4h]
fadd dword ptr [esp + 018h]
fld dword ptr [esp + 0100h]
fadd dword ptr [esp + 0A0h]
fstp dword ptr [esp + 040h]
fstp dword ptr [esp + 044h]
fstp dword ptr [esp + 048h]
fld st(2)
fld st(2)
fstp dword ptr [esp + 014h]
fxch st(1)
fstp dword ptr [esp + 0DCh]
fadd dword ptr [esp + 0B4h]
fld dword ptr [esp + 0B0h]
fadd dword ptr [esp + 014h]
fld dword ptr [esp + 0ACh]
fadd dword ptr [esp + 0DCh]
fstp dword ptr [esp + 064h]
fstp dword ptr [esp + 068h]
fstp dword ptr [esp + 06Ch]
fxch st(1)
fstp dword ptr [esp + 014h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 0C0h]
fadd dword ptr [esp + 014h]
fld dword ptr [esp + 0BCh]
fadd dword ptr [esp + 018h]
fld dword ptr [esp + 0B8h]
fadd dword ptr [esp + 0C4h]
fstp dword ptr [esp + 034h]
fstp dword ptr [esp + 038h]
fstp dword ptr [esp + 03Ch]
jge short loc_7108df
lea edx, [eax + eax*2]
mov eax, dword ptr [esi + 010h]
lea eax, [eax + edx*4]
mov edx, dword ptr [esp + 040h]
mov ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 044h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 048h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 034h]
add eax, 0Ch
mov ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 038h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 03Ch]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 064h]
mov edx, dword ptr [esp + 068h]
add eax, 0Ch
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 06Ch]
loc_7108bb:
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [esp + 024h]
add eax, 3
mov dword ptr [esi + 0Ch], eax
mov eax, dword ptr [esp + 020h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 020h], eax
jl near ptr loc_710505
loc_7108df:
movzx eax, word ptr [esp + 04Ch]
xor ecx, ecx
test eax, eax
mov dword ptr [esp + 014h], eax
jle near ptr loc_710ab2
fld dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b34]
mov dword ptr [esp + 060h], edx
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 028h]
mov eax, dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858b34]
mov dword ptr [esp + 058h], eax
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 0DCh], edx
jmp short loc_710940
loc_710939:
mov ebp, dword ptr [esp + 050h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_710940:
mov ax, word ptr [ebp + ecx*4]
fld dword ptr [esp + 024h]
mov bp, word ptr [ebp + ecx*4 + 2]
movzx eax, ax
lea eax, [eax + eax*2]
lea edx, [ebx + eax*4]
mov edi, dword ptr [edx]
mov eax, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 074h], eax
movzx eax, bp
lea eax, [eax + eax*2]
mov dword ptr [esp + 078h], edx
lea edx, [ebx + eax*4]
fadd dword ptr [esp + 078h]
mov eax, edx
mov edx, dword ptr [eax]
fld dword ptr [esp + 074h]
mov ebp, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 084h], eax
mov eax, dword ptr [esp + 020h]
mov dword ptr [esp + 05Ch], eax
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 0C4h], eax
fadd dword ptr [esp + 05Ch]
mov eax, dword ptr [esi + 0Ch]
fld dword ptr [esp + 0C4h]
mov dword ptr [esp + 070h], edi
mov dword ptr [esp + 080h], ebp
fadd dword ptr [esp + 070h]
mov dword ptr [esp + 07Ch], edx
lea ebp, [eax + 6]
cmp ebp, dword ptr [esi + 8]
fstp dword ptr [esp + 028h]
fstp dword ptr [esp + 02Ch]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 084h]
fadd dword ptr [esp + 060h]
fld dword ptr [esp + 080h]
fadd dword ptr [esp + 058h]
fld dword ptr [esp + 07Ch]
fadd dword ptr [esp + 0DCh]
fstp dword ptr [esp + 064h]
fstp dword ptr [esp + 068h]
fstp dword ptr [esp + 06Ch]
jge near ptr loc_710ab2
mov ebp, dword ptr [esi + 010h]
lea eax, [eax + eax*2]
lea eax, [ebp + eax*4]
mov ebp, eax
mov dword ptr [ebp], edi
mov edi, dword ptr [esp + 074h]
mov dword ptr [ebp + 4], edi
mov edi, dword ptr [esp + 078h]
mov dword ptr [ebp + 8], edi
mov ebp, dword ptr [esp + 080h]
add eax, 0Ch
mov edi, eax
mov dword ptr [edi], edx
mov dword ptr [edi + 4], ebp
mov ebp, dword ptr [esp + 084h]
mov dword ptr [edi + 8], ebp
mov edi, dword ptr [esp + 028h]
add eax, 0Ch
mov ebp, eax
mov dword ptr [ebp], edi
mov edi, dword ptr [esp + 02Ch]
mov dword ptr [ebp + 4], edi
mov edi, dword ptr [esp + 030h]
mov dword ptr [ebp + 8], edi
add eax, 0Ch
mov ebp, eax
mov dword ptr [ebp], edx
mov edx, dword ptr [esp + 080h]
mov dword ptr [ebp + 4], edx
mov edx, dword ptr [esp + 084h]
mov dword ptr [ebp + 8], edx
mov ebp, dword ptr [esp + 064h]
add eax, 0Ch
mov edx, eax
mov dword ptr [edx], ebp
mov ebp, dword ptr [esp + 068h]
mov dword ptr [edx + 4], ebp
mov ebp, dword ptr [esp + 06Ch]
mov dword ptr [edx + 8], ebp
mov edx, dword ptr [esp + 028h]
add eax, 0Ch
mov dword ptr [eax], edx
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], edi
mov edi, dword ptr [esi + 0Ch]
mov eax, dword ptr [esp + 014h]
add edi, 6
inc ecx
cmp ecx, eax
mov dword ptr [esi + 0Ch], edi
jl near ptr loc_710939
loc_710ab2:
lea ecx, [esp + 010Ch]
mov dword ptr [esp + 015Ch], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov al, 1
pop ebp
loc_710acc:
mov ecx, dword ptr [esp + 0150h]
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 0150h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
