.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPathNode__GetCoors:near
extern _ZN9CPathFind22FindNodeClosestToCoorsE7CVectorhfbbbbb:near
extern fOne:byte
extern fZero:byte
extern unk_858b18:byte
extern unk_858c48:byte
extern unk_858f48:byte
extern unk_859ab0:byte
public sub_451b70
public loc_451bc5
public loc_451c57
public loc_451c6e
public loc_451cad
public loc_451d30
public loc_451d73
public loc_451d83
public loc_451e4b
public loc_451e65
public loc_451e83
public loc_451e9a
public loc_451ea0
public loc_451ec1
public loc_451edc
public loc_451ef3
public loc_451f0a
public loc_451f10
public loc_451f12
public loc_451f38
public loc_451f45
public loc_451f4f
public loc_451fb0
public loc_451fd2
public loc_451fe9
public loc_451fef
.text segment byte public use32 'CODE'
sub_451b70:
sub esp, 01Ch
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 040h]
test edi, edi
mov ebx, ecx
mov word ptr [esp + 010h], 0FFFFh
je near ptr loc_451c6e
mov esi, dword ptr [edi]
db 066h,081h,0FEh,0FFh,0FFh ; cmp si, 0xffff
mov dword ptr [esp + 010h], esi
je near ptr loc_451c6e
movzx eax, si
mov ecx, dword ptr [ebx + eax*4 + 0804h]
test ecx, ecx
jne short loc_451bc5
mov ecx, dword ptr [esp + 044h]
mov edx, dword ptr [esp + 04Ch]
mov word ptr [ecx], 0FFFFh
mov byte ptr [edx], 0
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret 020h
loc_451bc5:
lea ecx, [esp + 020h]
push ecx
mov ecx, esi
shr ecx, 010h
imul ecx, ecx, 01Ch
mov eax, esi
movzx edx, ax
mov dword ptr [esp + 018h], eax
add ecx, dword ptr [ebx + edx*4 + 0804h]
call near ptr CPathNode__GetCoors
mov ecx, esi
fld dword ptr [esp + 034h]
shr ecx, 010h
fsub dword ptr [eax]
imul ecx, ecx, 01Ch
fld dword ptr [esp + 038h]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 03Ch]
fsub dword ptr [eax + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
mov eax, esi
mov dword ptr [esp + 014h], eax
faddp st(1), st(0)
movzx eax, ax
fld st(3)
fmul st(0), st(4)
mov edx, dword ptr [ebx + eax*4 + 0804h]
movzx eax, byte ptr [edx + ecx*1 + 016h]
faddp st(1), st(0)
mov dword ptr [esp + 014h], eax
fstp dword ptr [esp + 018h]
fstp st(0)
fstp st(0)
fstp st(0)
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fld dword ptr ds:[unk_858f48]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_451c57
fstp st(0)
fld dword ptr ds:[unk_858f48]
loc_451c57:
fld dword ptr [esp + 018h]
fsqrt
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
je short loc_451c6e
mov dword ptr [esp + 030h], esi
jmp short loc_451cad
loc_451c6e:
mov ecx, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 034h]
push 0
push 0
push 0
push 0
push 0
push 0497423FEh
push ecx
mov ecx, dword ptr [esp + 054h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 064h]
mov dword ptr [edx + 4], ecx
lea ecx, [esp + 05Ch]
push ecx
mov ecx, ebx
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPathFind22FindNodeClosestToCoorsE7CVectorhfbbbbb
mov edx, dword ptr [eax]
mov dword ptr [esp + 030h], edx
loc_451cad:
mov ax, word ptr [esp + 030h]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
mov ebp, dword ptr [esp + 04Ch]
je near ptr loc_451fd2
movzx eax, ax
mov ecx, dword ptr [ebx + eax*4 + 0804h]
test ecx, ecx
lea eax, [ebx + eax*4 + 0804h]
je near ptr loc_451fd2
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [eax]
shr ecx, 010h
imul ecx, ecx, 01Ch
add ecx, edx
movzx edx, byte ptr [esp + 048h]
mov dword ptr [esp + 048h], edx
mov esi, dword ptr [esp + 044h]
fild dword ptr [esp + 048h]
mov word ptr [esi], 0FFFFh
mov dl, byte ptr [ecx + 018h]
test dl, 0Fh
fmul dword ptr ds:[unk_859ab0]
mov dword ptr [esp + 034h], 0C97423F0h
mov dword ptr [esp + 014h], 0
fld st(0)
fsin
fstp dword ptr [esp + 01Ch]
fcos
fstp dword ptr [esp + 018h]
jbe near ptr loc_451f38
xor esi, esi
nop
loc_451d30:
movzx eax, word ptr [ecx + 012h]
movsx edi, word ptr [ecx + 010h]
mov eax, dword ptr [ebx + eax*4 + 0A44h]
add edi, esi
mov edi, dword ptr [eax + edi*4]
movzx eax, di
mov esi, dword ptr [ebx + eax*4 + 0804h]
test esi, esi
mov dword ptr [esp + 048h], edi
je near ptr loc_451f12
mov eax, edi
shr eax, 010h
imul eax, eax, 01Ch
add eax, esi
test dl, 020h
jne short loc_451d73
test byte ptr [eax + 018h], 020h
jne near ptr loc_451f12
loc_451d73:
test byte ptr [ecx + 019h], 4
jne short loc_451d83
test byte ptr [eax + 019h], 4
jne near ptr loc_451f12
loc_451d83:
movsx edx, word ptr [eax + 8]
movsx eax, word ptr [eax + 0Ah]
mov dword ptr [esp + 048h], edx
movsx edx, word ptr [ecx + 8]
fild dword ptr [esp + 048h]
mov dword ptr [esp + 048h], edx
fmul dword ptr ds:[unk_858c48]
movsx edx, word ptr [ecx + 0Ah]
fild dword ptr [esp + 048h]
mov dword ptr [esp + 048h], eax
fmul dword ptr ds:[unk_858c48]
fsubp st(1), st(0)
fild dword ptr [esp + 048h]
mov dword ptr [esp + 048h], edx
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858c48]
fsubp st(1), st(0)
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fdivr dword ptr ds:[fOne]
fld st(0)
fmul st(0), st(3)
fstp dword ptr [esp + 04Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 048h]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 018h]
fld dword ptr [esp + 04Ch]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fcom dword ptr [esp + 034h]
fnstsw ax
test ah, 1
jne near ptr loc_451f10
mov eax, dword ptr [esp + 044h]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 04Ch]
mov dword ptr [eax], edi
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_451ea0
fld dword ptr [esp + 048h]
fabs
db 0DCh,0C0h ; fadd st(0), st(0)
fcomp dword ptr [esp + 04Ch]
fnstsw ax
test ah, 5
jp short loc_451e4b
mov byte ptr [ebp], 2
jmp near ptr loc_451f12
loc_451e4b:
fld dword ptr [esp + 04Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fcomp dword ptr [esp + 048h]
fnstsw ax
test ah, 5
jp short loc_451e65
mov byte ptr [ebp], 0
jmp near ptr loc_451f12
loc_451e65:
fld dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_858b18]
fcomp dword ptr [esp + 048h]
fnstsw ax
test ah, 041h
jne short loc_451e83
mov byte ptr [ebp], 4
jmp near ptr loc_451f12
loc_451e83:
fld dword ptr [esp + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_451e9a
mov byte ptr [ebp], 1
jmp short loc_451f12
loc_451e9a:
mov byte ptr [ebp], 3
jmp short loc_451f12
loc_451ea0:
fld dword ptr [esp + 04Ch]
fchs
fld dword ptr [esp + 048h]
fabs
fxch st(1)
fxch st(1)
db 0DCh,0C0h ; fadd st(0), st(0)
fcompp
fnstsw ax
test ah, 5
jp short loc_451ec1
mov byte ptr [ebp], 6
jmp short loc_451f12
loc_451ec1:
fld dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_858b18]
fcomp dword ptr [esp + 048h]
fnstsw ax
test ah, 5
jp short loc_451edc
mov byte ptr [ebp], 0
jmp short loc_451f12
loc_451edc:
fld dword ptr [esp + 04Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fcomp dword ptr [esp + 048h]
fnstsw ax
test ah, 041h
jne short loc_451ef3
mov byte ptr [ebp], 4
jmp short loc_451f12
loc_451ef3:
fld dword ptr [esp + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_451f0a
mov byte ptr [ebp], 7
jmp short loc_451f12
loc_451f0a:
mov byte ptr [ebp], 5
jmp short loc_451f12
loc_451f10:
fstp st(0)
loc_451f12:
mov eax, dword ptr [esp + 014h]
mov dl, byte ptr [ecx + 018h]
inc eax
movsx esi, ax
mov dword ptr [esp + 014h], eax
xor eax, eax
mov al, dl
and eax, 0Fh
cmp esi, eax
jl near ptr loc_451d30
mov edi, dword ptr [esp + 040h]
mov esi, dword ptr [esp + 044h]
loc_451f38:
mov ecx, dword ptr [esp + 030h]
mov dword ptr [edi], ecx
cmp word ptr [esi], -1
nop
jne short loc_451f4f
loc_451f45:
mov eax, dword ptr [esp + 030h]
mov byte ptr [ebp], 0
mov dword ptr [esi], eax
loc_451f4f:
mov cx, word ptr [esp + 010h]
cmp word ptr [esi], cx
jne near ptr loc_451fef
mov ax, word ptr [esp + 012h]
cmp word ptr [esi + 2], ax
jne near ptr loc_451fef
db 066h,081h,0F9h,0FFh,0FFh ; cmp cx, 0xffff
je near ptr loc_451fef
movzx ecx, cx
mov ecx, dword ptr [ebx + ecx*4 + 0804h]
test ecx, ecx
je short loc_451fef
movzx eax, ax
imul eax, eax, 01Ch
add eax, ecx
xor ecx, ecx
mov cl, byte ptr [eax + 018h]
xor edx, edx
mov esi, ecx
and esi, 0Fh
jle short loc_451fef
movzx ecx, word ptr [eax + 012h]
movsx eax, word ptr [eax + 010h]
mov ecx, dword ptr [ebx + ecx*4 + 0A44h]
lea eax, [ecx + eax*4]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_451fb0:
mov ecx, dword ptr [eax]
movzx edi, cx
mov ebp, dword ptr [ebx + edi*4 + 0804h]
test ebp, ebp
jne short loc_451fe9
inc edx
add eax, 4
cmp edx, esi
jl short loc_451fb0
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret 020h
loc_451fd2:
mov edx, dword ptr [esp + 044h]
mov word ptr [edx], 0FFFFh
mov word ptr [esp + 030h], 0FFFFh
mov esi, edx
jmp near ptr loc_451f45
loc_451fe9:
mov edx, dword ptr [esp + 044h]
mov dword ptr [edx], ecx
loc_451fef:
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret 020h
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
