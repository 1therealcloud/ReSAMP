.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol:near
extern sub_77f21d:near
extern sub_77f23d:near
public sub_77fa8f
public loc_77faa4
public loc_77faae
public loc_77fae4
public loc_77faeb
public loc_77fb22
public loc_77fb2a
public loc_77fb56
public loc_77fb6c
public loc_77fb7e
public loc_77fbcb
public loc_77fbd9
public loc_77fbed
public loc_77fc05
public loc_77fc28
public loc_77fc34
public loc_77fc49
public loc_77fc4e
public loc_77fc6b
public loc_77fc77
public loc_77fc8b
public loc_77fc90
public loc_77fc98
public loc_77fc9a
public loc_77fca7
public loc_77fcb9
public loc_77fcdb
public loc_77fce1
public loc_77fd03
public loc_77fd14
public loc_77fd27
public loc_77fd2e
public loc_77fd42
public loc_77fd61
public loc_77fd6d
public loc_77fd82
public loc_77fd84
public loc_77fd9d
public loc_77fda6
public loc_77fdc2
public loc_77fdca
public loc_77fdd0
public loc_77fddb
public loc_77fde4
public loc_77fdf9
public loc_77fe1b
public loc_77fe21
public loc_77fe47
public loc_77fe58
public loc_77fe70
public loc_77fe87
public loc_77fea4
public loc_77feab
public loc_77feb2
public loc_77fec5
public loc_77fecd
public loc_77fef4
public loc_77fefa
public loc_77ff13
public loc_77ff1b
public loc_77ff33
public loc_77ff3a
public loc_77ff3f
public loc_77ff41
.text segment byte public use32 'CODE'
sub_77fa8f:
push ebp
mov ebp, esp
sub esp, 058h
push edi
xor edi, edi
cmp dword ptr [ebp + 8], edi
mov edx, ecx
je short loc_77faa4
cmp dword ptr [ebp + 014h], edi
jne short loc_77faae
loc_77faa4:
mov eax, 08876086Ch
jmp near ptr loc_77ff41
loc_77faae:
lea eax, [ebp - 030h]
push eax
mov ecx, edx
call near ptr sub_77f21d
cmp eax, edi
jl near ptr loc_77ff41
push ebx
push esi
mov esi, dword ptr [ebp - 030h]
mov eax, dword ptr [esi + 8]
mov ecx, 0FFFF0000h
and eax, ecx
cmp eax, 0FFFE0000h
je short loc_77fae4
cmp eax, ecx
jne near ptr loc_77ff3a
mov dword ptr [ebp - 020h], edi
jmp short loc_77faeb
loc_77fae4:
mov dword ptr [ebp - 020h], 1
loc_77faeb:
push edi
lea eax, [ebp - 034h]
push eax
lea eax, [ebp - 4]
push eax
push dword ptr [ebp + 0Ch]
mov ecx, edx
call near ptr sub_77f23d
cmp eax, edi
jl near ptr loc_77ff3f
mov eax, dword ptr [ebp - 034h]
movzx edx, word ptr [eax]
cmp edx, 3
movzx ecx, word ptr [eax + 8]
mov dword ptr [ebp - 048h], ecx
je short loc_77fb22
movzx ecx, word ptr [eax + 4]
movzx eax, word ptr [eax + 6]
jmp short loc_77fb2a
loc_77fb22:
movzx ecx, word ptr [eax + 6]
movzx eax, word ptr [eax + 4]
loc_77fb2a:
mov dword ptr [ebp - 04Ch], eax
mov eax, dword ptr [ebp - 4]
mov di, word ptr [eax + 4]
cmp di, 2
mov dword ptr [ebp - 050h], ecx
je short loc_77fb6c
cmp di, 1
mov ecx, 0FFFFh
mov eax, 0200h
jne short loc_77fb56
mov ebx, dword ptr [esi + 8]
and ebx, ecx
cmp ebx, eax
jae short loc_77fb6c
loc_77fb56:
test di, di
jne near ptr loc_77ff3a
mov esi, dword ptr [esi + 8]
and esi, ecx
cmp esi, eax
jb near ptr loc_77ff3a
loc_77fb6c:
mov ecx, dword ptr [ebp + 010h]
mov eax, dword ptr [ecx + 010h]
mov ebx, dword ptr [ebp - 048h]
cmp ebx, eax
jbe short loc_77fb7e
mov ebx, eax
mov dword ptr [ebp - 048h], ebx
loc_77fb7e:
mov eax, dword ptr [ebp - 050h]
cmp eax, dword ptr [ecx + 8]
ja near ptr loc_77ff33
mov esi, dword ptr [ebp - 04Ch]
cmp esi, dword ptr [ecx + 0Ch]
ja near ptr loc_77ff33
xor eax, eax
cmp dword ptr [ecx], 3
sete al
xor ecx, ecx
cmp edx, 3
sete cl
xor edx, edx
cmp eax, ecx
setne dl
xor ecx, ecx
cmp di, cx
mov dword ptr [ebp - 030h], edx
je short loc_77fbcb
add esi, 3
shr esi, 2
mov edx, esi
imul edx, dword ptr [ebp - 050h]
mov dword ptr [ebp - 01Ch], edx
imul edx, ebx
jmp short loc_77fbd9
loc_77fbcb:
mov eax, esi
imul eax, dword ptr [ebp - 050h]
mov dword ptr [ebp - 01Ch], eax
imul eax, ebx
mov edx, eax
loc_77fbd9:
mov eax, dword ptr [ebp - 4]
movzx eax, word ptr [eax + 8]
cmp edx, eax
mov dword ptr [ebp - 010h], esi
mov dword ptr [ebp - 8], edx
jbe short loc_77fbed
mov dword ptr [ebp - 8], eax
loc_77fbed:
cmp di, 2
jne near ptr loc_77fd2e
cmp ebx, ecx
mov dword ptr [ebp + 0Ch], ecx
mov dword ptr [ebp - 02Ch], ecx
jbe near ptr loc_77fd27
loc_77fc05:
mov eax, dword ptr [ebp + 014h]
mov eax, dword ptr [eax]
cmp eax, ecx
mov dword ptr [ebp - 018h], eax
jne short loc_77fc28
mov eax, dword ptr [ebp - 01Ch]
add dword ptr [ebp + 0Ch], eax
mov eax, dword ptr [ebp + 0Ch]
cmp eax, dword ptr [ebp - 8]
jae near ptr loc_77fd27
jmp near ptr loc_77fd14
loc_77fc28:
cmp dword ptr [ebp - 050h], ecx
mov dword ptr [ebp - 0Ch], ecx
jbe near ptr loc_77fd14
loc_77fc34:
cmp dword ptr [ebp - 010h], ecx
mov dword ptr [ebp - 014h], ecx
mov dword ptr [ebp - 028h], ecx
jbe near ptr loc_77fd03
mov esi, dword ptr [ebp + 010h]
mov ebx, dword ptr [ebp + 8]
loc_77fc49:
mov edi, dword ptr [ebp - 018h]
xor edx, edx
loc_77fc4e:
mov eax, dword ptr [ebp - 014h]
cmp eax, dword ptr [ebp - 04Ch]
jae short loc_77fca7
cmp dword ptr [ebp - 030h], 0
jne short loc_77fc6b
mov eax, dword ptr [esi + 0Ch]
imul eax, dword ptr [ebp - 0Ch]
add eax, dword ptr [ebp - 014h]
mov eax, dword ptr [edi + eax*4]
jmp short loc_77fc77
loc_77fc6b:
mov ecx, dword ptr [esi + 8]
imul ecx, eax
add ecx, dword ptr [ebp - 0Ch]
mov eax, dword ptr [edi + ecx*4]
loc_77fc77:
mov ecx, dword ptr [esi + 4]
dec ecx
mov dword ptr [ebp - 024h], eax
je short loc_77fc90
dec ecx
je short loc_77fc8b
dec ecx
jne short loc_77fc98
fld dword ptr [ebp - 024h]
jmp short loc_77fc9a
loc_77fc8b:
fild dword ptr [ebp - 024h]
jmp short loc_77fc9a
loc_77fc90:
test eax, eax
je short loc_77fc98
fld1
jmp short loc_77fc9a
loc_77fc98:
fldz
loc_77fc9a:
fstp dword ptr [ebp + edx*4 - 044h]
inc edx
inc dword ptr [ebp - 014h]
cmp edx, 4
jb short loc_77fc4e
loc_77fca7:
cmp edx, 4
jae short loc_77fcb9
push 4
pop ecx
sub ecx, edx
lea edi, [ebp + edx*4 - 044h]
xor eax, eax
rep stosd
loc_77fcb9:
mov eax, dword ptr [ebx]
push 1
lea ecx, [ebp - 044h]
push ecx
mov ecx, dword ptr [ebp - 4]
movzx ecx, word ptr [ecx + 6]
add ecx, dword ptr [ebp + 0Ch]
cmp dword ptr [ebp - 020h], 0
push ecx
push ebx
je short loc_77fcdb
call dword ptr [eax + 0178h]
jmp short loc_77fce1
loc_77fcdb:
call dword ptr [eax + 01B4h]
loc_77fce1:
test eax, eax
jl near ptr loc_77ff3f
inc dword ptr [ebp + 0Ch]
mov eax, dword ptr [ebp + 0Ch]
cmp eax, dword ptr [ebp - 8]
jae short loc_77fd27
inc dword ptr [ebp - 028h]
mov eax, dword ptr [ebp - 028h]
cmp eax, dword ptr [ebp - 010h]
jb near ptr loc_77fc49
loc_77fd03:
inc dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 0Ch]
xor ecx, ecx
cmp eax, dword ptr [ebp - 050h]
jb near ptr loc_77fc34
loc_77fd14:
inc dword ptr [ebp - 02Ch]
mov eax, dword ptr [ebp - 02Ch]
add dword ptr [ebp + 014h], 4
cmp eax, dword ptr [ebp - 048h]
jb near ptr loc_77fc05
loc_77fd27:
xor eax, eax
jmp near ptr loc_77ff3f
loc_77fd2e:
cmp di, 1
jne near ptr loc_77fe70
cmp ebx, ecx
mov dword ptr [ebp + 0Ch], ecx
mov dword ptr [ebp - 024h], ecx
jbe short loc_77fd27
loc_77fd42:
mov eax, dword ptr [ebp + 014h]
mov eax, dword ptr [eax]
cmp eax, ecx
mov dword ptr [ebp - 018h], eax
jne short loc_77fd61
mov eax, dword ptr [ebp - 01Ch]
add dword ptr [ebp + 0Ch], eax
mov eax, dword ptr [ebp + 0Ch]
cmp eax, dword ptr [ebp - 8]
jae short loc_77fd27
jmp near ptr loc_77fe58
loc_77fd61:
cmp dword ptr [ebp - 050h], ecx
mov dword ptr [ebp - 0Ch], ecx
jbe near ptr loc_77fe58
loc_77fd6d:
cmp dword ptr [ebp - 010h], ecx
mov dword ptr [ebp - 02Ch], ecx
mov dword ptr [ebp - 028h], ecx
jbe near ptr loc_77fe47
mov ebx, dword ptr [ebp + 8]
mov edi, dword ptr [ebp + 010h]
loc_77fd82:
xor esi, esi
loc_77fd84:
mov eax, dword ptr [ebp - 02Ch]
cmp eax, dword ptr [ebp - 04Ch]
jae short loc_77fde4
cmp dword ptr [ebp - 030h], 0
jne short loc_77fd9d
mov ecx, dword ptr [edi + 0Ch]
imul ecx, dword ptr [ebp - 0Ch]
add ecx, eax
jmp short loc_77fda6
loc_77fd9d:
mov ecx, dword ptr [edi + 8]
imul ecx, eax
add ecx, dword ptr [ebp - 0Ch]
loc_77fda6:
mov eax, dword ptr [ebp - 018h]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [edi + 4]
dec ecx
mov dword ptr [ebp - 014h], eax
je short loc_77fdd0
dec ecx
je short loc_77fdca
dec ecx
je short loc_77fdc2
and dword ptr [ebp + esi*4 - 044h], 0
jmp short loc_77fddb
loc_77fdc2:
fld dword ptr [ebp - 014h]
call near ptr __ftol
loc_77fdca:
mov dword ptr [ebp + esi*4 - 044h], eax
jmp short loc_77fddb
loc_77fdd0:
xor ecx, ecx
test eax, eax
setne cl
mov dword ptr [ebp + esi*4 - 044h], ecx
loc_77fddb:
inc esi
inc dword ptr [ebp - 02Ch]
cmp esi, 4
jb short loc_77fd84
loc_77fde4:
cmp esi, 4
jae short loc_77fdf9
push 4
pop ecx
sub ecx, esi
lea edi, [ebp + esi*4 - 044h]
xor eax, eax
rep stosd
mov edi, dword ptr [ebp + 010h]
loc_77fdf9:
mov eax, dword ptr [ebx]
push 1
lea ecx, [ebp - 044h]
push ecx
mov ecx, dword ptr [ebp - 4]
movzx ecx, word ptr [ecx + 6]
add ecx, dword ptr [ebp + 0Ch]
cmp dword ptr [ebp - 020h], 0
push ecx
push ebx
je short loc_77fe1b
call dword ptr [eax + 0180h]
jmp short loc_77fe21
loc_77fe1b:
call dword ptr [eax + 01BCh]
loc_77fe21:
test eax, eax
jl near ptr loc_77ff3f
inc dword ptr [ebp + 0Ch]
mov eax, dword ptr [ebp + 0Ch]
cmp eax, dword ptr [ebp - 8]
jae near ptr loc_77fd27
inc dword ptr [ebp - 028h]
mov eax, dword ptr [ebp - 028h]
cmp eax, dword ptr [ebp - 010h]
jb near ptr loc_77fd82
loc_77fe47:
inc dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 0Ch]
xor ecx, ecx
cmp eax, dword ptr [ebp - 050h]
jb near ptr loc_77fd6d
loc_77fe58:
inc dword ptr [ebp - 024h]
mov eax, dword ptr [ebp - 024h]
add dword ptr [ebp + 014h], 4
cmp eax, dword ptr [ebp - 048h]
jb near ptr loc_77fd42
jmp near ptr loc_77fd27
loc_77fe70:
cmp di, cx
jne near ptr loc_77fd27
cmp ebx, ecx
mov dword ptr [ebp + 0Ch], ecx
mov dword ptr [ebp - 02Ch], ecx
jbe near ptr loc_77fd27
loc_77fe87:
mov eax, dword ptr [ebp + 014h]
mov esi, dword ptr [eax]
cmp esi, ecx
jne short loc_77fea4
mov eax, dword ptr [ebp + 0Ch]
add eax, dword ptr [ebp - 01Ch]
cmp eax, dword ptr [ebp - 8]
mov dword ptr [ebp + 0Ch], eax
jae near ptr loc_77fd27
jmp short loc_77ff1b
loc_77fea4:
xor ebx, ebx
cmp dword ptr [ebp - 050h], ecx
jbe short loc_77ff1b
loc_77feab:
xor edi, edi
cmp dword ptr [ebp - 04Ch], ecx
jbe short loc_77ff13
loc_77feb2:
cmp dword ptr [ebp - 030h], 0
mov eax, dword ptr [ebp + 010h]
jne short loc_77fec5
mov eax, dword ptr [eax + 0Ch]
imul eax, ebx
add eax, edi
jmp short loc_77fecd
loc_77fec5:
mov eax, dword ptr [eax + 8]
imul eax, edi
add eax, ebx
loc_77fecd:
mov ecx, dword ptr [ebp + 8]
mov ecx, dword ptr [ecx]
lea eax, [esi + eax*4]
push 1
push eax
mov eax, dword ptr [ebp - 4]
movzx eax, word ptr [eax + 6]
add eax, dword ptr [ebp + 0Ch]
cmp dword ptr [ebp - 020h], 0
push eax
push dword ptr [ebp + 8]
je short loc_77fef4
call dword ptr [ecx + 0188h]
jmp short loc_77fefa
loc_77fef4:
call dword ptr [ecx + 01C4h]
loc_77fefa:
test eax, eax
jl short loc_77ff3f
inc dword ptr [ebp + 0Ch]
mov eax, dword ptr [ebp + 0Ch]
cmp eax, dword ptr [ebp - 8]
jae near ptr loc_77fd27
inc edi
cmp edi, dword ptr [ebp - 04Ch]
jb short loc_77feb2
loc_77ff13:
inc ebx
xor ecx, ecx
cmp ebx, dword ptr [ebp - 050h]
jb short loc_77feab
loc_77ff1b:
inc dword ptr [ebp - 02Ch]
mov eax, dword ptr [ebp - 02Ch]
add dword ptr [ebp + 014h], 4
cmp eax, dword ptr [ebp - 048h]
jb near ptr loc_77fe87
jmp near ptr loc_77fd27
loc_77ff33:
mov eax, 08876086Ch
jmp short loc_77ff3f
loc_77ff3a:
mov eax, 088760B59h
loc_77ff3f:
pop esi
pop ebx
loc_77ff41:
pop edi
leave
ret 010h
.text ends
end
