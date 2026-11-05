.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d9bd0
public loc_7d9bf4
public loc_7d9bf6
public loc_7d9c51
public loc_7d9c73
public loc_7d9c78
public loc_7d9c91
public loc_7d9cc6
public loc_7d9cf2
public loc_7d9cf5
public loc_7d9d0b
public loc_7d9d39
public loc_7d9d5c
public loc_7d9d5d
public loc_7d9d71
public loc_7d9d75
public loc_7d9d84
public loc_7d9da1
public loc_7d9daf
public loc_7d9db2
public loc_7d9dce
public loc_7d9deb
public loc_7d9dff
public loc_7d9e06
public loc_7d9e17
public loc_7d9e29
public loc_7d9e5d
public loc_7d9e82
public loc_7d9e85
public loc_7d9ea2
public loc_7d9ec1
public loc_7d9eff
public loc_7d9f06
public loc_7d9f3b
public loc_7d9f49
public loc_7d9f5a
.text segment byte public use32 'CODE'
sub_7d9bd0:
push ecx
mov edx, dword ptr [esp + 8]
push ebx
push ebp
push esi
mov al, byte ptr [edx + 8]
mov esi, dword ptr [edx]
test al, al
push edi
jne near ptr loc_7d9e29
mov ecx, dword ptr [esp + 020h]
test ecx, ecx
je short loc_7d9bf4
mov bx, word ptr [ecx + 8]
jmp short loc_7d9bf6
loc_7d9bf4:
xor ebx, ebx
loc_7d9bf6:
mov al, byte ptr [edx + 9]
mov ebp, dword ptr [esp + 01Ch]
cmp al, 8
jae near ptr loc_7d9d84
and eax, 0FFh
dec eax
je near ptr loc_7d9d0b
dec eax
je short loc_7d9c91
sub eax, 2
jne near ptr loc_7d9d75
lea edx, [esi - 1]
mov eax, ebx
and edx, 1
lea edi, [esi - 1]
shl eax, 4
shl edx, 2
add ebx, eax
mov eax, edx
shr edi, 1
mov edx, 4
add edi, ebp
lea ecx, [esi + ebp*1 - 1]
sub edx, eax
test esi, esi
mov dword ptr [esp + 01Ch], ecx
jbe near ptr loc_7d9d71
mov dword ptr [esp + 010h], esi
loc_7d9c51:
xor eax, eax
mov cl, dl
mov al, byte ptr [edi]
shr eax, cl
and eax, 0Fh
mov cl, al
shl cl, 4
or cl, al
mov eax, dword ptr [esp + 01Ch]
cmp edx, 4
mov byte ptr [eax], cl
jne short loc_7d9c73
xor edx, edx
dec edi
jmp short loc_7d9c78
loc_7d9c73:
mov edx, 4
loc_7d9c78:
mov ecx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 010h]
dec ecx
dec eax
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 010h], eax
jne short loc_7d9c51
jmp near ptr loc_7d9d71
loc_7d9c91:
mov eax, ebx
lea edi, [esi - 1]
shl eax, 4
add eax, ebx
mov edx, 3
shr edi, 2
lea ebx, [eax + eax*4]
lea eax, [esi - 1]
and eax, 3
add edi, ebp
sub edx, eax
lea ecx, [esi + ebp*1 - 1]
add edx, edx
mov dword ptr [esp + 01Ch], ecx
test esi, esi
jbe near ptr loc_7d9d71
mov dword ptr [esp + 010h], esi
loc_7d9cc6:
xor eax, eax
mov cl, dl
mov al, byte ptr [edi]
shr eax, cl
and eax, 3
mov cl, al
shl cl, 2
or cl, al
shl cl, 2
or cl, al
shl cl, 2
or cl, al
mov eax, dword ptr [esp + 01Ch]
cmp edx, 6
mov byte ptr [eax], cl
jne short loc_7d9cf2
xor edx, edx
dec edi
jmp short loc_7d9cf5
loc_7d9cf2:
add edx, 2
loc_7d9cf5:
mov ecx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 010h]
dec ecx
dec eax
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 010h], eax
jne short loc_7d9cc6
jmp short loc_7d9d71
loc_7d9d0b:
mov ecx, ebx
lea eax, [esi + ebp*1 - 1]
shl ecx, 8
sub ecx, ebx
lea edi, [esi - 1]
mov ebx, ecx
lea ecx, [esi - 1]
mov dword ptr [esp + 01Ch], eax
and ecx, 7
shr edi, 3
mov eax, 7
add edi, ebp
sub eax, ecx
test esi, esi
jbe short loc_7d9d75
mov dword ptr [esp + 010h], esi
loc_7d9d39:
mov dl, byte ptr [edi]
mov cl, al
shr dl, cl
mov ecx, dword ptr [esp + 01Ch]
and dl, 1
neg dl
sbb dl, dl
and edx, 0FFh
cmp eax, 7
mov byte ptr [ecx], dl
jne short loc_7d9d5c
xor eax, eax
dec edi
jmp short loc_7d9d5d
loc_7d9d5c:
inc eax
loc_7d9d5d:
mov edx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 010h]
dec edx
dec ecx
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 010h], ecx
jne short loc_7d9d39
loc_7d9d71:
mov edx, dword ptr [esp + 018h]
loc_7d9d75:
mov ecx, dword ptr [esp + 020h]
mov byte ptr [edx + 9], 8
mov byte ptr [edx + 0Bh], 8
mov dword ptr [edx + 4], esi
loc_7d9d84:
test ecx, ecx
je near ptr loc_7d9f5a
mov al, byte ptr [edx + 9]
cmp al, 8
jne short loc_7d9dce
test esi, esi
lea edi, [esi + ebp*1 - 1]
lea eax, [ebp + esi*2 - 1]
jbe short loc_7d9e17
mov ebp, esi
loc_7d9da1:
movzx cx, byte ptr [edi]
cmp cx, bx
jne short loc_7d9daf
mov byte ptr [eax], 0
jmp short loc_7d9db2
loc_7d9daf:
mov byte ptr [eax], 0FFh
loc_7d9db2:
mov cl, byte ptr [edi]
dec eax
mov byte ptr [eax], cl
dec eax
dec edi
dec ebp
jne short loc_7d9da1
mov al, byte ptr [edx + 9]
mov byte ptr [edx + 8], 4
mov byte ptr [edx + 0Ah], 2
add al, al
jmp near ptr loc_7d9f49
loc_7d9dce:
cmp al, 010h
jne short loc_7d9e17
mov eax, dword ptr [edx + 4]
test esi, esi
lea ecx, [eax + ebp*1 - 1]
lea eax, [ebp + eax*2 - 1]
jbe short loc_7d9e17
mov edi, ebx
mov ebp, esi
and edi, 0FFFFh
loc_7d9deb:
xor ebx, ebx
mov bh, byte ptr [ecx - 1]
mov bl, byte ptr [ecx]
cmp ebx, edi
jne short loc_7d9dff
mov byte ptr [eax], 0
dec eax
mov byte ptr [eax], 0
jmp short loc_7d9e06
loc_7d9dff:
mov byte ptr [eax], 0FFh
dec eax
mov byte ptr [eax], 0FFh
loc_7d9e06:
mov bl, byte ptr [ecx]
dec eax
mov byte ptr [eax], bl
mov bl, byte ptr [ecx - 1]
dec eax
dec ecx
mov byte ptr [eax], bl
dec eax
dec ecx
dec ebp
jne short loc_7d9deb
loc_7d9e17:
mov al, byte ptr [edx + 9]
mov byte ptr [edx + 8], 4
mov byte ptr [edx + 0Ah], 2
add al, al
jmp near ptr loc_7d9f49
loc_7d9e29:
cmp al, 2
jne near ptr loc_7d9f5a
mov edi, dword ptr [esp + 020h]
test edi, edi
je near ptr loc_7d9f5a
mov al, byte ptr [edx + 9]
cmp al, 8
jne short loc_7d9ea2
mov ecx, dword ptr [edx + 4]
mov eax, dword ptr [esp + 01Ch]
test esi, esi
lea ecx, [ecx + eax*1 - 1]
lea eax, [eax + esi*4 - 1]
jbe near ptr loc_7d9f3b
mov ebp, esi
loc_7d9e5d:
movzx bx, byte ptr [ecx - 2]
cmp bx, word ptr [edi + 2]
jne short loc_7d9e82
movzx bx, byte ptr [ecx - 1]
cmp bx, word ptr [edi + 4]
jne short loc_7d9e82
movzx bx, byte ptr [ecx]
cmp bx, word ptr [edi + 6]
jne short loc_7d9e82
mov byte ptr [eax], 0
jmp short loc_7d9e85
loc_7d9e82:
mov byte ptr [eax], 0FFh
loc_7d9e85:
mov bl, byte ptr [ecx]
dec eax
mov byte ptr [eax], bl
mov bl, byte ptr [ecx - 1]
dec eax
dec ecx
mov byte ptr [eax], bl
mov bl, byte ptr [ecx - 1]
dec eax
dec ecx
mov byte ptr [eax], bl
dec eax
dec ecx
dec ebp
jne short loc_7d9e5d
jmp near ptr loc_7d9f3b
loc_7d9ea2:
cmp al, 010h
jne near ptr loc_7d9f3b
mov ecx, dword ptr [edx + 4]
mov eax, dword ptr [esp + 01Ch]
test esi, esi
lea ecx, [ecx + eax*1 - 1]
lea eax, [eax + esi*8 - 1]
jbe short loc_7d9f3b
mov dword ptr [esp + 018h], esi
loc_7d9ec1:
xor ebx, ebx
xor ebp, ebp
mov bh, byte ptr [ecx - 5]
mov bp, word ptr [edi + 2]
mov bl, byte ptr [ecx - 4]
cmp ebx, ebp
jne short loc_7d9eff
xor ebx, ebx
xor ebp, ebp
mov bh, byte ptr [ecx - 3]
mov bp, word ptr [edi + 4]
mov bl, byte ptr [ecx - 2]
cmp ebx, ebp
jne short loc_7d9eff
xor ebx, ebx
xor ebp, ebp
mov bh, byte ptr [ecx - 1]
mov bp, word ptr [edi + 6]
mov bl, byte ptr [ecx]
cmp ebx, ebp
jne short loc_7d9eff
mov byte ptr [eax], 0
dec eax
mov byte ptr [eax], 0
jmp short loc_7d9f06
loc_7d9eff:
mov byte ptr [eax], 0FFh
dec eax
mov byte ptr [eax], 0FFh
loc_7d9f06:
mov bl, byte ptr [ecx]
dec eax
mov byte ptr [eax], bl
mov bl, byte ptr [ecx - 1]
dec eax
dec ecx
mov byte ptr [eax], bl
mov bl, byte ptr [ecx - 1]
dec eax
dec ecx
mov byte ptr [eax], bl
mov bl, byte ptr [ecx - 1]
dec eax
dec ecx
mov byte ptr [eax], bl
mov bl, byte ptr [ecx - 1]
dec eax
dec ecx
mov byte ptr [eax], bl
mov bl, byte ptr [ecx - 1]
dec eax
dec ecx
mov byte ptr [eax], bl
mov ebx, dword ptr [esp + 018h]
dec eax
dec ecx
dec ebx
mov dword ptr [esp + 018h], ebx
jne short loc_7d9ec1
loc_7d9f3b:
mov al, byte ptr [edx + 9]
mov byte ptr [edx + 8], 6
mov byte ptr [edx + 0Ah], 4
shl al, 2
loc_7d9f49:
mov byte ptr [edx + 0Bh], al
and eax, 0FFh
imul eax, esi
shr eax, 3
mov dword ptr [edx + 4], eax
loc_7d9f5a:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
.text ends
end
