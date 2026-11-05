.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7e03f0:near
extern sub_7e09b0:near
extern sub_7e7d00:near
extern unk_883d70:byte
extern unk_883e70:byte
extern unk_883f70:byte
public sub_7e0b20
public loc_7e0b33
public loc_7e0b5c
public loc_7e0b64
public loc_7e0bae
public loc_7e0bfb
public loc_7e0c20
public loc_7e0c23
public loc_7e0cbd
public loc_7e0ccf
public loc_7e0d05
public loc_7e0d54
public loc_7e0d8a
public loc_7e0d8c
public loc_7e0db2
public loc_7e0e0a
public loc_7e0e17
public loc_7e0e21
public loc_7e0e9f
public loc_7e0ea1
public loc_7e0eca
public loc_7e0f22
public loc_7e0f35
public loc_7e0f4f
public loc_7e0fad
public loc_7e0fbb
public loc_7e0fbd
public loc_7e0ff1
public loc_7e1049
public loc_7e106a
.text segment byte public use32 'CODE'
sub_7e0b20:
sub esp, 8
push ebx
mov ebx, dword ptr [esp + 010h]
push ebp
push esi
push edi
mov dword ptr [esp + 010h], 0
loc_7e0b33:
mov eax, dword ptr [ebx + 06Ch]
cmp eax, 0106h
jae short loc_7e0b64
push ebx
call near ptr sub_7e03f0
mov eax, dword ptr [ebx + 06Ch]
add esp, 4
cmp eax, 0106h
jae short loc_7e0b5c
mov ecx, dword ptr [esp + 020h]
test ecx, ecx
je near ptr loc_7e0e17
loc_7e0b5c:
test eax, eax
je near ptr loc_7e0f4f
loc_7e0b64:
cmp eax, 3
jb short loc_7e0bae
mov eax, dword ptr [ebx + 040h]
mov ecx, dword ptr [ebx + 050h]
mov esi, dword ptr [ebx + 064h]
mov edi, dword ptr [ebx + 04Ch]
shl eax, cl
mov ecx, dword ptr [ebx + 030h]
xor edx, edx
mov dl, byte ptr [ecx + esi*1 + 2]
xor ecx, ecx
xor eax, edx
mov edx, dword ptr [ebx + 03Ch]
and eax, edi
mov dword ptr [ebx + 040h], eax
mov cx, word ptr [edx + eax*2]
mov eax, dword ptr [ebx + 02Ch]
mov edx, dword ptr [ebx + 038h]
and eax, esi
mov dword ptr [esp + 010h], ecx
mov word ptr [edx + eax*2], cx
mov eax, dword ptr [ebx + 040h]
mov ecx, dword ptr [ebx + 03Ch]
mov dx, word ptr [ebx + 064h]
mov word ptr [ecx + eax*2], dx
loc_7e0bae:
mov eax, dword ptr [ebx + 058h]
mov ecx, dword ptr [ebx + 068h]
mov dword ptr [ebx + 070h], eax
mov eax, dword ptr [esp + 010h]
mov esi, 2
mov dword ptr [ebx + 05Ch], ecx
test eax, eax
mov dword ptr [ebx + 058h], esi
je short loc_7e0c23
mov edx, dword ptr [ebx + 070h]
mov ecx, dword ptr [ebx + 078h]
cmp edx, ecx
jae short loc_7e0c23
mov ecx, dword ptr [ebx + 064h]
mov edx, dword ptr [ebx + 024h]
sub ecx, eax
sub edx, 0106h
cmp ecx, edx
ja short loc_7e0c23
cmp dword ptr [ebx + 080h], esi
je short loc_7e0bfb
push eax
push ebx
call near ptr sub_7e09b0
add esp, 8
mov dword ptr [ebx + 058h], eax
loc_7e0bfb:
mov eax, dword ptr [ebx + 058h]
cmp eax, 5
ja short loc_7e0c23
cmp dword ptr [ebx + 080h], 1
je short loc_7e0c20
cmp eax, 3
jne short loc_7e0c23
mov eax, dword ptr [ebx + 064h]
mov edx, dword ptr [ebx + 068h]
sub eax, edx
cmp eax, 01000h
jbe short loc_7e0c23
loc_7e0c20:
mov dword ptr [ebx + 058h], esi
loc_7e0c23:
mov eax, dword ptr [ebx + 070h]
cmp eax, 3
jb near ptr loc_7e0e21
cmp dword ptr [ebx + 058h], eax
ja near ptr loc_7e0e21
mov ecx, dword ptr [ebx + 064h]
mov edx, dword ptr [ebx + 06Ch]
mov esi, dword ptr [ebx + 0169Ch]
lea edi, [ecx + edx*1 - 3]
mov edx, dword ptr [ebx + 01698h]
mov cl, al
mov ax, word ptr [ebx + 064h]
sub ax, word ptr [ebx + 05Ch]
sub cl, 3
mov byte ptr [esp + 01Ch], cl
dec eax
mov word ptr [esi + edx*2], ax
mov edx, dword ptr [ebx + 01690h]
mov esi, dword ptr [ebx + 01698h]
add eax, 0FFFFh
mov byte ptr [edx + esi*1], cl
mov ecx, dword ptr [ebx + 01698h]
inc ecx
xor edx, edx
mov dword ptr [ebx + 01698h], ecx
mov ecx, dword ptr [esp + 01Ch]
and ecx, 0FFh
mov dl, byte ptr [ecx + unk_883f70]
inc word ptr [ebx + edx*4 + 0490h]
cmp ax, 0100h
lea ecx, [ebx + edx*4 + 0490h]
jae short loc_7e0cbd
and eax, 0FFFFh
xor ecx, ecx
mov cl, byte ptr [eax + unk_883d70]
mov eax, ecx
jmp short loc_7e0ccf
loc_7e0cbd:
and eax, 0FFFFh
shr eax, 7
xor edx, edx
mov dl, byte ptr [eax + unk_883e70]
mov eax, edx
loc_7e0ccf:
inc word ptr [ebx + eax*4 + 0980h]
mov eax, dword ptr [ebx + 01694h]
mov ebp, dword ptr [ebx + 01698h]
dec eax
xor ecx, ecx
cmp ebp, eax
mov eax, dword ptr [ebx + 070h]
mov edx, 1
sete cl
mov ebp, ecx
mov ecx, dword ptr [ebx + 06Ch]
sub edx, eax
add ecx, edx
add eax, -2
mov dword ptr [ebx + 06Ch], ecx
mov dword ptr [ebx + 070h], eax
loc_7e0d05:
mov ecx, dword ptr [ebx + 064h]
inc ecx
mov esi, ecx
mov dword ptr [ebx + 064h], ecx
cmp esi, edi
ja short loc_7e0d54
mov eax, dword ptr [ebx + 040h]
mov ecx, dword ptr [ebx + 050h]
shl eax, cl
mov ecx, dword ptr [ebx + 030h]
xor edx, edx
mov dl, byte ptr [ecx + esi*1 + 2]
mov ecx, dword ptr [ebx + 04Ch]
xor eax, edx
mov edx, dword ptr [ebx + 03Ch]
and eax, ecx
xor ecx, ecx
mov dword ptr [ebx + 040h], eax
mov cx, word ptr [edx + eax*2]
mov eax, dword ptr [ebx + 02Ch]
mov edx, dword ptr [ebx + 038h]
and eax, esi
mov dword ptr [esp + 010h], ecx
mov word ptr [edx + eax*2], cx
mov eax, dword ptr [ebx + 040h]
mov ecx, dword ptr [ebx + 03Ch]
mov dx, word ptr [ebx + 064h]
mov word ptr [ecx + eax*2], dx
loc_7e0d54:
mov eax, dword ptr [ebx + 070h]
dec eax
mov dword ptr [ebx + 070h], eax
jne short loc_7e0d05
mov edx, dword ptr [ebx + 064h]
mov dword ptr [ebx + 060h], 0
inc edx
mov dword ptr [ebx + 058h], 2
test ebp, ebp
mov dword ptr [ebx + 064h], edx
mov eax, edx
je near ptr loc_7e0b33
mov edx, dword ptr [ebx + 054h]
test edx, edx
jl short loc_7e0d8a
mov ecx, dword ptr [ebx + 030h]
add ecx, edx
jmp short loc_7e0d8c
loc_7e0d8a:
xor ecx, ecx
loc_7e0d8c:
sub eax, edx
push 0
push eax
push ecx
push ebx
call near ptr sub_7e7d00
mov eax, dword ptr [ebx + 064h]
add esp, 010h
mov dword ptr [ebx + 054h], eax
mov eax, dword ptr [ebx]
mov esi, dword ptr [eax + 01Ch]
mov ecx, dword ptr [eax + 010h]
mov edx, dword ptr [esi + 014h]
cmp edx, ecx
jbe short loc_7e0db2
mov edx, ecx
loc_7e0db2:
test edx, edx
je short loc_7e0e0a
mov esi, dword ptr [esi + 010h]
mov edi, dword ptr [eax + 0Ch]
mov ecx, edx
mov ebp, ecx
shr ecx, 2
rep movsd
mov ecx, ebp
and ecx, 3
rep movsb
mov edi, dword ptr [eax + 0Ch]
mov ecx, dword ptr [eax + 01Ch]
add edi, edx
mov dword ptr [eax + 0Ch], edi
mov esi, dword ptr [ecx + 010h]
add esi, edx
mov dword ptr [ecx + 010h], esi
mov ebp, dword ptr [eax + 014h]
mov edi, dword ptr [eax + 010h]
mov ecx, dword ptr [eax + 01Ch]
add ebp, edx
sub edi, edx
mov dword ptr [eax + 014h], ebp
mov dword ptr [eax + 010h], edi
mov esi, dword ptr [ecx + 014h]
sub esi, edx
mov dword ptr [ecx + 014h], esi
mov eax, dword ptr [eax + 01Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
jne short loc_7e0e0a
mov ecx, dword ptr [eax + 8]
mov dword ptr [eax + 010h], ecx
loc_7e0e0a:
mov edx, dword ptr [ebx]
mov eax, dword ptr [edx + 010h]
test eax, eax
jne near ptr loc_7e0b33
loc_7e0e17:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 8
ret
loc_7e0e21:
mov eax, dword ptr [ebx + 060h]
test eax, eax
je near ptr loc_7e0f35
mov eax, dword ptr [ebx + 064h]
mov ecx, dword ptr [ebx + 030h]
mov edx, dword ptr [ebx + 01698h]
mov al, byte ptr [eax + ecx*1 - 1]
mov ecx, dword ptr [ebx + 0169Ch]
mov byte ptr [esp + 014h], al
mov word ptr [ecx + edx*2], 0
mov edx, dword ptr [ebx + 01690h]
mov ecx, dword ptr [ebx + 01698h]
mov byte ptr [edx + ecx*1], al
mov edx, dword ptr [esp + 014h]
mov ebp, dword ptr [ebx + 01698h]
and edx, 0FFh
inc ebp
lea eax, [ebx + edx*4 + 08Ch]
mov dword ptr [ebx + 01698h], ebp
inc word ptr [eax]
mov eax, dword ptr [ebx + 01694h]
mov ecx, dword ptr [ebx + 01698h]
dec eax
cmp ecx, eax
jne near ptr loc_7e0f22
mov ecx, dword ptr [ebx + 054h]
test ecx, ecx
jl short loc_7e0e9f
mov eax, dword ptr [ebx + 030h]
add eax, ecx
jmp short loc_7e0ea1
loc_7e0e9f:
xor eax, eax
loc_7e0ea1:
mov edx, dword ptr [ebx + 064h]
push 0
sub edx, ecx
push edx
push eax
push ebx
call near ptr sub_7e7d00
mov eax, dword ptr [ebx + 064h]
add esp, 010h
mov dword ptr [ebx + 054h], eax
mov eax, dword ptr [ebx]
mov esi, dword ptr [eax + 01Ch]
mov ecx, dword ptr [eax + 010h]
mov edx, dword ptr [esi + 014h]
cmp edx, ecx
jbe short loc_7e0eca
mov edx, ecx
loc_7e0eca:
test edx, edx
je short loc_7e0f22
mov esi, dword ptr [esi + 010h]
mov edi, dword ptr [eax + 0Ch]
mov ecx, edx
mov ebp, ecx
shr ecx, 2
rep movsd
mov ecx, ebp
and ecx, 3
rep movsb
mov edi, dword ptr [eax + 0Ch]
mov ecx, dword ptr [eax + 01Ch]
add edi, edx
mov dword ptr [eax + 0Ch], edi
mov esi, dword ptr [ecx + 010h]
add esi, edx
mov dword ptr [ecx + 010h], esi
mov ebp, dword ptr [eax + 014h]
mov edi, dword ptr [eax + 010h]
mov ecx, dword ptr [eax + 01Ch]
add ebp, edx
sub edi, edx
mov dword ptr [eax + 014h], ebp
mov dword ptr [eax + 010h], edi
mov esi, dword ptr [ecx + 014h]
sub esi, edx
mov dword ptr [ecx + 014h], esi
mov eax, dword ptr [eax + 01Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
jne short loc_7e0f22
mov ecx, dword ptr [eax + 8]
mov dword ptr [eax + 010h], ecx
loc_7e0f22:
mov edx, dword ptr [ebx + 064h]
mov ecx, dword ptr [ebx + 06Ch]
inc edx
dec ecx
mov dword ptr [ebx + 064h], edx
mov dword ptr [ebx + 06Ch], ecx
jmp near ptr loc_7e0e0a
loc_7e0f35:
mov ecx, dword ptr [ebx + 064h]
mov eax, dword ptr [ebx + 06Ch]
inc ecx
dec eax
mov dword ptr [ebx + 060h], 1
mov dword ptr [ebx + 064h], ecx
mov dword ptr [ebx + 06Ch], eax
jmp near ptr loc_7e0b33
loc_7e0f4f:
mov eax, dword ptr [ebx + 060h]
test eax, eax
je short loc_7e0fad
mov eax, dword ptr [ebx + 064h]
mov ecx, dword ptr [ebx + 030h]
mov edx, dword ptr [ebx + 01698h]
mov al, byte ptr [eax + ecx*1 - 1]
mov ecx, dword ptr [ebx + 0169Ch]
mov byte ptr [esp + 01Ch], al
mov word ptr [ecx + edx*2], 0
mov edx, dword ptr [ebx + 01690h]
mov ecx, dword ptr [ebx + 01698h]
mov byte ptr [edx + ecx*1], al
mov edx, dword ptr [esp + 01Ch]
mov edi, dword ptr [ebx + 01698h]
and edx, 0FFh
inc edi
lea eax, [ebx + edx*4 + 08Ch]
mov dword ptr [ebx + 01698h], edi
inc word ptr [eax]
mov dword ptr [ebx + 060h], 0
loc_7e0fad:
mov esi, dword ptr [ebx + 054h]
test esi, esi
jl short loc_7e0fbb
mov eax, dword ptr [ebx + 030h]
add eax, esi
jmp short loc_7e0fbd
loc_7e0fbb:
xor eax, eax
loc_7e0fbd:
mov edx, dword ptr [esp + 020h]
xor ecx, ecx
cmp edx, 4
mov edx, dword ptr [ebx + 064h]
sete cl
sub edx, esi
push ecx
push edx
push eax
push ebx
call near ptr sub_7e7d00
mov eax, dword ptr [ebx + 064h]
add esp, 010h
mov dword ptr [ebx + 054h], eax
mov eax, dword ptr [ebx]
mov esi, dword ptr [eax + 01Ch]
mov ecx, dword ptr [eax + 010h]
mov edx, dword ptr [esi + 014h]
cmp edx, ecx
jbe short loc_7e0ff1
mov edx, ecx
loc_7e0ff1:
test edx, edx
je short loc_7e1049
mov esi, dword ptr [esi + 010h]
mov edi, dword ptr [eax + 0Ch]
mov ecx, edx
mov ebp, ecx
shr ecx, 2
rep movsd
mov ecx, ebp
and ecx, 3
rep movsb
mov edi, dword ptr [eax + 0Ch]
mov ecx, dword ptr [eax + 01Ch]
add edi, edx
mov dword ptr [eax + 0Ch], edi
mov esi, dword ptr [ecx + 010h]
add esi, edx
mov dword ptr [ecx + 010h], esi
mov ebp, dword ptr [eax + 014h]
mov edi, dword ptr [eax + 010h]
mov ecx, dword ptr [eax + 01Ch]
add ebp, edx
sub edi, edx
mov dword ptr [eax + 014h], ebp
mov dword ptr [eax + 010h], edi
mov esi, dword ptr [ecx + 014h]
sub esi, edx
mov dword ptr [ecx + 014h], esi
mov eax, dword ptr [eax + 01Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
jne short loc_7e1049
mov ecx, dword ptr [eax + 8]
mov dword ptr [eax + 010h], ecx
loc_7e1049:
mov edx, dword ptr [ebx]
mov eax, dword ptr [edx + 010h]
test eax, eax
jne short loc_7e106a
mov esi, dword ptr [esp + 020h]
xor eax, eax
cmp esi, 4
pop edi
setne al
dec eax
pop esi
pop ebp
and eax, 2
pop ebx
add esp, 8
ret
loc_7e106a:
mov ecx, dword ptr [esp + 020h]
xor eax, eax
cmp ecx, 4
pop edi
sete al
pop esi
pop ebp
lea eax, [eax + eax*1 + 1]
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
