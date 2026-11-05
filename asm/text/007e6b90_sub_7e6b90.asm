.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8831a8:byte
public sub_7e6b90
public loc_7e6c1a
public loc_7e6c3c
public loc_7e6c5f
public loc_7e6c74
public loc_7e6c78
public loc_7e6c90
public loc_7e6c97
public loc_7e6ce3
public loc_7e6d12
public loc_7e6d22
public loc_7e6d40
public loc_7e6d44
public loc_7e6d69
public loc_7e6d6d
public loc_7e6d7c
public loc_7e6d8f
public loc_7e6d93
public loc_7e6dad
public loc_7e6de9
public loc_7e6e18
public loc_7e6e28
public loc_7e6e46
public loc_7e6e4a
public loc_7e6e6f
public loc_7e6e73
public loc_7e6e82
public loc_7e6e95
public loc_7e6e99
public loc_7e6eb3
public loc_7e6eed
public loc_7e6f18
public loc_7e6f2c
public loc_7e6f44
public loc_7e6f6b
public loc_7e6f6f
public loc_7e6f82
public loc_7e6f95
public loc_7e6f99
.text segment byte public use32 'CODE'
sub_7e6b90:
sub esp, 024h
mov eax, dword ptr [esp + 028h]
push ebp
push esi
push edi
mov ecx, dword ptr [eax + 0ECh]
mov esi, dword ptr [eax + 070h]
inc ecx
xor ebp, ebp
lea edi, [eax + 0100h]
xor edx, edx
mov dl, byte ptr [eax + 0124h]
cmp ecx, ebp
mov dword ptr [esp + 010h], edi
je near ptr loc_7e6c90
cmp edi, ebp
je near ptr loc_7e6c90
mov eax, dword ptr [edi]
mov edx, dword ptr [edx*4 + unk_8831a8]
push ebx
mov ebx, eax
imul ebx, edx
mov dword ptr [esp + 018h], edx
xor edx, edx
mov dl, byte ptr [edi + 0Bh]
mov dword ptr [esp + 010h], ebx
mov edi, edx
dec edi
je near ptr loc_7e6eb3
dec edi
je near ptr loc_7e6dad
sub edi, 2
je near ptr loc_7e6c97
shr edx, 3
lea ebp, [eax - 1]
mov dword ptr [esp + 024h], 0
imul ebp, edx
add ebp, ecx
dec ebx
imul ebx, edx
add ebx, ecx
test eax, eax
jbe short loc_7e6c74
loc_7e6c1a:
mov ecx, edx
mov esi, ebp
mov eax, ecx
lea edi, [esp + 02Ch]
shr ecx, 2
rep movsd
mov ecx, eax
mov eax, dword ptr [esp + 018h]
and ecx, 3
test eax, eax
rep movsb
jle short loc_7e6c5f
mov dword ptr [esp + 038h], eax
loc_7e6c3c:
mov ecx, edx
lea esi, [esp + 02Ch]
mov eax, ecx
mov edi, ebx
shr ecx, 2
rep movsd
mov ecx, eax
mov eax, dword ptr [esp + 038h]
and ecx, 3
sub ebx, edx
dec eax
rep movsb
mov dword ptr [esp + 038h], eax
jne short loc_7e6c3c
loc_7e6c5f:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 024h]
sub ebp, edx
inc eax
mov esi, dword ptr [ecx]
mov dword ptr [esp + 024h], eax
cmp eax, esi
jb short loc_7e6c1a
loc_7e6c74:
mov ebx, dword ptr [esp + 010h]
loc_7e6c78:
mov eax, dword ptr [esp + 014h]
xor edx, edx
mov dl, byte ptr [eax + 0Bh]
mov dword ptr [eax], ebx
imul edx, ebx
add edx, 7
pop ebx
shr edx, 3
mov dword ptr [eax + 4], edx
loc_7e6c90:
pop edi
pop esi
pop ebp
add esp, 024h
ret
loc_7e6c97:
lea edx, [eax - 1]
lea edi, [ebx - 1]
shr edx, 1
shr edi, 1
add edx, ecx
add edi, ecx
test esi, 010000h
mov dword ptr [esp + 020h], edx
je short loc_7e6ce3
lea edx, [eax*4]
or esi, 0FFFFFFFFh
mov ecx, edx
or edx, 0FFFFFFFFh
sub edx, ecx
lea ecx, [ebx*4]
sub esi, ecx
and edx, 4
and esi, 4
mov dword ptr [esp + 01Ch], 4
mov dword ptr [esp + 024h], 0FFFFFFFCh
jmp short loc_7e6d12
loc_7e6ce3:
lea edx, [eax - 1]
mov dword ptr [esp + 01Ch], ebp
and edx, 1
mov esi, 4
shl edx, 2
mov ecx, edx
mov edx, 4
sub edx, ecx
lea ecx, [ebx - 1]
and ecx, 1
mov ebp, 4
shl ecx, 2
sub esi, ecx
mov dword ptr [esp + 024h], ebp
loc_7e6d12:
test eax, eax
mov dword ptr [esp + 02Ch], 0
jbe near ptr loc_7e6c78
loc_7e6d22:
mov eax, dword ptr [esp + 020h]
mov cl, dl
mov al, byte ptr [eax]
shr al, cl
mov ecx, dword ptr [esp + 018h]
and al, 0Fh
test ecx, ecx
mov byte ptr [esp + 038h], al
jle short loc_7e6d7c
mov dword ptr [esp + 028h], ecx
jmp short loc_7e6d44
loc_7e6d40:
mov al, byte ptr [esp + 038h]
loc_7e6d44:
mov ecx, 4
mov ebx, 0F0Fh
sub ecx, esi
sar ebx, cl
mov cl, byte ptr [edi]
and bl, cl
mov ecx, esi
shl al, cl
or bl, al
cmp esi, ebp
mov byte ptr [edi], bl
jne short loc_7e6d69
mov esi, dword ptr [esp + 01Ch]
dec edi
jmp short loc_7e6d6d
loc_7e6d69:
add esi, dword ptr [esp + 024h]
loc_7e6d6d:
mov eax, dword ptr [esp + 028h]
dec eax
mov dword ptr [esp + 028h], eax
jne short loc_7e6d40
mov ebx, dword ptr [esp + 010h]
loc_7e6d7c:
cmp edx, ebp
jne short loc_7e6d8f
mov eax, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 01Ch]
dec eax
mov dword ptr [esp + 020h], eax
jmp short loc_7e6d93
loc_7e6d8f:
add edx, dword ptr [esp + 024h]
loc_7e6d93:
mov eax, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 014h]
inc eax
cmp eax, dword ptr [ecx]
mov dword ptr [esp + 02Ch], eax
jb near ptr loc_7e6d22
jmp near ptr loc_7e6c78
loc_7e6dad:
lea edx, [eax - 1]
lea edi, [ebx - 1]
shr edx, 2
shr edi, 2
add edx, ecx
add edi, ecx
test esi, 010000h
mov dword ptr [esp + 020h], edx
je short loc_7e6de9
lea edx, [eax + eax*1 - 1]
lea esi, [ebx + ebx*1 - 1]
and edx, 6
and esi, 6
mov dword ptr [esp + 024h], 6
mov dword ptr [esp + 01Ch], 0FFFFFFFEh
jmp short loc_7e6e18
loc_7e6de9:
lea ecx, [eax - 1]
mov edx, 3
and ecx, 3
mov esi, 3
sub edx, ecx
lea ecx, [ebx - 1]
and ecx, 3
add edx, edx
sub esi, ecx
mov dword ptr [esp + 024h], ebp
add esi, esi
mov ebp, 6
mov dword ptr [esp + 01Ch], 2
loc_7e6e18:
test eax, eax
mov dword ptr [esp + 028h], 0
jbe near ptr loc_7e6c78
loc_7e6e28:
mov eax, dword ptr [esp + 020h]
mov cl, dl
mov al, byte ptr [eax]
shr al, cl
mov ecx, dword ptr [esp + 018h]
and al, 3
test ecx, ecx
mov byte ptr [esp + 038h], al
jle short loc_7e6e82
mov dword ptr [esp + 02Ch], ecx
jmp short loc_7e6e4a
loc_7e6e46:
mov al, byte ptr [esp + 038h]
loc_7e6e4a:
mov ecx, 6
mov ebx, 03F3Fh
sub ecx, esi
sar ebx, cl
mov cl, byte ptr [edi]
and bl, cl
mov ecx, esi
shl al, cl
or bl, al
cmp esi, ebp
mov byte ptr [edi], bl
jne short loc_7e6e6f
mov esi, dword ptr [esp + 024h]
dec edi
jmp short loc_7e6e73
loc_7e6e6f:
add esi, dword ptr [esp + 01Ch]
loc_7e6e73:
mov eax, dword ptr [esp + 02Ch]
dec eax
mov dword ptr [esp + 02Ch], eax
jne short loc_7e6e46
mov ebx, dword ptr [esp + 010h]
loc_7e6e82:
cmp edx, ebp
jne short loc_7e6e95
mov eax, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 024h]
dec eax
mov dword ptr [esp + 020h], eax
jmp short loc_7e6e99
loc_7e6e95:
add edx, dword ptr [esp + 01Ch]
loc_7e6e99:
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 014h]
inc eax
cmp eax, dword ptr [ecx]
mov dword ptr [esp + 028h], eax
jb near ptr loc_7e6e28
jmp near ptr loc_7e6c78
loc_7e6eb3:
lea edx, [eax - 1]
lea edi, [ebx - 1]
shr edx, 3
shr edi, 3
add edx, ecx
add edi, ecx
test esi, 010000h
mov dword ptr [esp + 020h], edx
je short loc_7e6eed
lea edx, [eax - 1]
lea esi, [ebx - 1]
and edx, 7
and esi, 7
mov dword ptr [esp + 024h], 7
mov dword ptr [esp + 01Ch], 0FFFFFFFFh
jmp short loc_7e6f18
loc_7e6eed:
lea ecx, [eax - 1]
mov edx, 7
and ecx, 7
mov esi, 7
sub edx, ecx
lea ecx, [ebx - 1]
and ecx, 7
mov dword ptr [esp + 024h], ebp
sub esi, ecx
mov ebp, 7
mov dword ptr [esp + 01Ch], 1
loc_7e6f18:
test eax, eax
mov dword ptr [esp + 038h], edx
mov dword ptr [esp + 028h], 0
jbe near ptr loc_7e6c78
loc_7e6f2c:
mov eax, dword ptr [esp + 020h]
mov cl, dl
mov al, byte ptr [eax]
shr al, cl
mov ecx, dword ptr [esp + 018h]
and al, 1
test ecx, ecx
jle short loc_7e6f82
mov dword ptr [esp + 02Ch], ecx
loc_7e6f44:
mov bl, byte ptr [edi]
mov ecx, 7
sub ecx, esi
mov edx, 07F7Fh
sar edx, cl
mov ecx, esi
and dl, bl
mov bl, al
shl bl, cl
or dl, bl
cmp esi, ebp
mov byte ptr [edi], dl
jne short loc_7e6f6b
mov esi, dword ptr [esp + 024h]
dec edi
jmp short loc_7e6f6f
loc_7e6f6b:
add esi, dword ptr [esp + 01Ch]
loc_7e6f6f:
mov ecx, dword ptr [esp + 02Ch]
dec ecx
mov dword ptr [esp + 02Ch], ecx
jne short loc_7e6f44
mov edx, dword ptr [esp + 038h]
mov ebx, dword ptr [esp + 010h]
loc_7e6f82:
cmp edx, ebp
jne short loc_7e6f95
mov eax, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 024h]
dec eax
mov dword ptr [esp + 020h], eax
jmp short loc_7e6f99
loc_7e6f95:
add edx, dword ptr [esp + 01Ch]
loc_7e6f99:
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 014h]
inc eax
mov dword ptr [esp + 038h], edx
cmp eax, dword ptr [ecx]
mov dword ptr [esp + 028h], eax
jb near ptr loc_7e6f2c
jmp near ptr loc_7e6c78
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
