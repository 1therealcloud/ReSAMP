.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___add_12:near
extern ___shl_12:near
extern ___shr_12:near
extern _strcpy_0:near
extern a1Ind:byte
extern a1Inf:byte
extern a1Qnan:byte
extern a1Snan:byte
extern sub_82aad4:near
extern sub_8363d3:near
extern sub_83660b:near
extern unk_8e31bc:byte
public sub_835f6d
public loc_835fda
public loc_835fde
public loc_835ff3
public loc_83600c
public loc_83601b
public loc_836035
public loc_836044
public loc_836051
public loc_83605c
public loc_836061
public loc_836070
public loc_8360d1
public loc_8360e6
public loc_8360ef
public loc_8360f7
public loc_83610d
public loc_83612a
public loc_836137
public loc_836147
public loc_836194
public loc_8361a2
public loc_8361ab
public loc_8361af
public loc_8361b7
public loc_8361b9
public loc_8361c8
public loc_8361cb
public loc_8361db
public loc_8361e1
public loc_8361e5
public loc_8361ec
.text segment byte public use32 'CODE'
sub_835f6d:
push ebp
mov ebp, esp
sub esp, 030h
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
push ebx
mov ebx, dword ptr [ebp + 01Ch]
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp + 010h]
push esi
mov ecx, eax
mov esi, 07FFFh
and ecx, 08000h
and eax, esi
test cx, cx
push edi
mov byte ptr [ebp - 024h], 0CCh
mov byte ptr [ebp - 023h], 0CCh
mov byte ptr [ebp - 022h], 0CCh
mov byte ptr [ebp - 021h], 0CCh
mov byte ptr [ebp - 020h], 0CCh
mov byte ptr [ebp - 01Fh], 0CCh
mov byte ptr [ebp - 01Eh], 0CCh
mov byte ptr [ebp - 01Dh], 0CCh
mov byte ptr [ebp - 01Ch], 0CCh
mov byte ptr [ebp - 01Bh], 0CCh
mov byte ptr [ebp - 01Ah], 0FBh
mov byte ptr [ebp - 019h], 03Fh
mov dword ptr [ebp - 8], 1
mov edx, eax
je short loc_835fda
mov byte ptr [ebx + 2], 02Dh
jmp short loc_835fde
loc_835fda:
mov byte ptr [ebx + 2], 020h
loc_835fde:
test dx, dx
mov edi, dword ptr [ebp + 0Ch]
jne short loc_835ff3
test edi, edi
jne short loc_835ff3
cmp dword ptr [ebp + 8], edi
je near ptr loc_8360e6
loc_835ff3:
cmp dx, si
jne short loc_836070
mov eax, 080000000h
cmp edi, eax
mov word ptr [ebx], 1
jne short loc_83600c
cmp dword ptr [ebp + 8], 0
je short loc_83601b
loc_83600c:
test edi, 040000000h
jne short loc_83601b
push offset a1Snan
jmp short loc_836061
loc_83601b:
test cx, cx
je short loc_836035
cmp edi, 0C0000000h
jne short loc_836035
cmp dword ptr [ebp + 8], 0
jne short loc_83605c
push offset a1Ind
jmp short loc_836044
loc_836035:
cmp edi, eax
jne short loc_83605c
cmp dword ptr [ebp + 8], 0
jne short loc_83605c
push offset a1Inf
loc_836044:
lea eax, [ebx + 4]
push eax
call near ptr _strcpy_0
mov byte ptr [ebx + 3], 5
loc_836051:
and dword ptr [ebp - 8], 0
pop ecx
pop ecx
jmp near ptr loc_8361c8
loc_83605c:
push offset a1Qnan
loc_836061:
lea eax, [ebx + 4]
push eax
call near ptr _strcpy_0
mov byte ptr [ebx + 3], 6
jmp short loc_836051
loc_836070:
movzx eax, dx
mov esi, eax
imul eax, eax, 04D10h
and word ptr [ebp - 018h], 0
mov ecx, edi
shr ecx, 018h
shr esi, 8
lea ecx, [esi + ecx*2]
imul ecx, ecx, 04Dh
lea esi, [ecx + eax*1 - 0134312F4h]
mov eax, dword ptr [ebp + 8]
mov dword ptr [ebp - 016h], eax
sar esi, 010h
movsx eax, si
neg eax
push 1
push eax
lea eax, [ebp - 018h]
push eax
mov word ptr [ebp - 0Eh], dx
mov dword ptr [ebp - 012h], edi
call near ptr sub_83660b
add esp, 0Ch
cmp word ptr [ebp - 0Eh], 03FFFh
jb short loc_8360d1
lea eax, [ebp - 024h]
push eax
lea eax, [ebp - 018h]
push eax
inc esi
call near ptr sub_8363d3
pop ecx
pop ecx
loc_8360d1:
test byte ptr [ebp + 018h], 1
mov edi, dword ptr [ebp + 014h]
mov word ptr [ebx], si
je short loc_8360ef
movsx eax, si
add edi, eax
test edi, edi
jg short loc_8360ef
loc_8360e6:
mov byte ptr [ebx + 4], 030h
jmp near ptr loc_8361ec
loc_8360ef:
cmp edi, 015h
jle short loc_8360f7
push 015h
pop edi
loc_8360f7:
movzx esi, word ptr [ebp - 0Eh]
sub esi, 03FFEh
and word ptr [ebp - 0Eh], 0
mov dword ptr [ebp + 010h], 8
loc_83610d:
lea eax, [ebp - 018h]
push eax
call near ptr ___shl_12
dec dword ptr [ebp + 010h]
pop ecx
jne short loc_83610d
test esi, esi
jge short loc_836137
neg esi
and esi, 0FFh
jle short loc_836137
loc_83612a:
lea eax, [ebp - 018h]
push eax
call near ptr ___shr_12
dec esi
pop ecx
jne short loc_83612a
loc_836137:
lea ecx, [edi + 1]
test ecx, ecx
lea eax, [ebx + 4]
mov dword ptr [ebp + 010h], eax
jle short loc_836194
mov dword ptr [ebp - 0Ch], ecx
loc_836147:
lea esi, [ebp - 018h]
lea edi, [ebp - 030h]
movsd
movsd
lea eax, [ebp - 018h]
push eax
movsd
call near ptr ___shl_12
lea eax, [ebp - 018h]
push eax
call near ptr ___shl_12
lea eax, [ebp - 030h]
push eax
lea eax, [ebp - 018h]
push eax
call near ptr ___add_12
lea eax, [ebp - 018h]
push eax
call near ptr ___shl_12
mov al, byte ptr [ebp - 0Dh]
mov ecx, dword ptr [ebp + 010h]
and byte ptr [ebp - 0Dh], 0
add al, 030h
add esp, 014h
inc dword ptr [ebp + 010h]
dec dword ptr [ebp - 0Ch]
mov byte ptr [ecx], al
jne short loc_836147
mov eax, dword ptr [ebp + 010h]
loc_836194:
dec eax
mov cl, byte ptr [eax]
dec eax
cmp cl, 035h
lea ecx, [ebx + 4]
jl short loc_8361e1
jmp short loc_8361ab
loc_8361a2:
cmp byte ptr [eax], 039h
jne short loc_8361af
mov byte ptr [eax], 030h
dec eax
loc_8361ab:
cmp eax, ecx
jae short loc_8361a2
loc_8361af:
cmp eax, ecx
jae short loc_8361b7
inc eax
inc word ptr [ebx]
loc_8361b7:
inc byte ptr [eax]
loc_8361b9:
sub al, bl
sub al, 3
mov byte ptr [ebx + 3], al
movsx eax, al
and byte ptr [eax + ebx*1 + 4], 0
loc_8361c8:
mov eax, dword ptr [ebp - 8]
loc_8361cb:
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
pop edi
pop esi
pop ebx
call near ptr sub_82aad4
leave
ret
loc_8361db:
cmp byte ptr [eax], 030h
jne short loc_8361e5
dec eax
loc_8361e1:
cmp eax, ecx
jae short loc_8361db
loc_8361e5:
cmp eax, ecx
jae short loc_8361b9
mov byte ptr [ecx], 030h
loc_8361ec:
and word ptr [ebx], 0
and byte ptr [ebx + 5], 0
xor eax, eax
mov byte ptr [ebx + 2], 020h
mov byte ptr [ebx + 3], 1
inc eax
jmp short loc_8361cb
.text ends
end
