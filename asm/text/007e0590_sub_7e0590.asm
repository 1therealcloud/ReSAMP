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
public sub_7e0590
public loc_7e05a1
public loc_7e05ca
public loc_7e05d2
public loc_7e061c
public loc_7e0647
public loc_7e06cd
public loc_7e06df
public loc_7e071a
public loc_7e0775
public loc_7e07a6
public loc_7e0811
public loc_7e0814
public loc_7e082a
public loc_7e082c
public loc_7e0856
public loc_7e08b2
public loc_7e08c0
public loc_7e08ca
public loc_7e08d8
public loc_7e08da
public loc_7e090f
public loc_7e0967
public loc_7e0989
.text segment byte public use32 'CODE'
sub_7e0590:
sub esp, 8
push ebx
push ebp
mov ebp, dword ptr [esp + 014h]
push esi
push edi
xor edi, edi
mov dword ptr [esp + 010h], edi
loc_7e05a1:
mov eax, dword ptr [ebp + 06Ch]
cmp eax, 0106h
jae short loc_7e05d2
push ebp
call near ptr sub_7e03f0
mov eax, dword ptr [ebp + 06Ch]
add esp, 4
cmp eax, 0106h
jae short loc_7e05ca
mov ecx, dword ptr [esp + 020h]
test ecx, ecx
je near ptr loc_7e08c0
loc_7e05ca:
test eax, eax
je near ptr loc_7e08ca
loc_7e05d2:
cmp eax, 3
jb short loc_7e061c
mov eax, dword ptr [ebp + 040h]
mov ecx, dword ptr [ebp + 050h]
mov edx, dword ptr [ebp + 064h]
mov esi, dword ptr [ebp + 04Ch]
shl eax, cl
mov ecx, dword ptr [ebp + 030h]
xor ebx, ebx
xor edi, edi
mov bl, byte ptr [ecx + edx*1 + 2]
mov ecx, dword ptr [ebp + 03Ch]
xor eax, ebx
and eax, esi
mov dword ptr [ebp + 040h], eax
mov di, word ptr [ecx + eax*2]
mov eax, dword ptr [ebp + 02Ch]
mov ecx, dword ptr [ebp + 038h]
and eax, edx
mov dword ptr [esp + 010h], edi
mov word ptr [ecx + eax*2], di
mov edx, dword ptr [ebp + 040h]
mov eax, dword ptr [ebp + 03Ch]
mov cx, word ptr [ebp + 064h]
mov word ptr [eax + edx*2], cx
loc_7e061c:
test edi, edi
je short loc_7e0647
mov edx, dword ptr [ebp + 064h]
mov eax, dword ptr [ebp + 024h]
sub edx, edi
sub eax, 0106h
cmp edx, eax
ja short loc_7e0647
cmp dword ptr [ebp + 080h], 2
je short loc_7e0647
push edi
push ebp
call near ptr sub_7e09b0
add esp, 8
mov dword ptr [ebp + 058h], eax
loc_7e0647:
mov eax, dword ptr [ebp + 058h]
cmp eax, 3
jb near ptr loc_7e07a6
mov edx, dword ptr [ebp + 01698h]
mov esi, dword ptr [ebp + 0169Ch]
mov cl, al
mov ax, word ptr [ebp + 064h]
sub ax, word ptr [ebp + 068h]
sub cl, 3
mov byte ptr [esp + 01Ch], cl
mov word ptr [esi + edx*2], ax
mov edx, dword ptr [ebp + 01690h]
mov esi, dword ptr [ebp + 01698h]
add eax, 0FFFFh
mov byte ptr [edx + esi*1], cl
mov ecx, dword ptr [ebp + 01698h]
inc ecx
xor edx, edx
mov dword ptr [ebp + 01698h], ecx
mov ecx, dword ptr [esp + 01Ch]
and ecx, 0FFh
mov dl, byte ptr [ecx + unk_883f70]
inc word ptr [ebp + edx*4 + 0490h]
cmp ax, 0100h
lea ecx, [ebp + edx*4 + 0490h]
jae short loc_7e06cd
and eax, 0FFFFh
xor ecx, ecx
mov cl, byte ptr [eax + unk_883d70]
mov eax, ecx
jmp short loc_7e06df
loc_7e06cd:
and eax, 0FFFFh
shr eax, 7
xor edx, edx
mov dl, byte ptr [eax + unk_883e70]
mov eax, edx
loc_7e06df:
inc word ptr [ebp + eax*4 + 0980h]
mov eax, dword ptr [ebp + 01694h]
mov edx, dword ptr [ebp + 01698h]
mov ebx, dword ptr [ebp + 06Ch]
dec eax
xor ecx, ecx
cmp edx, eax
mov eax, dword ptr [ebp + 058h]
mov edx, dword ptr [ebp + 078h]
sete cl
sub ebx, eax
mov esi, ecx
cmp eax, edx
mov dword ptr [ebp + 06Ch], ebx
mov ecx, ebx
ja short loc_7e0775
cmp ecx, 3
jb short loc_7e0775
dec eax
mov dword ptr [ebp + 058h], eax
loc_7e071a:
mov eax, dword ptr [ebp + 064h]
mov edi, dword ptr [ebp + 040h]
inc eax
xor ecx, ecx
mov dword ptr [ebp + 064h], eax
mov edx, eax
mov eax, dword ptr [ebp + 030h]
mov cl, byte ptr [edx + eax*1 + 2]
mov eax, ecx
mov ecx, dword ptr [ebp + 050h]
shl edi, cl
mov ecx, dword ptr [ebp + 03Ch]
xor eax, edi
mov edi, dword ptr [ebp + 04Ch]
and eax, edi
xor edi, edi
mov dword ptr [ebp + 040h], eax
mov di, word ptr [ecx + eax*2]
mov ecx, dword ptr [ebp + 02Ch]
mov eax, dword ptr [ebp + 038h]
and edx, ecx
mov dword ptr [esp + 010h], edi
mov word ptr [eax + edx*2], di
mov ecx, dword ptr [ebp + 040h]
mov edx, dword ptr [ebp + 03Ch]
mov ax, word ptr [ebp + 064h]
mov word ptr [edx + ecx*2], ax
mov eax, dword ptr [ebp + 058h]
dec eax
mov dword ptr [ebp + 058h], eax
jne short loc_7e071a
jmp near ptr loc_7e0811
loc_7e0775:
mov ecx, dword ptr [ebp + 064h]
mov edx, dword ptr [ebp + 030h]
add ecx, eax
xor eax, eax
add edx, ecx
mov dword ptr [ebp + 064h], ecx
mov ecx, dword ptr [ebp + 050h]
mov dword ptr [ebp + 058h], 0
mov al, byte ptr [edx]
mov dword ptr [ebp + 040h], eax
shl eax, cl
xor ecx, ecx
mov cl, byte ptr [edx + 1]
xor eax, ecx
mov ecx, dword ptr [ebp + 04Ch]
and eax, ecx
mov dword ptr [ebp + 040h], eax
jmp short loc_7e0814
loc_7e07a6:
mov edx, dword ptr [ebp + 064h]
mov eax, dword ptr [ebp + 030h]
mov ecx, dword ptr [ebp + 01698h]
mov al, byte ptr [edx + eax*1]
mov edx, dword ptr [ebp + 0169Ch]
mov byte ptr [esp + 014h], al
mov word ptr [edx + ecx*2], 0
mov ecx, dword ptr [ebp + 01690h]
mov edx, dword ptr [ebp + 01698h]
mov byte ptr [ecx + edx*1], al
mov eax, dword ptr [esp + 014h]
mov esi, dword ptr [ebp + 01698h]
and eax, 0FFh
inc esi
xor edx, edx
lea eax, [ebp + eax*4 + 08Ch]
mov dword ptr [ebp + 01698h], esi
inc word ptr [eax]
mov ecx, dword ptr [ebp + 01694h]
mov esi, dword ptr [ebp + 01698h]
dec ecx
cmp esi, ecx
mov ecx, dword ptr [ebp + 06Ch]
sete dl
dec ecx
mov esi, edx
mov dword ptr [ebp + 06Ch], ecx
loc_7e0811:
inc dword ptr [ebp + 064h]
loc_7e0814:
test esi, esi
je near ptr loc_7e05a1
mov ecx, dword ptr [ebp + 054h]
test ecx, ecx
jl short loc_7e082a
mov eax, dword ptr [ebp + 030h]
add eax, ecx
jmp short loc_7e082c
loc_7e082a:
xor eax, eax
loc_7e082c:
mov edx, dword ptr [ebp + 064h]
push 0
sub edx, ecx
push edx
push eax
push ebp
call near ptr sub_7e7d00
mov eax, dword ptr [ebp + 064h]
add esp, 010h
mov dword ptr [ebp + 054h], eax
mov eax, dword ptr [ebp]
mov esi, dword ptr [eax + 01Ch]
mov ecx, dword ptr [eax + 010h]
mov edx, dword ptr [esi + 014h]
cmp edx, ecx
jbe short loc_7e0856
mov edx, ecx
loc_7e0856:
test edx, edx
je short loc_7e08b2
mov esi, dword ptr [esi + 010h]
mov edi, dword ptr [eax + 0Ch]
mov ecx, edx
mov ebx, ecx
shr ecx, 2
rep movsd
mov ecx, ebx
and ecx, 3
rep movsb
mov edi, dword ptr [eax + 0Ch]
mov ecx, dword ptr [eax + 01Ch]
add edi, edx
mov dword ptr [eax + 0Ch], edi
mov esi, dword ptr [ecx + 010h]
add esi, edx
mov dword ptr [ecx + 010h], esi
mov ebx, dword ptr [eax + 014h]
mov edi, dword ptr [eax + 010h]
mov ecx, dword ptr [eax + 01Ch]
add ebx, edx
sub edi, edx
mov dword ptr [eax + 014h], ebx
mov dword ptr [eax + 010h], edi
mov esi, dword ptr [ecx + 014h]
mov edi, dword ptr [esp + 010h]
sub esi, edx
mov dword ptr [ecx + 014h], esi
mov eax, dword ptr [eax + 01Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
jne short loc_7e08b2
mov ecx, dword ptr [eax + 8]
mov dword ptr [eax + 010h], ecx
loc_7e08b2:
mov edx, dword ptr [ebp]
mov eax, dword ptr [edx + 010h]
test eax, eax
jne near ptr loc_7e05a1
loc_7e08c0:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 8
ret
loc_7e08ca:
mov ecx, dword ptr [ebp + 054h]
test ecx, ecx
jl short loc_7e08d8
mov eax, dword ptr [ebp + 030h]
add eax, ecx
jmp short loc_7e08da
loc_7e08d8:
xor eax, eax
loc_7e08da:
mov esi, dword ptr [esp + 020h]
xor edx, edx
cmp esi, 4
sete dl
push edx
mov edx, dword ptr [ebp + 064h]
sub edx, ecx
push edx
push eax
push ebp
call near ptr sub_7e7d00
mov eax, dword ptr [ebp + 064h]
add esp, 010h
mov dword ptr [ebp + 054h], eax
mov eax, dword ptr [ebp]
mov esi, dword ptr [eax + 01Ch]
mov ecx, dword ptr [eax + 010h]
mov edx, dword ptr [esi + 014h]
cmp edx, ecx
jbe short loc_7e090f
mov edx, ecx
loc_7e090f:
test edx, edx
je short loc_7e0967
mov esi, dword ptr [esi + 010h]
mov edi, dword ptr [eax + 0Ch]
mov ecx, edx
mov ebx, ecx
shr ecx, 2
rep movsd
mov ecx, ebx
and ecx, 3
rep movsb
mov edi, dword ptr [eax + 0Ch]
mov ecx, dword ptr [eax + 01Ch]
add edi, edx
mov dword ptr [eax + 0Ch], edi
mov esi, dword ptr [ecx + 010h]
add esi, edx
mov dword ptr [ecx + 010h], esi
mov ebx, dword ptr [eax + 014h]
mov edi, dword ptr [eax + 010h]
mov ecx, dword ptr [eax + 01Ch]
add ebx, edx
sub edi, edx
mov dword ptr [eax + 014h], ebx
mov dword ptr [eax + 010h], edi
mov esi, dword ptr [ecx + 014h]
sub esi, edx
mov dword ptr [ecx + 014h], esi
mov eax, dword ptr [eax + 01Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
jne short loc_7e0967
mov ecx, dword ptr [eax + 8]
mov dword ptr [eax + 010h], ecx
loc_7e0967:
mov edx, dword ptr [ebp]
mov eax, dword ptr [edx + 010h]
test eax, eax
jne short loc_7e0989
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
loc_7e0989:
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
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
