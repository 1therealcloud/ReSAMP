.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7eaab0
public loc_7eab1a
public loc_7eab47
public loc_7eab54
public loc_7eab5f
public loc_7eab6b
public loc_7eab79
public loc_7eab7e
public loc_7eab87
public loc_7eab95
public loc_7eaba2
public loc_7eabaf
public loc_7eabca
public loc_7eabda
public loc_7eabec
public loc_7eabfd
public loc_7eac01
public loc_7eac2d
public loc_7eac9d
public loc_7eacaf
public loc_7eacd1
public loc_7eacd9
public loc_7ead00
public loc_7ead2c
public loc_7ead3f
public loc_7eadcb
public loc_7eadd4
public loc_7eade8
public loc_7eae14
public loc_7eae35
public loc_7eae55
public loc_7eae5c
public loc_7eae78
public loc_7eae94
public loc_7eaea3
public loc_7eaeab
public loc_7eaecc
public loc_7eaeee
public loc_7eaf02
public loc_7eaf2b
public loc_7eaf4e
.text segment byte public use32 'CODE'
sub_7eaab0:
sub esp, 0FCh
push ebx
mov ebx, dword ptr [esp + 0104h]
push ebp
push esi
mov esi, dword ptr [esp + 0110h]
xor ebp, ebp
push edi
mov dword ptr [esp + 050h], ebp
mov dword ptr [esp + 054h], ebp
mov dword ptr [esp + 058h], ebp
mov dword ptr [esp + 05Ch], ebp
mov dword ptr [esp + 060h], ebp
mov dword ptr [esp + 064h], ebp
mov dword ptr [esp + 068h], ebp
mov dword ptr [esp + 06Ch], ebp
mov dword ptr [esp + 070h], ebp
mov dword ptr [esp + 074h], ebp
mov dword ptr [esp + 078h], ebp
mov dword ptr [esp + 07Ch], ebp
mov dword ptr [esp + 080h], ebp
mov dword ptr [esp + 084h], ebp
mov dword ptr [esp + 088h], ebp
mov dword ptr [esp + 08Ch], ebp
mov ecx, ebx
mov edx, esi
loc_7eab1a:
mov eax, dword ptr [ecx]
add ecx, 4
mov edi, dword ptr [esp + eax*4 + 050h]
lea eax, [esp + eax*4 + 050h]
inc edi
dec edx
mov dword ptr [eax], edi
jne short loc_7eab1a
mov eax, dword ptr [esp + 050h]
mov edx, dword ptr [esp + 0128h]
cmp eax, esi
jne short loc_7eab54
mov ecx, dword ptr [esp + 0124h]
mov dword ptr [ecx], ebp
mov dword ptr [edx], ebp
loc_7eab47:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0FCh
ret
loc_7eab54:
mov eax, dword ptr [edx]
mov ecx, 1
mov dword ptr [esp + 010h], eax
loc_7eab5f:
cmp dword ptr [esp + ecx*4 + 050h], ebp
jne short loc_7eab6b
inc ecx
cmp ecx, 0Fh
jbe short loc_7eab5f
loc_7eab6b:
cmp eax, ecx
mov dword ptr [esp + 014h], ecx
jae short loc_7eab79
mov dword ptr [esp + 010h], ecx
mov eax, ecx
loc_7eab79:
mov esi, 0Fh
loc_7eab7e:
cmp dword ptr [esp + esi*4 + 050h], ebp
jne short loc_7eab87
dec esi
jne short loc_7eab7e
loc_7eab87:
cmp eax, esi
mov dword ptr [esp + 028h], esi
jbe short loc_7eab95
mov dword ptr [esp + 010h], esi
mov eax, esi
loc_7eab95:
mov dword ptr [edx], eax
mov edx, 1
shl edx, cl
cmp ecx, esi
jae short loc_7eabaf
loc_7eaba2:
sub edx, dword ptr [esp + ecx*4 + 050h]
js short loc_7eabca
inc ecx
add edx, edx
cmp ecx, esi
jb short loc_7eaba2
loc_7eabaf:
lea ecx, [esi*4]
mov dword ptr [esp + 030h], ecx
lea edi, [esp + ecx*1 + 050h]
mov ecx, dword ptr [esp + ecx*1 + 050h]
sub edx, ecx
mov dword ptr [esp + 04Ch], edx
jns short loc_7eabda
loc_7eabca:
pop edi
pop esi
pop ebp
mov eax, 0FFFFFFFDh
pop ebx
add esp, 0FCh
ret
loc_7eabda:
add ecx, edx
mov dword ptr [esp + 094h], ebp
mov dword ptr [edi], ecx
xor ecx, ecx
dec esi
je short loc_7eabfd
xor edi, edi
loc_7eabec:
add ecx, dword ptr [esp + edi*1 + 054h]
add edi, 4
dec esi
mov dword ptr [esp + edi*1 + 094h], ecx
jne short loc_7eabec
loc_7eabfd:
mov esi, ebx
xor edi, edi
loc_7eac01:
mov ecx, dword ptr [esi]
add esi, 4
cmp ecx, ebp
mov dword ptr [esp + 020h], esi
je short loc_7eac2d
mov esi, dword ptr [esp + ecx*4 + 090h]
mov ebx, dword ptr [esp + 0134h]
lea ecx, [esp + ecx*4 + 090h]
mov dword ptr [ebx + esi*4], edi
inc esi
mov dword ptr [ecx], esi
mov esi, dword ptr [esp + 020h]
loc_7eac2d:
mov ecx, dword ptr [esp + 0114h]
inc edi
cmp edi, ecx
jb short loc_7eac01
mov ecx, dword ptr [esp + 030h]
mov esi, dword ptr [esp + 028h]
mov ebx, eax
xor edi, edi
mov ecx, dword ptr [esp + ecx*1 + 090h]
mov dword ptr [esp + 02Ch], ebp
mov dword ptr [esp + 0114h], ecx
mov ecx, dword ptr [esp + 0134h]
mov dword ptr [esp + 020h], ecx
mov ecx, dword ptr [esp + 014h]
neg ebx
cmp ecx, esi
mov dword ptr [esp + 090h], ebp
mov dword ptr [esp + 018h], 0FFFFFFFFh
mov dword ptr [esp + 0D0h], edi
mov dword ptr [esp + 030h], edi
jg near ptr loc_7eaf2b
mov esi, dword ptr [esp + 038h]
lea edx, [ecx - 1]
mov dword ptr [esp + 040h], edx
lea edx, [esp + ecx*4 + 050h]
mov dword ptr [esp + 024h], edx
loc_7eac9d:
mov edx, dword ptr [esp + 024h]
mov edx, dword ptr [edx]
test edx, edx
mov dword ptr [esp + 01Ch], edx
je near ptr loc_7eaf02
loc_7eacaf:
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 014h]
dec ecx
mov dword ptr [esp + 01Ch], ecx
lea ecx, [ebx + eax*1]
cmp edx, ecx
jle near ptr loc_7eade8
mov dword ptr [esp + 03Ch], ecx
mov ecx, ebx
sub ecx, eax
jmp short loc_7eacd9
loc_7eacd1:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 044h]
loc_7eacd9:
mov ebp, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 028h]
inc ebp
add ebx, eax
mov dword ptr [esp + 018h], ebp
mov ebp, dword ptr [esp + 03Ch]
sub edx, ebx
add ecx, eax
add ebp, eax
cmp edx, eax
mov dword ptr [esp + 044h], ecx
mov dword ptr [esp + 03Ch], ebp
jbe short loc_7ead00
mov edx, eax
loc_7ead00:
mov ecx, dword ptr [esp + 014h]
mov ebp, dword ptr [esp + 01Ch]
sub ecx, ebx
mov eax, 1
shl eax, cl
lea edi, [ebp + 1]
cmp eax, edi
jbe short loc_7ead3f
or edi, 0FFFFFFFFh
sub edi, ebp
mov ebp, dword ptr [esp + 024h]
add eax, edi
cmp ecx, edx
jae short loc_7ead3f
inc ecx
cmp ecx, edx
jae short loc_7ead3f
loc_7ead2c:
mov edi, dword ptr [ebp + 4]
add ebp, 4
add eax, eax
cmp eax, edi
jbe short loc_7ead3f
sub eax, edi
inc ecx
cmp ecx, edx
jb short loc_7ead2c
loc_7ead3f:
mov eax, dword ptr [esp + 0130h]
mov edi, 1
shl edi, cl
mov eax, dword ptr [eax]
lea edx, [eax + edi*1]
cmp edx, 05A0h
ja near ptr loc_7eaf4e
mov ebp, dword ptr [esp + 012Ch]
lea ebp, [ebp + eax*8]
mov eax, dword ptr [esp + 018h]
mov dword ptr [esp + 030h], ebp
lea eax, [esp + eax*4 + 0D0h]
mov dword ptr [esp + 048h], eax
mov dword ptr [eax], ebp
mov eax, dword ptr [esp + 0130h]
mov dword ptr [eax], edx
mov eax, dword ptr [esp + 018h]
test eax, eax
je short loc_7eadcb
mov esi, dword ptr [esp + 02Ch]
mov byte ptr [esp + 034h], cl
mov ecx, dword ptr [esp + 044h]
mov dword ptr [esp + eax*4 + 090h], esi
mov dl, byte ptr [esp + 010h]
mov eax, esi
shr eax, cl
mov ecx, dword ptr [esp + 048h]
mov esi, ebp
mov byte ptr [esp + 035h], dl
mov edx, dword ptr [esp + 034h]
mov ecx, dword ptr [ecx - 4]
sub esi, ecx
sar esi, 3
sub esi, eax
mov dword ptr [ecx + eax*8], edx
mov dword ptr [ecx + eax*8 + 4], esi
jmp short loc_7eadd4
loc_7eadcb:
mov eax, dword ptr [esp + 0124h]
mov dword ptr [eax], ebp
loc_7eadd4:
mov ecx, dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 014h]
cmp eax, ecx
jg near ptr loc_7eacd1
mov ebp, dword ptr [esp + 02Ch]
loc_7eade8:
mov edx, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 0134h]
mov al, dl
sub al, bl
mov byte ptr [esp + 035h], al
mov eax, dword ptr [esp + 0114h]
lea ecx, [ecx + eax*4]
mov eax, dword ptr [esp + 020h]
cmp eax, ecx
jb short loc_7eae14
mov byte ptr [esp + 034h], 0C0h
jmp short loc_7eae5c
loc_7eae14:
mov esi, dword ptr [eax]
mov ecx, dword ptr [esp + 0118h]
cmp esi, ecx
jae short loc_7eae35
cmp esi, 0100h
sbb cl, cl
and cl, 0A0h
add cl, 060h
mov byte ptr [esp + 034h], cl
jmp short loc_7eae55
loc_7eae35:
sub esi, ecx
mov ecx, dword ptr [esp + 0120h]
shl esi, 2
mov cl, byte ptr [esi + ecx*1]
add cl, 050h
mov byte ptr [esp + 034h], cl
mov ecx, dword ptr [esp + 011Ch]
mov esi, dword ptr [esi + ecx*1]
loc_7eae55:
add eax, 4
mov dword ptr [esp + 020h], eax
loc_7eae5c:
mov ecx, edx
mov edx, 1
sub ecx, ebx
mov eax, ebp
shl edx, cl
mov ecx, ebx
shr eax, cl
cmp eax, edi
jae short loc_7eae94
mov ecx, dword ptr [esp + 030h]
lea ecx, [ecx + eax*8]
loc_7eae78:
mov ebp, dword ptr [esp + 034h]
mov dword ptr [ecx + 4], esi
mov dword ptr [ecx], ebp
lea ebp, [edx*8]
add eax, edx
add ecx, ebp
cmp eax, edi
jb short loc_7eae78
mov ebp, dword ptr [esp + 02Ch]
loc_7eae94:
mov ecx, dword ptr [esp + 040h]
mov eax, 1
shl eax, cl
db 085h,0C5h ; test ebp, eax
je short loc_7eaeab
loc_7eaea3:
xor ebp, eax
shr eax, 1
db 085h,0C5h ; test ebp, eax
jne short loc_7eaea3
loc_7eaeab:
mov edx, 1
mov ecx, ebx
shl edx, cl
xor ebp, eax
mov eax, dword ptr [esp + 018h]
mov dword ptr [esp + 02Ch], ebp
mov ecx, dword ptr [esp + eax*4 + 090h]
dec edx
and edx, ebp
cmp edx, ecx
je short loc_7eaeee
loc_7eaecc:
mov edx, dword ptr [esp + 010h]
dec eax
sub ebx, edx
mov edx, 1
mov ecx, ebx
shl edx, cl
mov ecx, dword ptr [esp + eax*4 + 090h]
dec edx
and edx, ebp
cmp edx, ecx
jne short loc_7eaecc
mov dword ptr [esp + 018h], eax
loc_7eaeee:
mov eax, dword ptr [esp + 01Ch]
test eax, eax
mov eax, dword ptr [esp + 010h]
jne near ptr loc_7eacaf
mov ecx, dword ptr [esp + 014h]
loc_7eaf02:
mov edx, dword ptr [esp + 024h]
inc ecx
add edx, 4
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 024h], edx
mov edx, dword ptr [esp + 040h]
inc edx
mov dword ptr [esp + 040h], edx
mov edx, dword ptr [esp + 028h]
cmp ecx, edx
jle near ptr loc_7eac9d
mov edx, dword ptr [esp + 04Ch]
loc_7eaf2b:
test edx, edx
je near ptr loc_7eab47
cmp dword ptr [esp + 028h], 1
je near ptr loc_7eab47
pop edi
pop esi
pop ebp
mov eax, 0FFFFFFFBh
pop ebx
add esp, 0FCh
ret
loc_7eaf4e:
pop edi
pop esi
pop ebp
mov eax, 0FFFFFFFCh
pop ebx
add esp, 0FCh
ret
db 090h,090h
.text ends
end
