.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7e03f0:near
extern sub_7e7d00:near
public sub_7e0160
public loc_7e0182
public loc_7e019e
public loc_7e01c4
public loc_7e01d7
public loc_7e01d9
public loc_7e01ff
public loc_7e0257
public loc_7e0264
public loc_7e0287
public loc_7e0289
public loc_7e02ad
public loc_7e0305
public loc_7e0312
public loc_7e031a
public loc_7e0330
public loc_7e0332
public loc_7e0362
public loc_7e03be
public loc_7e03d9
.text segment byte public use32 'CODE'
sub_7e0160:
push ecx
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
push esi
mov eax, dword ptr [ebx + 0Ch]
push edi
add eax, -5
mov dword ptr [esp + 010h], 0FFFFh
cmp eax, 0FFFFh
jae short loc_7e0182
mov dword ptr [esp + 010h], eax
loc_7e0182:
mov eax, dword ptr [ebx + 06Ch]
cmp eax, 1
ja short loc_7e019e
push ebx
call near ptr sub_7e03f0
mov eax, dword ptr [ebx + 06Ch]
add esp, 4
test eax, eax
je near ptr loc_7e031a
loc_7e019e:
mov ecx, dword ptr [ebx + 064h]
mov dword ptr [ebx + 06Ch], 0
add ecx, eax
mov eax, dword ptr [esp + 010h]
mov dword ptr [ebx + 064h], ecx
mov ecx, dword ptr [ebx + 054h]
mov edx, dword ptr [ebx + 064h]
lea eax, [ecx + eax*1]
je short loc_7e01c4
cmp edx, eax
jb near ptr loc_7e0264
loc_7e01c4:
sub edx, eax
mov dword ptr [ebx + 064h], eax
test ecx, ecx
mov dword ptr [ebx + 06Ch], edx
jl short loc_7e01d7
mov edx, dword ptr [ebx + 030h]
add edx, ecx
jmp short loc_7e01d9
loc_7e01d7:
xor edx, edx
loc_7e01d9:
sub eax, ecx
push 0
push eax
push edx
push ebx
call near ptr sub_7e7d00
mov ecx, dword ptr [ebx + 064h]
mov eax, dword ptr [ebx]
mov dword ptr [ebx + 054h], ecx
add esp, 010h
mov esi, dword ptr [eax + 01Ch]
mov ecx, dword ptr [eax + 010h]
mov edx, dword ptr [esi + 014h]
cmp edx, ecx
jbe short loc_7e01ff
mov edx, ecx
loc_7e01ff:
test edx, edx
je short loc_7e0257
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
jne short loc_7e0257
mov edx, dword ptr [eax + 8]
mov dword ptr [eax + 010h], edx
loc_7e0257:
mov eax, dword ptr [ebx]
mov ecx, dword ptr [eax + 010h]
test ecx, ecx
je near ptr loc_7e0312
loc_7e0264:
mov edx, dword ptr [ebx + 054h]
mov ecx, dword ptr [ebx + 064h]
mov eax, dword ptr [ebx + 024h]
sub ecx, edx
sub eax, 0106h
cmp ecx, eax
jb near ptr loc_7e0182
test edx, edx
jl short loc_7e0287
mov eax, dword ptr [ebx + 030h]
add eax, edx
jmp short loc_7e0289
loc_7e0287:
xor eax, eax
loc_7e0289:
push 0
push ecx
push eax
push ebx
call near ptr sub_7e7d00
mov ecx, dword ptr [ebx + 064h]
mov eax, dword ptr [ebx]
mov dword ptr [ebx + 054h], ecx
add esp, 010h
mov esi, dword ptr [eax + 01Ch]
mov ecx, dword ptr [eax + 010h]
mov edx, dword ptr [esi + 014h]
cmp edx, ecx
jbe short loc_7e02ad
mov edx, ecx
loc_7e02ad:
test edx, edx
je short loc_7e0305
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
jne short loc_7e0305
mov edx, dword ptr [eax + 8]
mov dword ptr [eax + 010h], edx
loc_7e0305:
mov eax, dword ptr [ebx]
mov ecx, dword ptr [eax + 010h]
test ecx, ecx
jne near ptr loc_7e0182
loc_7e0312:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
pop ecx
ret
loc_7e031a:
mov edi, dword ptr [esp + 01Ch]
test edi, edi
je short loc_7e0312
mov esi, dword ptr [ebx + 054h]
test esi, esi
jl short loc_7e0330
mov eax, dword ptr [ebx + 030h]
add eax, esi
jmp short loc_7e0332
loc_7e0330:
xor eax, eax
loc_7e0332:
mov edx, dword ptr [ebx + 064h]
xor ecx, ecx
cmp edi, 4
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
jbe short loc_7e0362
mov edx, ecx
loc_7e0362:
test edx, edx
je short loc_7e03be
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
mov edi, dword ptr [esp + 01Ch]
sub esi, edx
mov dword ptr [ecx + 014h], esi
mov eax, dword ptr [eax + 01Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
jne short loc_7e03be
mov ecx, dword ptr [eax + 8]
mov dword ptr [eax + 010h], ecx
loc_7e03be:
mov edx, dword ptr [ebx]
mov eax, dword ptr [edx + 010h]
test eax, eax
jne short loc_7e03d9
xor eax, eax
cmp edi, 4
setne al
pop edi
dec eax
pop esi
pop ebp
and eax, 2
pop ebx
pop ecx
ret
loc_7e03d9:
xor eax, eax
cmp edi, 4
sete al
pop edi
pop esi
pop ebp
lea eax, [eax + eax*1 + 1]
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
