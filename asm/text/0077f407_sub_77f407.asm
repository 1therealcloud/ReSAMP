.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol:near
extern sub_77f21d:near
extern sub_77f23d:near
extern unk_858c54:byte
extern unk_859a3c:byte
public sub_77f407
public loc_77f41c
public loc_77f426
public loc_77f45f
public loc_77f462
public loc_77f4a0
public loc_77f4a8
public loc_77f4d4
public loc_77f513
public loc_77f52e
public loc_77f547
public loc_77f552
public loc_77f59c
public loc_77f5a6
public loc_77f5c1
public loc_77f5eb
public loc_77f5ee
public loc_77f629
public loc_77f660
public loc_77f666
public loc_77f67b
public loc_77f682
public loc_77f6c2
public loc_77f6cd
public loc_77f6cf
public loc_77f6da
public loc_77f6e8
public loc_77f6ea
public loc_77f6fc
public loc_77f6fe
public loc_77f71e
public loc_77f72d
public loc_77f741
public loc_77f746
public loc_77f74e
public loc_77f750
public loc_77f75d
public loc_77f772
public loc_77f791
public loc_77f797
public loc_77f7c0
public loc_77f7d1
public loc_77f7f5
public loc_77f83f
public loc_77f84a
public loc_77f84c
public loc_77f85b
public loc_77f869
public loc_77f86b
public loc_77f87a
public loc_77f87c
public loc_77f895
public loc_77f89e
public loc_77f8ba
public loc_77f8c2
public loc_77f8c8
public loc_77f8d3
public loc_77f8dc
public loc_77f8f0
public loc_77f912
public loc_77f918
public loc_77f941
public loc_77f952
public loc_77f976
public loc_77f9b3
public loc_77f9be
public loc_77f9d1
public loc_77f9d3
public loc_77f9db
public loc_77f9e8
public loc_77f9fd
public loc_77fa07
public loc_77fa26
public loc_77fa2c
public loc_77fa4d
public loc_77fa58
public loc_77fa7c
public loc_77fa83
public loc_77fa88
public loc_77fa8a
.text segment byte public use32 'CODE'
sub_77f407:
push ebp
mov ebp, esp
sub esp, 04Ch
push esi
xor esi, esi
cmp dword ptr [ebp + 8], esi
mov edx, ecx
je short loc_77f41c
cmp dword ptr [ebp + 014h], esi
jne short loc_77f426
loc_77f41c:
mov eax, 08876086Ch
jmp near ptr loc_77fa8a
loc_77f426:
lea eax, [ebp - 018h]
push eax
mov ecx, edx
call near ptr sub_77f21d
cmp eax, esi
jl near ptr loc_77fa8a
mov eax, dword ptr [ebp - 018h]
mov eax, dword ptr [eax + 8]
push ebx
push edi
mov ecx, 0FFFF0000h
xor edi, edi
and eax, ecx
inc edi
cmp eax, 0FFFE0000h
je short loc_77f45f
cmp eax, ecx
jne near ptr loc_77fa83
mov dword ptr [ebp - 4], esi
jmp short loc_77f462
loc_77f45f:
mov dword ptr [ebp - 4], edi
loc_77f462:
push esi
lea eax, [ebp - 028h]
push eax
lea eax, [ebp - 8]
push eax
push dword ptr [ebp + 0Ch]
mov ecx, edx
call near ptr sub_77f23d
cmp eax, esi
jl near ptr loc_77fa88
mov eax, dword ptr [ebp - 028h]
movzx edx, word ptr [eax]
cmp edx, 3
movzx esi, word ptr [eax + 8]
movzx ecx, word ptr [eax + 2]
mov dword ptr [ebp - 04Ch], edx
mov dword ptr [ebp - 03Ch], esi
je short loc_77f4a0
movzx ebx, word ptr [eax + 4]
movzx eax, word ptr [eax + 6]
jmp short loc_77f4a8
loc_77f4a0:
movzx ebx, word ptr [eax + 6]
movzx eax, word ptr [eax + 4]
loc_77f4a8:
mov esi, dword ptr [ebp + 010h]
cmp dword ptr [esi + 4], 0
mov dword ptr [ebp - 044h], ebx
mov dword ptr [ebp - 040h], eax
jne short loc_77f4d4
mov dword ptr [esi + 4], ecx
mov ecx, eax
mov eax, dword ptr [esi + 0Ch]
imul ecx, ebx
mov dword ptr [esi], edx
xor edx, edx
div ecx
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 010h], eax
mov eax, dword ptr [ebp - 040h]
mov dword ptr [esi + 0Ch], eax
loc_77f4d4:
mov ebx, dword ptr [ebp - 8]
mov ax, word ptr [ebx + 4]
and dword ptr [ebp - 020h], 0
db 066h,03Dh,02h,00h ; cmp ax, 2
push 4
pop ecx
jne short loc_77f513
cmp dword ptr [ebp - 04Ch], edi
jne short loc_77f547
cmp dword ptr [ebp - 044h], edi
jne short loc_77f547
cmp dword ptr [ebp - 040h], ecx
ja short loc_77f547
cmp dword ptr [esi], 0
jne short loc_77f547
cmp dword ptr [esi + 4], 2
jne short loc_77f547
mov dword ptr [esi], edi
mov dword ptr [esi + 4], 3
mov dword ptr [esi + 0Ch], ecx
mov dword ptr [ebp - 020h], edi
jmp short loc_77f547
loc_77f513:
cmp ax, di
mov edx, 0FFFFh
mov ecx, 0200h
jne short loc_77f52e
mov edi, dword ptr [ebp - 018h]
mov edi, dword ptr [edi + 8]
and edi, edx
cmp edi, ecx
jae short loc_77f547
loc_77f52e:
test ax, ax
jne near ptr loc_77fa83
mov eax, dword ptr [ebp - 018h]
mov eax, dword ptr [eax + 8]
and eax, edx
cmp eax, ecx
jb near ptr loc_77fa83
loc_77f547:
mov eax, dword ptr [esi + 010h]
cmp dword ptr [ebp - 03Ch], eax
jbe short loc_77f552
mov dword ptr [ebp - 03Ch], eax
loc_77f552:
mov eax, dword ptr [ebp - 044h]
cmp eax, dword ptr [esi + 8]
ja near ptr loc_77fa7c
mov eax, dword ptr [ebp - 040h]
cmp eax, dword ptr [esi + 0Ch]
ja near ptr loc_77fa7c
xor eax, eax
cmp dword ptr [esi], 3
sete al
xor ecx, ecx
cmp dword ptr [ebp - 04Ch], 3
sete cl
xor edx, edx
cmp eax, ecx
mov ax, word ptr [ebx + 4]
setne dl
test ax, ax
mov dword ptr [ebp - 0Ch], edx
je short loc_77f59c
mov ecx, dword ptr [ebp - 040h]
lea edx, [ecx + 3]
mov dword ptr [ebp - 024h], ecx
shr edx, 2
jmp short loc_77f5a6
loc_77f59c:
mov edx, dword ptr [ebp - 040h]
mov dword ptr [ebp - 024h], 1
loc_77f5a6:
movzx ecx, word ptr [ebx + 8]
mov dword ptr [ebp - 014h], edx
imul edx, dword ptr [ebp - 044h]
imul edx, dword ptr [ebp - 03Ch]
cmp edx, ecx
mov dword ptr [ebp + 010h], edx
jbe short loc_77f5c1
mov edx, ecx
mov dword ptr [ebp + 010h], edx
loc_77f5c1:
db 066h,03Dh,02h,00h ; cmp ax, 2
mov ecx, dword ptr [ebp + 014h]
mov dword ptr [ebp + 0Ch], ecx
jne near ptr loc_77f7f5
cmp dword ptr [ebp - 020h], 0
je near ptr loc_77f682
xor edi, edi
cmp dword ptr [ebp + 010h], edi
jbe near ptr loc_77f67b
mov esi, ecx
inc esi
jmp short loc_77f5ee
loc_77f5eb:
mov ebx, dword ptr [ebp - 8]
loc_77f5ee:
movzx eax, byte ptr [esi + 1]
fld dword ptr ds:[unk_859a3c]
mov dword ptr [ebp + 014h], eax
movzx eax, byte ptr [esi]
fild dword ptr [ebp + 014h]
mov dword ptr [ebp + 014h], eax
mov eax, dword ptr [esi - 1]
fmul st(0), st(1)
and eax, 0FFh
test eax, eax
fstp dword ptr [ebp - 038h]
fild dword ptr [ebp + 014h]
mov dword ptr [ebp + 014h], eax
fmul st(0), st(1)
fstp dword ptr [ebp - 034h]
fild dword ptr [ebp + 014h]
jge short loc_77f629
fadd dword ptr ds:[unk_858c54]
loc_77f629:
movzx eax, byte ptr [esi + 2]
mov dword ptr [ebp + 014h], eax
mov eax, dword ptr [ebp + 8]
fmul st(0), st(1)
mov ecx, dword ptr [eax]
push 1
fstp dword ptr [ebp - 030h]
lea edx, [ebp - 038h]
fild dword ptr [ebp + 014h]
push edx
fmul st(0), st(1)
fstp dword ptr [ebp - 02Ch]
movzx edx, word ptr [ebx + 6]
add edx, edi
cmp dword ptr [ebp - 4], 0
fstp st(0)
push edx
push eax
je short loc_77f660
call dword ptr [ecx + 0178h]
jmp short loc_77f666
loc_77f660:
call dword ptr [ecx + 01B4h]
loc_77f666:
test eax, eax
jl near ptr loc_77fa88
inc edi
add esi, 4
cmp edi, dword ptr [ebp + 010h]
jb near ptr loc_77f5eb
loc_77f67b:
xor eax, eax
jmp near ptr loc_77fa88
loc_77f682:
mov eax, dword ptr [esi + 8]
cmp dword ptr [ebp - 044h], eax
jne short loc_77f6cd
mov eax, dword ptr [esi + 0Ch]
cmp dword ptr [ebp - 040h], eax
jne short loc_77f6cd
test byte ptr [ebp - 024h], 3
jne short loc_77f6cd
xor eax, eax
cmp dword ptr [ebp - 0Ch], eax
jne short loc_77f6cf
cmp dword ptr [esi + 4], 3
jne short loc_77f6cf
cmp dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp + 8]
mov esi, dword ptr [eax]
push edx
push ecx
movzx ecx, word ptr [ebx + 6]
push ecx
push eax
je short loc_77f6c2
call dword ptr [esi + 0178h]
jmp near ptr loc_77fa88
loc_77f6c2:
call dword ptr [esi + 01B4h]
jmp near ptr loc_77fa88
loc_77f6cd:
xor eax, eax
loc_77f6cf:
cmp dword ptr [ebp - 03Ch], eax
mov dword ptr [ebp + 014h], eax
mov dword ptr [ebp - 024h], eax
jbe short loc_77f67b
loc_77f6da:
cmp dword ptr [ebp - 044h], eax
mov dword ptr [ebp - 010h], eax
jbe near ptr loc_77f7d1
jmp short loc_77f6ea
loc_77f6e8:
xor eax, eax
loc_77f6ea:
cmp dword ptr [ebp - 014h], eax
mov dword ptr [ebp - 018h], eax
mov dword ptr [ebp - 020h], eax
jbe near ptr loc_77f7c0
mov edi, dword ptr [ebp + 8]
loc_77f6fc:
xor edx, edx
loc_77f6fe:
mov eax, dword ptr [ebp - 018h]
cmp eax, dword ptr [ebp - 040h]
jae short loc_77f75d
cmp dword ptr [ebp - 0Ch], 0
jne short loc_77f71e
mov eax, dword ptr [esi + 0Ch]
imul eax, dword ptr [ebp - 010h]
add eax, dword ptr [ebp - 018h]
mov ecx, dword ptr [ebp + 0Ch]
mov eax, dword ptr [ecx + eax*4]
jmp short loc_77f72d
loc_77f71e:
mov ecx, dword ptr [esi + 8]
imul ecx, eax
add ecx, dword ptr [ebp - 010h]
mov eax, dword ptr [ebp + 0Ch]
mov eax, dword ptr [eax + ecx*4]
loc_77f72d:
mov ecx, dword ptr [esi + 4]
dec ecx
mov dword ptr [ebp - 01Ch], eax
je short loc_77f746
dec ecx
je short loc_77f741
dec ecx
jne short loc_77f74e
fld dword ptr [ebp - 01Ch]
jmp short loc_77f750
loc_77f741:
fild dword ptr [ebp - 01Ch]
jmp short loc_77f750
loc_77f746:
test eax, eax
je short loc_77f74e
fld1
jmp short loc_77f750
loc_77f74e:
fldz
loc_77f750:
fstp dword ptr [ebp + edx*4 - 038h]
inc edx
inc dword ptr [ebp - 018h]
cmp edx, 4
jb short loc_77f6fe
loc_77f75d:
cmp edx, 4
jae short loc_77f772
push 4
pop ecx
sub ecx, edx
lea edi, [ebp + edx*4 - 038h]
xor eax, eax
rep stosd
mov edi, dword ptr [ebp + 8]
loc_77f772:
mov eax, dword ptr [edi]
push 1
lea ecx, [ebp - 038h]
push ecx
movzx ecx, word ptr [ebx + 6]
add ecx, dword ptr [ebp + 014h]
cmp dword ptr [ebp - 4], 0
push ecx
push edi
je short loc_77f791
call dword ptr [eax + 0178h]
jmp short loc_77f797
loc_77f791:
call dword ptr [eax + 01B4h]
loc_77f797:
test eax, eax
jl near ptr loc_77fa88
inc dword ptr [ebp + 014h]
mov eax, dword ptr [ebp + 014h]
cmp eax, dword ptr [ebp + 010h]
jae near ptr loc_77f67b
inc dword ptr [ebp - 020h]
mov eax, dword ptr [ebp - 020h]
cmp eax, dword ptr [ebp - 014h]
mov ebx, dword ptr [ebp - 8]
jb near ptr loc_77f6fc
loc_77f7c0:
inc dword ptr [ebp - 010h]
mov eax, dword ptr [ebp - 010h]
cmp eax, dword ptr [ebp - 044h]
jb near ptr loc_77f6e8
xor eax, eax
loc_77f7d1:
mov ecx, dword ptr [esi + 0Ch]
imul ecx, dword ptr [esi + 8]
mov edx, dword ptr [ebp + 0Ch]
inc dword ptr [ebp - 024h]
lea ecx, [edx + ecx*4]
mov dword ptr [ebp + 0Ch], ecx
mov ecx, dword ptr [ebp - 024h]
cmp ecx, dword ptr [ebp - 03Ch]
jb near ptr loc_77f6da
jmp near ptr loc_77f67b
loc_77f7f5:
db 066h,03Dh,01h,00h ; cmp ax, 1
jne near ptr loc_77f976
mov eax, dword ptr [esi + 8]
cmp dword ptr [ebp - 044h], eax
jne short loc_77f84a
mov eax, dword ptr [esi + 0Ch]
cmp dword ptr [ebp - 040h], eax
jne short loc_77f84a
test byte ptr [ebp - 024h], 3
jne short loc_77f84a
xor eax, eax
cmp dword ptr [ebp - 0Ch], eax
jne short loc_77f84c
cmp dword ptr [esi + 4], 2
jne short loc_77f84c
cmp dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp + 8]
mov esi, dword ptr [eax]
push edx
push ecx
movzx ecx, word ptr [ebx + 6]
push ecx
push eax
je short loc_77f83f
call dword ptr [esi + 0180h]
jmp near ptr loc_77fa88
loc_77f83f:
call dword ptr [esi + 01BCh]
jmp near ptr loc_77fa88
loc_77f84a:
xor eax, eax
loc_77f84c:
cmp dword ptr [ebp - 03Ch], eax
mov dword ptr [ebp + 014h], eax
mov dword ptr [ebp - 01Ch], eax
jbe near ptr loc_77f67b
loc_77f85b:
cmp dword ptr [ebp - 044h], eax
mov dword ptr [ebp - 010h], eax
jbe near ptr loc_77f952
jmp short loc_77f86b
loc_77f869:
xor eax, eax
loc_77f86b:
cmp dword ptr [ebp - 014h], eax
mov dword ptr [ebp - 024h], eax
mov dword ptr [ebp - 020h], eax
jbe near ptr loc_77f941
loc_77f87a:
xor edi, edi
loc_77f87c:
mov eax, dword ptr [ebp - 024h]
cmp eax, dword ptr [ebp - 040h]
jae short loc_77f8dc
cmp dword ptr [ebp - 0Ch], 0
jne short loc_77f895
mov ecx, dword ptr [esi + 0Ch]
imul ecx, dword ptr [ebp - 010h]
add ecx, eax
jmp short loc_77f89e
loc_77f895:
mov ecx, dword ptr [esi + 8]
imul ecx, eax
add ecx, dword ptr [ebp - 010h]
loc_77f89e:
mov eax, dword ptr [ebp + 0Ch]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [esi + 4]
dec ecx
mov dword ptr [ebp - 018h], eax
je short loc_77f8c8
dec ecx
je short loc_77f8c2
dec ecx
je short loc_77f8ba
and dword ptr [ebp + edi*4 - 038h], 0
jmp short loc_77f8d3
loc_77f8ba:
fld dword ptr [ebp - 018h]
call near ptr __ftol
loc_77f8c2:
mov dword ptr [ebp + edi*4 - 038h], eax
jmp short loc_77f8d3
loc_77f8c8:
xor ecx, ecx
test eax, eax
setne cl
mov dword ptr [ebp + edi*4 - 038h], ecx
loc_77f8d3:
inc edi
inc dword ptr [ebp - 024h]
cmp edi, 4
jb short loc_77f87c
loc_77f8dc:
cmp edi, 4
jae short loc_77f8f0
push 4
lea edx, [ebp + edi*4 - 038h]
pop ecx
sub ecx, edi
xor eax, eax
mov edi, edx
rep stosd
loc_77f8f0:
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [eax]
push 1
lea edx, [ebp - 038h]
push edx
movzx edx, word ptr [ebx + 6]
add edx, dword ptr [ebp + 014h]
cmp dword ptr [ebp - 4], 0
push edx
push eax
je short loc_77f912
call dword ptr [ecx + 0180h]
jmp short loc_77f918
loc_77f912:
call dword ptr [ecx + 01BCh]
loc_77f918:
test eax, eax
jl near ptr loc_77fa88
inc dword ptr [ebp + 014h]
mov eax, dword ptr [ebp + 014h]
cmp eax, dword ptr [ebp + 010h]
jae near ptr loc_77f67b
inc dword ptr [ebp - 020h]
mov eax, dword ptr [ebp - 020h]
cmp eax, dword ptr [ebp - 014h]
mov ebx, dword ptr [ebp - 8]
jb near ptr loc_77f87a
loc_77f941:
inc dword ptr [ebp - 010h]
mov eax, dword ptr [ebp - 010h]
cmp eax, dword ptr [ebp - 044h]
jb near ptr loc_77f869
xor eax, eax
loc_77f952:
mov ecx, dword ptr [esi + 0Ch]
imul ecx, dword ptr [esi + 8]
mov edx, dword ptr [ebp + 0Ch]
inc dword ptr [ebp - 01Ch]
lea ecx, [edx + ecx*4]
mov dword ptr [ebp + 0Ch], ecx
mov ecx, dword ptr [ebp - 01Ch]
cmp ecx, dword ptr [ebp - 03Ch]
jb near ptr loc_77f85b
jmp near ptr loc_77f67b
loc_77f976:
test ax, ax
jne near ptr loc_77f67b
cmp dword ptr [ebp - 0Ch], 0
jne short loc_77f9be
mov eax, dword ptr [esi + 8]
cmp dword ptr [ebp - 044h], eax
jne short loc_77f9be
mov eax, dword ptr [esi + 0Ch]
cmp dword ptr [ebp - 040h], eax
jne short loc_77f9be
cmp dword ptr [ebp - 4], 0
mov eax, dword ptr [ebp + 8]
mov esi, dword ptr [eax]
push edx
push ecx
movzx ecx, word ptr [ebx + 6]
push ecx
push eax
je short loc_77f9b3
call dword ptr [esi + 0188h]
jmp near ptr loc_77fa88
loc_77f9b3:
call dword ptr [esi + 01C4h]
jmp near ptr loc_77fa88
loc_77f9be:
xor eax, eax
cmp dword ptr [ebp - 03Ch], eax
mov dword ptr [ebp + 014h], eax
mov dword ptr [ebp - 024h], eax
jbe near ptr loc_77f67b
jmp short loc_77f9d3
loc_77f9d1:
xor eax, eax
loc_77f9d3:
cmp dword ptr [ebp - 044h], eax
mov dword ptr [ebp - 010h], eax
jbe short loc_77fa58
loc_77f9db:
and dword ptr [ebp - 014h], 0
cmp dword ptr [ebp - 040h], 0
jbe short loc_77fa4d
mov edi, dword ptr [ebp + 8]
loc_77f9e8:
cmp dword ptr [ebp - 0Ch], 0
mov ecx, dword ptr [ebp + 0Ch]
jne short loc_77f9fd
mov eax, dword ptr [esi + 0Ch]
imul eax, dword ptr [ebp - 010h]
add eax, dword ptr [ebp - 014h]
jmp short loc_77fa07
loc_77f9fd:
mov eax, dword ptr [esi + 8]
imul eax, dword ptr [ebp - 014h]
add eax, dword ptr [ebp - 010h]
loc_77fa07:
lea eax, [ecx + eax*4]
mov ecx, dword ptr [edi]
push 1
push eax
movzx eax, word ptr [ebx + 6]
add eax, dword ptr [ebp + 014h]
cmp dword ptr [ebp - 4], 0
push eax
push edi
je short loc_77fa26
call dword ptr [ecx + 0188h]
jmp short loc_77fa2c
loc_77fa26:
call dword ptr [ecx + 01C4h]
loc_77fa2c:
test eax, eax
jl short loc_77fa88
inc dword ptr [ebp + 014h]
mov eax, dword ptr [ebp + 014h]
cmp eax, dword ptr [ebp + 010h]
jae near ptr loc_77f67b
inc dword ptr [ebp - 014h]
mov eax, dword ptr [ebp - 014h]
cmp eax, dword ptr [ebp - 040h]
mov ebx, dword ptr [ebp - 8]
jb short loc_77f9e8
loc_77fa4d:
inc dword ptr [ebp - 010h]
mov eax, dword ptr [ebp - 010h]
cmp eax, dword ptr [ebp - 044h]
jb short loc_77f9db
loc_77fa58:
mov eax, dword ptr [esi + 0Ch]
imul eax, dword ptr [esi + 8]
mov ecx, dword ptr [ebp + 0Ch]
inc dword ptr [ebp - 024h]
lea eax, [ecx + eax*4]
mov dword ptr [ebp + 0Ch], eax
mov eax, dword ptr [ebp - 024h]
cmp eax, dword ptr [ebp - 03Ch]
jb near ptr loc_77f9d1
jmp near ptr loc_77f67b
loc_77fa7c:
mov eax, 08876086Ch
jmp short loc_77fa88
loc_77fa83:
mov eax, 088760B59h
loc_77fa88:
pop edi
pop ebx
loc_77fa8a:
pop esi
leave
ret 010h
.text ends
end
