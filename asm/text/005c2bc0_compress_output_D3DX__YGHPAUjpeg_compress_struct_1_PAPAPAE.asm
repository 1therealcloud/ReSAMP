.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?compress_output@D3DX@@YGHPAUjpeg_compress_struct@1@PAPAPAE@Z
public loc_5c2bf0
public loc_5c2c2f
public loc_5c2c40
public loc_5c2c53
public loc_5c2c73
public loc_5c2ca0
public loc_5c2cb7
public loc_5c2cca
public loc_5c2ce9
public loc_5c2d0b
public loc_5c2d37
public loc_5c2d4e
public loc_5c2d79
public loc_5c2d89
public loc_5c2db3
.text segment byte public use32 'CODE'
?compress_output@D3DX@@YGHPAUjpeg_compress_struct@1@PAPAPAE@Z:
sub esp, 02Ch
push ebx
push ebp
mov ebp, dword ptr [esp + 038h]
mov eax, dword ptr [ebp + 0E4h]
push esi
push edi
mov edi, dword ptr [ebp + 0148h]
xor esi, esi
test eax, eax
mov dword ptr [esp + 020h], edi
jle short loc_5c2c2f
lea eax, [ebp + 0E8h]
mov dword ptr [esp + 010h], eax
jmp short loc_5c2bf0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5c2bf0:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [ecx]
mov ecx, dword ptr [eax + 0Ch]
mov ebx, dword ptr [edi + 8]
mov eax, dword ptr [eax + 4]
imul ebx, ecx
mov edx, dword ptr [ebp + 4]
push 0
push ecx
mov ecx, dword ptr [edi + eax*4 + 040h]
push ebx
push ecx
push ebp
call dword ptr [edx + 020h]
mov ecx, dword ptr [esp + 024h]
add esp, 014h
mov dword ptr [esp + esi*4 + 02Ch], eax
mov eax, dword ptr [ebp + 0E4h]
inc esi
add ecx, 4
cmp esi, eax
mov dword ptr [esp + 010h], ecx
jl short loc_5c2bf0
loc_5c2c2f:
mov esi, dword ptr [edi + 010h]
cmp esi, dword ptr [edi + 014h]
mov dword ptr [esp + 024h], esi
jge near ptr loc_5c2d4e
nop
loc_5c2c40:
mov eax, dword ptr [edi + 0Ch]
cmp eax, dword ptr [ebp + 0F8h]
mov dword ptr [esp + 010h], eax
jae near ptr loc_5c2d37
loc_5c2c53:
mov eax, dword ptr [ebp + 0E4h]
xor edx, edx
xor ebx, ebx
test eax, eax
mov dword ptr [esp + 01Ch], edx
jle near ptr loc_5c2d0b
lea eax, [ebp + 0E8h]
mov dword ptr [esp + 014h], eax
loc_5c2c73:
mov ecx, dword ptr [esp + 014h]
mov edi, dword ptr [ecx]
mov ecx, dword ptr [edi + 034h]
mov eax, ecx
imul eax, dword ptr [esp + 010h]
cmp dword ptr [edi + 038h], 0
mov dword ptr [esp + 018h], 0
jle short loc_5c2ce9
mov edx, dword ptr [esp + edx*4 + 02Ch]
shl eax, 7
mov dword ptr [esp + 028h], eax
lea ebp, [edx + esi*4]
nop
loc_5c2ca0:
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [ebp]
add eax, edx
xor edx, edx
test ecx, ecx
jle short loc_5c2cca
mov ecx, dword ptr [esp + 020h]
lea esi, [ecx + ebx*4 + 018h]
loc_5c2cb7:
mov dword ptr [esi], eax
mov ecx, dword ptr [edi + 034h]
inc ebx
add esi, 4
add eax, 080h
inc edx
cmp edx, ecx
jl short loc_5c2cb7
loc_5c2cca:
mov eax, dword ptr [esp + 018h]
mov edx, dword ptr [edi + 038h]
inc eax
add ebp, 4
cmp eax, edx
mov dword ptr [esp + 018h], eax
jl short loc_5c2ca0
mov ebp, dword ptr [esp + 040h]
mov edx, dword ptr [esp + 01Ch]
mov esi, dword ptr [esp + 024h]
loc_5c2ce9:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [ebp + 0E4h]
inc edx
add ecx, 4
cmp edx, eax
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 014h], ecx
jl near ptr loc_5c2c73
mov edi, dword ptr [esp + 020h]
loc_5c2d0b:
mov edx, dword ptr [ebp + 015Ch]
lea eax, [edi + 018h]
push eax
push ebp
call dword ptr [edx + 4]
add esp, 8
test al, al
mov eax, dword ptr [esp + 010h]
je short loc_5c2d79
mov ecx, dword ptr [ebp + 0F8h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jb near ptr loc_5c2c53
loc_5c2d37:
mov dword ptr [edi + 0Ch], 0
mov eax, dword ptr [edi + 014h]
inc esi
cmp esi, eax
mov dword ptr [esp + 024h], esi
jl near ptr loc_5c2c40
loc_5c2d4e:
inc dword ptr [edi + 8]
mov edx, dword ptr [ebp + 0E4h]
mov ecx, dword ptr [ebp + 0148h]
mov eax, 1
cmp edx, eax
jle short loc_5c2d89
pop edi
pop esi
xor edx, edx
pop ebp
mov dword ptr [ecx + 014h], eax
mov dword ptr [ecx + 0Ch], edx
mov dword ptr [ecx + 010h], edx
pop ebx
add esp, 02Ch
ret
loc_5c2d79:
mov dword ptr [edi + 010h], esi
mov dword ptr [edi + 0Ch], eax
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 02Ch
ret
loc_5c2d89:
mov edx, dword ptr [ebp + 0E0h]
mov esi, dword ptr [ecx + 8]
dec edx
cmp esi, edx
mov edx, dword ptr [ebp + 0E8h]
jae short loc_5c2db3
mov edx, dword ptr [edx + 0Ch]
pop edi
pop esi
mov dword ptr [ecx + 014h], edx
xor edx, edx
pop ebp
mov dword ptr [ecx + 0Ch], edx
mov dword ptr [ecx + 010h], edx
pop ebx
add esp, 02Ch
ret
loc_5c2db3:
mov edx, dword ptr [edx + 048h]
pop edi
pop esi
mov dword ptr [ecx + 014h], edx
xor edx, edx
pop ebp
mov dword ptr [ecx + 0Ch], edx
mov dword ptr [ecx + 010h], edx
pop ebx
add esp, 02Ch
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
