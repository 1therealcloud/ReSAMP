.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?compress_output@D3DX@@YGHPAUjpeg_compress_struct@1@PAPAPAE@Z_0
public loc_5c8250
public loc_5c8289
public loc_5c82a0
public loc_5c82b3
public loc_5c82d1
public loc_5c82ec
public loc_5c8310
public loc_5c832c
public loc_5c8350
public loc_5c835d
public loc_5c8370
public loc_5c8391
public loc_5c83b4
public loc_5c83e0
public loc_5c840d
public loc_5c8424
public loc_5c8438
public loc_5c843a
public loc_5c8463
public loc_5c848b
.text segment byte public use32 'CODE'
?compress_output@D3DX@@YGHPAUjpeg_compress_struct@1@PAPAPAE@Z_0:
sub esp, 060h
push ebx
mov ebx, dword ptr [esp + 068h]
mov eax, dword ptr [ebx + 0F8h]
dec eax
mov dword ptr [esp + 020h], eax
mov eax, dword ptr [ebx + 0E0h]
dec eax
push ebp
mov ebp, dword ptr [ebx + 0148h]
push esi
mov dword ptr [esp + 02Ch], eax
mov eax, dword ptr [ebx + 0E4h]
xor esi, esi
test eax, eax
push edi
mov dword ptr [esp + 014h], ebp
jle short loc_5c8289
lea edi, [ebx + 0E8h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5c8250:
mov eax, dword ptr [edi]
mov ecx, dword ptr [eax + 0Ch]
mov ebp, dword ptr [ebp + 8]
mov eax, dword ptr [eax + 4]
imul ebp, ecx
mov edx, dword ptr [ebx + 4]
push 0
push ecx
push ebp
mov ebp, dword ptr [esp + 020h]
mov ecx, dword ptr [ebp + 018h]
mov eax, dword ptr [ecx + eax*4]
push eax
push ebx
call dword ptr [edx + 020h]
add esp, 014h
mov dword ptr [esp + esi*4 + 038h], eax
mov eax, dword ptr [ebx + 0E4h]
inc esi
add edi, 4
cmp esi, eax
jl short loc_5c8250
loc_5c8289:
mov eax, dword ptr [ebp + 010h]
cmp eax, dword ptr [ebp + 014h]
mov dword ptr [esp + 010h], eax
jge near ptr loc_5c8438
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5c82a0:
mov esi, dword ptr [ebp + 0Ch]
cmp esi, dword ptr [ebx + 0F8h]
mov dword ptr [esp + 028h], esi
jae near ptr loc_5c840d
loc_5c82b3:
mov eax, dword ptr [ebx + 0E4h]
xor ecx, ecx
cmp eax, ecx
mov dword ptr [esp + 01Ch], ecx
jle near ptr loc_5c83e0
add ebx, 0E8h
mov dword ptr [esp + 024h], ebx
loc_5c82d1:
mov edi, dword ptr [ebx]
mov eax, dword ptr [edi + 034h]
mov edx, dword ptr [esp + 02Ch]
mov ebp, eax
imul ebp, esi
cmp esi, edx
mov dword ptr [esp + 034h], ebp
mov ebx, eax
jb short loc_5c82ec
mov ebx, dword ptr [edi + 044h]
loc_5c82ec:
mov edx, dword ptr [edi + 038h]
xor eax, eax
test edx, edx
mov dword ptr [esp + 020h], eax
jle near ptr loc_5c83b4
mov edx, dword ptr [esp + 010h]
shl edx, 2
mov dword ptr [esp + 018h], edx
jmp short loc_5c8310
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5c8310:
mov edx, dword ptr [esp + 030h]
mov esi, dword ptr [esp + 014h]
cmp dword ptr [esi + 8], edx
jb short loc_5c832c
mov edx, dword ptr [esp + 010h]
add eax, edx
cmp eax, dword ptr [edi + 048h]
jl short loc_5c832c
xor edx, edx
jmp short loc_5c835d
loc_5c832c:
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + eax*4 + 038h]
mov esi, dword ptr [esp + 018h]
mov eax, ebp
shl eax, 7
add eax, dword ptr [edx + esi*1]
xor edx, edx
test ebx, ebx
jle short loc_5c835d
mov esi, ebx
mov edx, ebx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5c8350:
mov dword ptr [esp + ecx*4 + 048h], eax
inc ecx
add eax, 080h
dec esi
jne short loc_5c8350
loc_5c835d:
cmp edx, dword ptr [edi + 034h]
jge short loc_5c8391
mov eax, dword ptr [esp + 014h]
lea esi, [eax + ecx*4 + 01Ch]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5c8370:
mov eax, dword ptr [esi]
mov ebp, dword ptr [esp + ecx*4 + 044h]
mov dword ptr [esp + ecx*4 + 048h], eax
mov bp, word ptr [ebp]
inc ecx
add esi, 4
mov word ptr [eax], bp
mov eax, dword ptr [edi + 034h]
inc edx
cmp edx, eax
jl short loc_5c8370
mov ebp, dword ptr [esp + 034h]
loc_5c8391:
mov eax, dword ptr [esp + 020h]
mov esi, dword ptr [esp + 018h]
mov edx, dword ptr [edi + 038h]
inc eax
add esi, 4
cmp eax, edx
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 018h], esi
jl near ptr loc_5c8310
mov esi, dword ptr [esp + 028h]
loc_5c83b4:
mov eax, dword ptr [esp + 01Ch]
mov ebx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 074h]
mov edi, dword ptr [edx + 0E4h]
inc eax
add ebx, 4
cmp eax, edi
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 024h], ebx
jl near ptr loc_5c82d1
mov ebp, dword ptr [esp + 014h]
mov ebx, edx
loc_5c83e0:
mov eax, dword ptr [ebx + 015Ch]
lea ecx, [esp + 048h]
push ecx
push ebx
call dword ptr [eax + 4]
add esp, 8
test al, al
je short loc_5c8424
mov eax, dword ptr [ebx + 0F8h]
inc esi
cmp esi, eax
mov dword ptr [esp + 028h], esi
jb near ptr loc_5c82b3
mov eax, dword ptr [esp + 010h]
loc_5c840d:
xor edx, edx
mov dword ptr [ebp + 0Ch], edx
mov ecx, dword ptr [ebp + 014h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jl near ptr loc_5c82a0
jmp short loc_5c843a
loc_5c8424:
mov edx, dword ptr [esp + 010h]
pop edi
mov dword ptr [ebp + 0Ch], esi
pop esi
mov dword ptr [ebp + 010h], edx
pop ebp
xor al, al
pop ebx
add esp, 060h
ret
loc_5c8438:
xor edx, edx
loc_5c843a:
inc dword ptr [ebp + 8]
mov esi, dword ptr [ebx + 0E4h]
mov ecx, dword ptr [ebx + 0148h]
mov eax, 1
cmp esi, eax
jle short loc_5c8463
pop edi
pop esi
pop ebp
mov dword ptr [ecx + 014h], eax
mov dword ptr [ecx + 0Ch], edx
mov dword ptr [ecx + 010h], edx
pop ebx
add esp, 060h
ret
loc_5c8463:
mov esi, dword ptr [ebx + 0E0h]
mov edi, dword ptr [ecx + 8]
dec esi
cmp edi, esi
mov esi, dword ptr [ebx + 0E8h]
jae short loc_5c848b
mov esi, dword ptr [esi + 0Ch]
pop edi
mov dword ptr [ecx + 014h], esi
pop esi
pop ebp
mov dword ptr [ecx + 0Ch], edx
mov dword ptr [ecx + 010h], edx
pop ebx
add esp, 060h
ret
loc_5c848b:
mov esi, dword ptr [esi + 048h]
pop edi
mov dword ptr [ecx + 014h], esi
pop esi
pop ebp
mov dword ptr [ecx + 0Ch], edx
mov dword ptr [ecx + 010h], edx
pop ebx
add esp, 060h
ret
db 090h
.text ends
end
