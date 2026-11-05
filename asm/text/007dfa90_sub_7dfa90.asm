.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7e78b0:near
extern sub_7e7a10:near
extern unk_8832b0:byte
extern unk_8e0e50:byte
extern unk_8e0e5c:byte
public sub_7dfa90
public loc_7dfadc
public loc_7dfaef
public loc_7dfb08
public loc_7dfb35
public loc_7dfb44
public loc_7dfbd9
public loc_7dfbe4
public loc_7dfbfe
public loc_7dfc5a
public loc_7dfc6f
public loc_7dfc92
public loc_7dfcb5
public loc_7dfcb9
public loc_7dfcd3
public loc_7dfcef
public loc_7dfcf6
public loc_7dfd1f
public loc_7dfd5e
public loc_7dfd6d
public loc_7dfdc9
public loc_7dfdde
public loc_7dfdea
public loc_7dfdfb
public loc_7dfe5b
public loc_7dfeb3
public loc_7dfec9
public loc_7dfed7
public loc_7dfede
public loc_7dfee7
.text segment byte public use32 'CODE'
sub_7dfa90:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
test ebp, ebp
push edi
je near ptr loc_7dfee7
mov ebx, dword ptr [ebp + 01Ch]
test ebx, ebx
je near ptr loc_7dfee7
mov edi, dword ptr [esp + 018h]
cmp edi, 4
jg near ptr loc_7dfee7
test edi, edi
jl near ptr loc_7dfee7
mov eax, dword ptr [ebp + 0Ch]
test eax, eax
je near ptr loc_7dfede
cmp dword ptr [ebp], 0
jne short loc_7dfadc
mov eax, dword ptr [ebp + 4]
test eax, eax
jne near ptr loc_7dfede
loc_7dfadc:
mov eax, dword ptr [ebx + 4]
cmp eax, 029Ah
jne short loc_7dfaef
cmp edi, 4
jne near ptr loc_7dfede
loc_7dfaef:
mov ecx, dword ptr [ebp + 010h]
test ecx, ecx
jne short loc_7dfb08
mov eax, dword ptr ds:[unk_8e0e5c]
pop edi
mov dword ptr [ebp + 018h], eax
pop esi
pop ebp
mov eax, 0FFFFFFFBh
pop ebx
ret
loc_7dfb08:
mov esi, dword ptr [ebx + 020h]
cmp eax, 02Ah
mov dword ptr [ebx], ebp
mov dword ptr [ebx + 020h], edi
jne near ptr loc_7dfbe4
mov ecx, dword ptr [ebx + 028h]
mov eax, dword ptr [ebx + 07Ch]
shl ecx, 0Ch
sub ecx, 07800h
dec eax
sar eax, 1
cmp eax, 3
jbe short loc_7dfb35
mov eax, 3
loc_7dfb35:
shl eax, 6
or ecx, eax
mov eax, dword ptr [ebx + 064h]
test eax, eax
je short loc_7dfb44
or ecx, 020h
loc_7dfb44:
mov eax, ecx
xor edx, edx
mov edi, 01Fh
mov dword ptr [ebx + 4], 071h
div edi
mov eax, edi
mov edi, dword ptr [ebx + 014h]
sub eax, edx
add ecx, eax
mov eax, dword ptr [ebx + 8]
mov edx, ecx
shr edx, 8
mov byte ptr [eax + edi*1], dl
mov edx, dword ptr [ebx + 014h]
inc edx
mov dword ptr [ebx + 014h], edx
mov eax, edx
mov edx, dword ptr [ebx + 8]
mov byte ptr [eax + edx*1], cl
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ebx + 064h]
inc ecx
test eax, eax
mov dword ptr [ebx + 014h], ecx
mov edi, ecx
je short loc_7dfbd9
mov edx, dword ptr [ebx + 8]
xor eax, eax
mov ax, word ptr [ebp + 032h]
mov ecx, eax
shr ecx, 8
mov byte ptr [edi + edx*1], cl
mov edi, dword ptr [ebx + 014h]
mov edx, dword ptr [ebx + 8]
inc edi
mov ecx, edi
mov dword ptr [ebx + 014h], edi
mov byte ptr [ecx + edx*1], al
mov edx, dword ptr [ebx + 014h]
inc edx
mov dword ptr [ebx + 014h], edx
mov eax, dword ptr [ebp + 030h]
and eax, 0FFFFh
mov edi, edx
mov edx, dword ptr [ebx + 8]
mov ecx, eax
shr ecx, 8
mov byte ptr [edi + edx*1], cl
mov ecx, dword ptr [ebx + 014h]
mov edx, dword ptr [ebx + 8]
inc ecx
mov dword ptr [ebx + 014h], ecx
mov byte ptr [ecx + edx*1], al
mov eax, dword ptr [ebx + 014h]
inc eax
mov dword ptr [ebx + 014h], eax
loc_7dfbd9:
mov edi, dword ptr [esp + 018h]
mov dword ptr [ebp + 030h], 1
loc_7dfbe4:
mov eax, dword ptr [ebx + 014h]
test eax, eax
je near ptr loc_7dfc6f
mov edx, dword ptr [ebp + 01Ch]
mov ecx, dword ptr [ebp + 010h]
mov eax, dword ptr [edx + 014h]
cmp eax, ecx
jbe short loc_7dfbfe
mov eax, ecx
loc_7dfbfe:
test eax, eax
je short loc_7dfc5a
mov esi, dword ptr [edx + 010h]
mov edi, dword ptr [ebp + 0Ch]
mov ecx, eax
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov esi, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp + 01Ch]
add esi, eax
mov dword ptr [ebp + 0Ch], esi
mov edx, dword ptr [ecx + 010h]
add edx, eax
mov dword ptr [ecx + 010h], edx
mov edi, dword ptr [ebp + 014h]
mov esi, dword ptr [ebp + 010h]
mov ecx, dword ptr [ebp + 01Ch]
add edi, eax
sub esi, eax
mov dword ptr [ebp + 014h], edi
mov dword ptr [ebp + 010h], esi
mov edx, dword ptr [ecx + 014h]
mov edi, dword ptr [esp + 018h]
sub edx, eax
mov dword ptr [ecx + 014h], edx
mov eax, dword ptr [ebp + 01Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
jne short loc_7dfc5a
mov ecx, dword ptr [eax + 8]
mov dword ptr [eax + 010h], ecx
loc_7dfc5a:
mov eax, dword ptr [ebp + 010h]
test eax, eax
jne short loc_7dfc92
pop edi
pop esi
mov dword ptr [ebx + 020h], 0FFFFFFFFh
pop ebp
xor eax, eax
pop ebx
ret
loc_7dfc6f:
mov eax, dword ptr [ebp + 4]
test eax, eax
jne short loc_7dfc92
cmp edi, esi
jg short loc_7dfc92
cmp edi, 4
je short loc_7dfc92
mov edx, dword ptr ds:[unk_8e0e5c]
pop edi
mov dword ptr [ebp + 018h], edx
pop esi
pop ebp
mov eax, 0FFFFFFFBh
pop ebx
ret
loc_7dfc92:
mov eax, dword ptr [ebx + 4]
mov ecx, dword ptr [ebp + 4]
cmp eax, 029Ah
jne short loc_7dfcb5
test ecx, ecx
je short loc_7dfcb9
mov eax, dword ptr ds:[unk_8e0e5c]
pop edi
mov dword ptr [ebp + 018h], eax
pop esi
pop ebp
mov eax, 0FFFFFFFBh
pop ebx
ret
loc_7dfcb5:
test ecx, ecx
jne short loc_7dfcd3
loc_7dfcb9:
mov ecx, dword ptr [ebx + 06Ch]
test ecx, ecx
jne short loc_7dfcd3
test edi, edi
je near ptr loc_7dfdde
cmp eax, 029Ah
je near ptr loc_7dfdde
loc_7dfcd3:
mov eax, dword ptr [ebx + 07Ch]
push edi
push ebx
lea ecx, [eax + eax*2]
call dword ptr [ecx*4 + unk_8832b0]
add esp, 8
cmp eax, 2
je short loc_7dfcef
cmp eax, 3
jne short loc_7dfcf6
loc_7dfcef:
mov dword ptr [ebx + 4], 029Ah
loc_7dfcf6:
test eax, eax
je near ptr loc_7dfec9
cmp eax, 2
je near ptr loc_7dfec9
cmp eax, 1
jne near ptr loc_7dfdde
cmp edi, eax
jne short loc_7dfd1f
push ebx
call near ptr sub_7e7a10
add esp, 4
jmp short loc_7dfd5e
loc_7dfd1f:
push 0
push 0
push 0
push ebx
call near ptr sub_7e78b0
add esp, 010h
cmp edi, 3
jne short loc_7dfd5e
mov edx, dword ptr [ebx + 044h]
mov eax, dword ptr [ebx + 03Ch]
mov word ptr [eax + edx*2 - 2], 0
mov ecx, dword ptr [ebx + 044h]
mov edi, dword ptr [ebx + 03Ch]
xor eax, eax
lea ecx, [ecx + ecx*1 - 2]
mov edx, ecx
shr ecx, 2
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov edi, dword ptr [esp + 018h]
loc_7dfd5e:
mov edx, dword ptr [ebp + 01Ch]
mov ecx, dword ptr [ebp + 010h]
mov eax, dword ptr [edx + 014h]
cmp eax, ecx
jbe short loc_7dfd6d
mov eax, ecx
loc_7dfd6d:
test eax, eax
je short loc_7dfdc9
mov esi, dword ptr [edx + 010h]
mov edi, dword ptr [ebp + 0Ch]
mov ecx, eax
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov esi, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp + 01Ch]
add esi, eax
mov dword ptr [ebp + 0Ch], esi
mov edx, dword ptr [ecx + 010h]
add edx, eax
mov dword ptr [ecx + 010h], edx
mov edi, dword ptr [ebp + 014h]
mov esi, dword ptr [ebp + 010h]
mov ecx, dword ptr [ebp + 01Ch]
add edi, eax
sub esi, eax
mov dword ptr [ebp + 014h], edi
mov dword ptr [ebp + 010h], esi
mov edx, dword ptr [ecx + 014h]
mov edi, dword ptr [esp + 018h]
sub edx, eax
mov dword ptr [ecx + 014h], edx
mov eax, dword ptr [ebp + 01Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
jne short loc_7dfdc9
mov ecx, dword ptr [eax + 8]
mov dword ptr [eax + 010h], ecx
loc_7dfdc9:
mov eax, dword ptr [ebp + 010h]
test eax, eax
jne short loc_7dfdde
pop edi
pop esi
mov dword ptr [ebx + 020h], 0FFFFFFFFh
pop ebp
xor eax, eax
pop ebx
ret
loc_7dfdde:
cmp edi, 4
je short loc_7dfdea
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
loc_7dfdea:
mov eax, dword ptr [ebx + 018h]
test eax, eax
je short loc_7dfdfb
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
ret
loc_7dfdfb:
mov ecx, dword ptr [ebx + 8]
mov esi, dword ptr [ebx + 014h]
xor eax, eax
mov ax, word ptr [ebp + 032h]
mov edx, eax
shr edx, 8
mov byte ptr [ecx + esi*1], dl
mov ecx, dword ptr [ebx + 014h]
mov edx, dword ptr [ebx + 8]
inc ecx
mov dword ptr [ebx + 014h], ecx
mov byte ptr [ecx + edx*1], al
mov eax, dword ptr [ebx + 014h]
inc eax
mov edx, dword ptr [ebx + 8]
mov dword ptr [ebx + 014h], eax
mov esi, eax
mov eax, dword ptr [ebp + 030h]
and eax, 0FFFFh
mov ecx, eax
shr ecx, 8
mov byte ptr [esi + edx*1], cl
mov ecx, dword ptr [ebx + 014h]
mov edx, dword ptr [ebx + 8]
inc ecx
mov dword ptr [ebx + 014h], ecx
mov byte ptr [ecx + edx*1], al
mov edi, dword ptr [ebx + 014h]
inc edi
mov dword ptr [ebx + 014h], edi
mov edx, dword ptr [ebp + 01Ch]
mov ecx, dword ptr [ebp + 010h]
mov eax, dword ptr [edx + 014h]
cmp eax, ecx
jbe short loc_7dfe5b
mov eax, ecx
loc_7dfe5b:
test eax, eax
je short loc_7dfeb3
mov esi, dword ptr [edx + 010h]
mov edi, dword ptr [ebp + 0Ch]
mov ecx, eax
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov esi, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp + 01Ch]
add esi, eax
mov dword ptr [ebp + 0Ch], esi
mov edx, dword ptr [ecx + 010h]
add edx, eax
mov dword ptr [ecx + 010h], edx
mov edi, dword ptr [ebp + 014h]
mov esi, dword ptr [ebp + 010h]
mov ecx, dword ptr [ebp + 01Ch]
add edi, eax
sub esi, eax
mov dword ptr [ebp + 014h], edi
mov dword ptr [ebp + 010h], esi
mov edx, dword ptr [ecx + 014h]
sub edx, eax
mov dword ptr [ecx + 014h], edx
mov ebp, dword ptr [ebp + 01Ch]
mov eax, dword ptr [ebp + 014h]
test eax, eax
jne short loc_7dfeb3
mov eax, dword ptr [ebp + 8]
mov dword ptr [ebp + 010h], eax
loc_7dfeb3:
mov ecx, dword ptr [ebx + 014h]
xor eax, eax
pop edi
pop esi
test ecx, ecx
mov dword ptr [ebx + 018h], 0FFFFFFFFh
pop ebp
sete al
pop ebx
ret
loc_7dfec9:
mov eax, dword ptr [ebp + 010h]
test eax, eax
jne short loc_7dfed7
mov dword ptr [ebx + 020h], 0FFFFFFFFh
loc_7dfed7:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
loc_7dfede:
mov ecx, dword ptr ds:[unk_8e0e50]
mov dword ptr [ebp + 018h], ecx
loc_7dfee7:
pop edi
pop esi
pop ebp
mov eax, 0FFFFFFFEh
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
