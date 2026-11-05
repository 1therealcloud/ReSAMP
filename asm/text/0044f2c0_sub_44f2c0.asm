.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_44f190:near
extern unk_858b3c:byte
extern unk_858c24:byte
extern unk_858c48:byte
extern unk_858cc4:byte
public sub_44f2c0
public loc_44f2fe
public loc_44f30d
public loc_44f311
public loc_44f330
public loc_44f34b
public loc_44f35d
public loc_44f42e
public loc_44f430
public loc_44f448
.text segment byte public use32 'CODE'
sub_44f2c0:
sub esp, 010h
push ebx
movzx ebx, word ptr [esp + 01Ch]
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + ebx*4 + 0804h]
test eax, eax
push edi
je near ptr loc_44f448
movzx eax, byte ptr [esp + 038h]
sub eax, 0
je short loc_44f2fe
dec eax
jne short loc_44f30d
mov ecx, dword ptr [esi + ebx*4 + 0FA4h]
mov eax, dword ptr [esi + ebx*4 + 010C4h]
mov dword ptr [esp + 038h], ecx
jmp short loc_44f311
loc_44f2fe:
mov edx, dword ptr [esi + ebx*4 + 010C4h]
xor eax, eax
mov dword ptr [esp + 038h], edx
jmp short loc_44f311
loc_44f30d:
mov eax, dword ptr [esp + 038h]
loc_44f311:
cmp eax, dword ptr [esp + 038h]
mov ebp, eax
jge near ptr loc_44f448
mov edi, dword ptr [esp + 03Ch]
imul eax, eax, 01Ch
mov dword ptr [esp + 010h], eax
jmp short loc_44f330
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_44f330:
mov ecx, dword ptr [esi + ebx*4 + 0804h]
add ecx, eax
mov al, byte ptr [esp + 040h]
test al, al
je short loc_44f34b
test byte ptr [ecx + 018h], 020h
jne near ptr loc_44f430
loc_44f34b:
mov al, byte ptr [esp + 044h]
test al, al
je short loc_44f35d
test byte ptr [ecx + 019h], 2
jne near ptr loc_44f430
loc_44f35d:
mov al, byte ptr [ecx + 018h]
mov dl, byte ptr [esp + 048h]
shr al, 7
db 03Ah,0D0h ; cmp dl, al
jne near ptr loc_44f430
movsx edx, word ptr [ecx + 8]
movsx eax, word ptr [ecx + 0Ah]
mov dword ptr [esp + 03Ch], edx
movsx edx, word ptr [ecx + 0Ch]
fild dword ptr [esp + 03Ch]
mov dword ptr [esp + 03Ch], eax
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 03Ch]
mov dword ptr [esp + 03Ch], edx
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858c48]
fsub dword ptr [esp + 034h]
fabs
fmul dword ptr ds:[unk_858b3c]
fxch st(1)
fsub dword ptr [esp + 030h]
fabs
fxch st(1)
fxch st(1)
faddp st(1), st(0)
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 02Ch]
fabs
fst dword ptr [esp + 03Ch]
faddp st(1), st(0)
fmul dword ptr ds:[unk_858c24]
fst dword ptr [esp + 03Ch]
fcomp dword ptr [edi]
fnstsw ax
test ah, 5
jp short loc_44f430
mov edx, dword ptr [esp + 02Ch]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], edx
mov edx, dword ptr [esp + 03Ch]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 040h]
push ecx
mov ecx, esi
mov dword ptr [eax + 8], edx
call near ptr sub_44f190
fmul dword ptr ds:[unk_858cc4]
fadd dword ptr [esp + 03Ch]
fcom dword ptr [edi]
fnstsw ax
test ah, 5
jp short loc_44f42e
mov eax, dword ptr [esp + 024h]
fstp dword ptr [edi]
mov cx, word ptr [esp + 028h]
mov word ptr [eax], cx
mov word ptr [eax + 2], bp
jmp short loc_44f430
loc_44f42e:
fstp st(0)
loc_44f430:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 038h]
inc ebp
add eax, 01Ch
cmp ebp, ecx
mov dword ptr [esp + 010h], eax
jl near ptr loc_44f330
loc_44f448:
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret 02Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
