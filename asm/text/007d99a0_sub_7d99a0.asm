.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d99a0
public loc_7d99fb
public loc_7d9a11
public loc_7d9a14
public loc_7d9a25
public loc_7d9a48
public loc_7d9a5e
public loc_7d9a61
public loc_7d9a6f
public loc_7d9a90
public loc_7d9aa6
public loc_7d9aa7
public loc_7d9ab3
public loc_7d9ab7
public loc_7d9ac2
public loc_7d9af5
public loc_7d9b08
public loc_7d9b11
public loc_7d9b4c
public loc_7d9b64
public loc_7d9b79
public loc_7d9bb3
public loc_7d9bc6
.text segment byte public use32 'CODE'
sub_7d99a0:
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
push esi
mov al, byte ptr [ebx + 8]
mov edx, dword ptr [ebx]
cmp al, 3
push edi
jne near ptr loc_7d9bc6
mov al, byte ptr [ebx + 9]
mov edi, dword ptr [esp + 018h]
cmp al, 8
jae near ptr loc_7d9ac2
and eax, 0FFh
dec eax
je near ptr loc_7d9a6f
dec eax
je short loc_7d9a25
sub eax, 2
jne near ptr loc_7d9ab7
lea esi, [edx - 1]
mov eax, edx
shr esi, 1
and eax, 1
add esi, edi
shl eax, 2
test edx, edx
lea ebp, [edx + edi*1 - 1]
jbe near ptr loc_7d9ab7
mov dword ptr [esp + 018h], edx
loc_7d99fb:
mov bl, byte ptr [esi]
mov cl, al
shr bl, cl
and bl, 0Fh
cmp eax, 4
mov byte ptr [ebp], bl
jne short loc_7d9a11
xor eax, eax
dec esi
jmp short loc_7d9a14
loc_7d9a11:
add eax, 4
loc_7d9a14:
mov ecx, dword ptr [esp + 018h]
dec ebp
dec ecx
mov dword ptr [esp + 018h], ecx
jne short loc_7d99fb
jmp near ptr loc_7d9ab3
loc_7d9a25:
lea ecx, [edx - 1]
lea esi, [edx - 1]
and ecx, 3
mov eax, 3
shr esi, 2
sub eax, ecx
add esi, edi
add eax, eax
lea ebp, [edx + edi*1 - 1]
test edx, edx
jbe short loc_7d9ab7
mov dword ptr [esp + 018h], edx
loc_7d9a48:
mov bl, byte ptr [esi]
mov cl, al
shr bl, cl
and bl, 3
cmp eax, 6
mov byte ptr [ebp], bl
jne short loc_7d9a5e
xor eax, eax
dec esi
jmp short loc_7d9a61
loc_7d9a5e:
add eax, 2
loc_7d9a61:
mov ecx, dword ptr [esp + 018h]
dec ebp
dec ecx
mov dword ptr [esp + 018h], ecx
jne short loc_7d9a48
jmp short loc_7d9ab3
loc_7d9a6f:
lea esi, [edx - 1]
lea ecx, [edx - 1]
shr esi, 3
and ecx, 7
mov eax, 7
add esi, edi
sub eax, ecx
test edx, edx
lea ebp, [edx + edi*1 - 1]
jbe short loc_7d9ab7
mov dword ptr [esp + 018h], edx
loc_7d9a90:
mov bl, byte ptr [esi]
mov cl, al
shr bl, cl
and bl, 1
cmp eax, 7
mov byte ptr [ebp], bl
jne short loc_7d9aa6
xor eax, eax
dec esi
jmp short loc_7d9aa7
loc_7d9aa6:
inc eax
loc_7d9aa7:
mov ecx, dword ptr [esp + 018h]
dec ebp
dec ecx
mov dword ptr [esp + 018h], ecx
jne short loc_7d9a90
loc_7d9ab3:
mov ebx, dword ptr [esp + 014h]
loc_7d9ab7:
mov byte ptr [ebx + 9], 8
mov byte ptr [ebx + 0Bh], 8
mov dword ptr [ebx + 4], edx
loc_7d9ac2:
cmp byte ptr [ebx + 9], 8
jne near ptr loc_7d9bc6
mov eax, dword ptr [esp + 020h]
lea ecx, [edx + edi*1 - 1]
test eax, eax
je near ptr loc_7d9b64
lea esi, [edx*4]
test edx, edx
mov dword ptr [esp + 014h], esi
lea eax, [esi + edi*1 - 1]
jbe short loc_7d9b4c
mov edi, dword ptr [esp + 01Ch]
mov ebp, edx
loc_7d9af5:
xor edx, edx
mov dl, byte ptr [ecx]
mov esi, edx
mov edx, dword ptr [esp + 024h]
cmp esi, edx
jl short loc_7d9b08
mov byte ptr [eax], 0FFh
jmp short loc_7d9b11
loc_7d9b08:
mov edx, dword ptr [esp + 020h]
mov dl, byte ptr [esi + edx*1]
mov byte ptr [eax], dl
loc_7d9b11:
xor edx, edx
dec eax
mov dl, byte ptr [ecx]
dec eax
mov esi, edx
lea edx, [edi + esi*2]
mov dl, byte ptr [esi + edx*1 + 2]
mov byte ptr [eax + 1], dl
xor edx, edx
mov dl, byte ptr [ecx]
dec eax
mov esi, edx
lea edx, [edi + esi*2]
mov dl, byte ptr [esi + edx*1 + 1]
mov byte ptr [eax + 1], dl
xor edx, edx
mov dl, byte ptr [ecx]
dec eax
mov esi, edx
dec ecx
dec ebp
lea edx, [edi + esi*2]
mov dl, byte ptr [esi + edx*1]
mov byte ptr [eax + 1], dl
jne short loc_7d9af5
mov esi, dword ptr [esp + 014h]
loc_7d9b4c:
mov dword ptr [ebx + 4], esi
pop edi
pop esi
mov byte ptr [ebx + 0Bh], 020h
mov byte ptr [ebx + 8], 6
mov byte ptr [ebx + 0Ah], 4
mov byte ptr [ebx + 9], 8
pop ebp
pop ebx
ret
loc_7d9b64:
lea esi, [edx + edx*2]
test edx, edx
mov dword ptr [esp + 014h], esi
lea eax, [esi + edi*1 - 1]
jbe short loc_7d9bb3
mov edi, dword ptr [esp + 01Ch]
mov ebp, edx
loc_7d9b79:
xor edx, edx
dec eax
mov dl, byte ptr [ecx]
mov esi, edx
lea edx, [edi + esi*2]
mov dl, byte ptr [esi + edx*1 + 2]
mov byte ptr [eax + 1], dl
xor edx, edx
mov dl, byte ptr [ecx]
dec eax
mov esi, edx
lea edx, [edi + esi*2]
mov dl, byte ptr [esi + edx*1 + 1]
mov byte ptr [eax + 1], dl
xor edx, edx
mov dl, byte ptr [ecx]
dec eax
mov esi, edx
dec ecx
dec ebp
lea edx, [edi + esi*2]
mov dl, byte ptr [esi + edx*1]
mov byte ptr [eax + 1], dl
jne short loc_7d9b79
mov esi, dword ptr [esp + 014h]
loc_7d9bb3:
mov byte ptr [ebx + 0Bh], 018h
mov byte ptr [ebx + 8], 2
mov byte ptr [ebx + 0Ah], 3
mov byte ptr [ebx + 9], 8
mov dword ptr [ebx + 4], esi
loc_7d9bc6:
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
