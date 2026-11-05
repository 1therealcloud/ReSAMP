.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern sub_80b910:near
extern unk_859a3c:byte
extern unk_885000:byte
extern unk_885004:byte
extern unk_8e26e0:byte
public sub_80bca0
public loc_80bce0
public loc_80bce4
public loc_80bd54
public loc_80bd67
public loc_80bda9
public loc_80be54
.text segment byte public use32 'CODE'
sub_80bca0:
sub esp, 010h
xor eax, eax
push ebx
push esi
mov esi, dword ptr [esp + 01Ch]
xor ebx, ebx
cmp esi, ebx
je near ptr loc_80be54
mov eax, dword ptr [esp + 024h]
cmp eax, ebx
jle near ptr loc_80bd67
push ebp
push edi
mov edi, dword ptr [esp + 028h]
mov byte ptr [esi + 018h], bl
mov dword ptr [esi], ebx
mov dword ptr [esi + 4], ebx
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 0Ch], ebx
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi + 014h], ebx
lea ebp, [esi + 01Ch]
jmp short loc_80bce4
loc_80bce0:
mov eax, dword ptr [esp + 02Ch]
loc_80bce4:
mov edx, dword ptr ds:[unk_8e26e0]
mov ecx, eax
sub ecx, edx
mov edx, ebx
sar edx, 3
add ecx, 7
and dl, 1
shl dl, cl
add dl, byte ptr [edi]
mov byte ptr [esp + 028h], dl
mov edx, ebx
sar edx, 2
and dl, 1
shl dl, cl
add dl, byte ptr [edi + 1]
mov byte ptr [esp + 029h], dl
mov edx, ebx
sar edx, 1
and dl, 1
shl dl, cl
add dl, byte ptr [edi + 2]
mov byte ptr [esp + 02Ah], dl
mov dl, bl
and dl, 1
shl dl, cl
mov cl, byte ptr [edi + 3]
add dl, cl
mov ecx, dword ptr [ebp]
dec eax
mov byte ptr [esp + 02Bh], dl
push eax
lea eax, [esp + 02Ch]
push eax
push ecx
call near ptr sub_80bca0
add esp, 0Ch
test eax, eax
je short loc_80bd54
push eax
push esi
push esi
call near ptr sub_80b910
add esp, 0Ch
loc_80bd54:
inc ebx
add ebp, 4
cmp ebx, 010h
jl short loc_80bce0
pop edi
pop ebp
mov eax, esi
pop esi
pop ebx
add esp, 010h
ret
loc_80bd67:
fld dword ptr [esi + 010h]
fld dword ptr [esi + 0Ch]
fld dword ptr [esi + 8]
fld dword ptr [esi + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fdiv dword ptr [esi]
fsubr dword ptr [esi + 014h]
fstp st(4)
fstp st(0)
fstp st(0)
fstp st(0)
fst dword ptr [esi + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_80bda9
mov dword ptr [esi + 014h], ebx
loc_80bda9:
mov eax, dword ptr [esp + 020h]
xor edx, edx
xor ecx, ecx
mov dl, byte ptr [eax]
mov cl, byte ptr [eax + 1]
mov dword ptr [esp + 024h], edx
xor edx, edx
fild dword ptr [esp + 024h]
mov dl, byte ptr [eax + 2]
mov dword ptr [esp + 024h], ecx
xor ecx, ecx
fmul dword ptr ds:[unk_859a3c]
fild dword ptr [esp + 024h]
mov cl, byte ptr [eax + 3]
mov dword ptr [esp + 024h], edx
fmul dword ptr ds:[unk_859a3c]
fild dword ptr [esp + 024h]
mov dword ptr [esp + 024h], ecx
mov eax, esi
fmul dword ptr ds:[unk_859a3c]
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [esp + 014h]
fxch st(2)
fmul dword ptr ds:[unk_885004]
fxch st(2)
fmul dword ptr ds:[unk_885000]
fstp dword ptr [esp + 010h]
fxch st(1)
fmul dword ptr [esi]
fstp dword ptr [esp + 8]
fmul dword ptr [esi]
fld dword ptr [esp + 010h]
fmul dword ptr [esi]
fld dword ptr [esp + 014h]
fmul dword ptr [esi]
fstp dword ptr [esp + 014h]
fld dword ptr [esi + 4]
fadd dword ptr [esp + 8]
fstp dword ptr [esi + 4]
fld dword ptr [esi + 8]
fadd st(0), st(2)
fstp dword ptr [esi + 8]
fld dword ptr [esi + 0Ch]
fadd st(0), st(1)
fstp dword ptr [esi + 0Ch]
fstp st(0)
fstp st(0)
fld dword ptr [esi + 010h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esi + 010h]
loc_80be54:
pop esi
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
