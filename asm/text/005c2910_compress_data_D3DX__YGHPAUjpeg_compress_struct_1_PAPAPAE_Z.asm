.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jzero_far@D3DX@@YGXPAXI@Z:near
public ?compress_data@D3DX@@YGHPAUjpeg_compress_struct@1@PAPAPAE@Z
public loc_5c2945
public loc_5c2974
public loc_5c2980
public loc_5c2990
public loc_5c29b0
public loc_5c29bd
public loc_5c29c0
public loc_5c29f1
public loc_5c2a30
public loc_5c2a51
public loc_5c2ab1
public loc_5c2acf
public loc_5c2af3
public loc_5c2b1f
public loc_5c2b49
public loc_5c2b65
public loc_5c2b79
public loc_5c2ba3
.text segment byte public use32 'CODE'
?compress_data@D3DX@@YGHPAUjpeg_compress_struct@1@PAPAPAE@Z:
sub esp, 02Ch
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esi + 0F8h]
mov eax, dword ptr [esi + 0E0h]
mov ebx, dword ptr [esi + 0148h]
mov edx, dword ptr [ebx + 014h]
dec ecx
dec eax
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [ebx + 010h]
cmp eax, edx
push edi
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 010h], eax
jl short loc_5c2980
loc_5c2945:
inc dword ptr [ebx + 8]
mov edx, dword ptr [esi + 0E4h]
mov ecx, dword ptr [esi + 0148h]
mov eax, 1
cmp edx, eax
jle near ptr loc_5c2b79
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
loc_5c2974:
mov ecx, dword ptr [esp + 020h]
jmp short loc_5c2980
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5c2980:
mov ebp, dword ptr [ebx + 0Ch]
cmp ebp, ecx
mov dword ptr [esp + 014h], ebp
ja near ptr loc_5c2b49
nop
loc_5c2990:
mov eax, dword ptr [esi + 0E4h]
xor edi, edi
cmp eax, edi
mov dword ptr [esp + 02Ch], edi
jle near ptr loc_5c2b1f
add esi, 0E8h
mov dword ptr [esp + 030h], esi
mov edi, edi
loc_5c29b0:
cmp ebp, dword ptr [esp + 020h]
mov esi, dword ptr [esi]
jae short loc_5c29bd
mov ebp, dword ptr [esi + 034h]
jmp short loc_5c29c0
loc_5c29bd:
mov ebp, dword ptr [esi + 044h]
loc_5c29c0:
mov eax, dword ptr [esi + 040h]
imul eax, dword ptr [esp + 014h]
mov dword ptr [esp + 038h], eax
mov eax, dword ptr [esp + 010h]
shl eax, 3
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esi + 038h]
test eax, eax
mov dword ptr [esp + 024h], ebp
mov dword ptr [esp + 01Ch], 0
jle near ptr loc_5c2af3
mov eax, dword ptr [esi + 034h]
loc_5c29f1:
mov ecx, dword ptr [esp + 034h]
cmp dword ptr [ebx + 8], ecx
jb short loc_5c2a51
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 01Ch]
add edx, ecx
cmp edx, dword ptr [esi + 048h]
jl short loc_5c2a51
mov edx, dword ptr [ebx + edi*4 + 018h]
shl eax, 7
push eax
push edx
call near ptr ?jzero_far@D3DX@@YGXPAXI@Z
mov ecx, dword ptr [esi + 034h]
add esp, 8
xor eax, eax
test ecx, ecx
jle near ptr loc_5c2acf
lea ecx, [ebx + edi*4 + 018h]
jmp short loc_5c2a30
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5c2a30:
mov edx, dword ptr [ebx + edi*4 + 014h]
mov ebp, dword ptr [ecx]
mov dx, word ptr [edx]
mov word ptr [ebp], dx
mov edx, dword ptr [esi + 034h]
inc eax
add ecx, 4
cmp eax, edx
jl short loc_5c2a30
mov ebp, dword ptr [esp + 024h]
jmp near ptr loc_5c2acf
loc_5c2a51:
mov eax, dword ptr [esp + 040h]
mov ecx, dword ptr [eax + 0158h]
mov edx, dword ptr [esp + 038h]
mov eax, dword ptr [esp + 018h]
push ebp
push edx
mov edx, dword ptr [ebx + edi*4 + 018h]
push eax
mov eax, dword ptr [esi + 4]
push edx
mov edx, dword ptr [esp + 054h]
mov eax, dword ptr [edx + eax*4]
mov edx, dword ptr [esp + 050h]
push eax
push esi
push edx
call dword ptr [ecx + 4]
mov eax, dword ptr [esi + 034h]
add esp, 01Ch
cmp ebp, eax
jge short loc_5c2acf
sub eax, ebp
shl eax, 7
push eax
lea eax, [edi + ebp*1]
mov ecx, dword ptr [ebx + eax*4 + 018h]
push ecx
call near ptr ?jzero_far@D3DX@@YGXPAXI@Z
mov eax, dword ptr [esi + 034h]
add esp, 8
cmp ebp, eax
mov dword ptr [esp + 028h], ebp
jge short loc_5c2acf
lea edx, [edi + ebp*1]
lea eax, [ebx + edx*4 + 018h]
loc_5c2ab1:
mov ecx, dword ptr [eax - 4]
mov edx, dword ptr [eax]
mov cx, word ptr [ecx]
mov word ptr [edx], cx
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [esi + 034h]
inc ecx
add eax, 4
cmp ecx, edx
mov dword ptr [esp + 028h], ecx
jl short loc_5c2ab1
loc_5c2acf:
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esi + 034h]
mov edx, dword ptr [esi + 038h]
add ecx, 8
mov dword ptr [esp + 018h], ecx
mov ecx, dword ptr [esp + 01Ch]
add edi, eax
inc ecx
cmp ecx, edx
mov dword ptr [esp + 01Ch], ecx
jl near ptr loc_5c29f1
loc_5c2af3:
mov eax, dword ptr [esp + 02Ch]
mov esi, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 040h]
mov ecx, dword ptr [edx + 0E4h]
mov ebp, dword ptr [esp + 014h]
inc eax
add esi, 4
cmp eax, ecx
mov dword ptr [esp + 02Ch], eax
mov dword ptr [esp + 030h], esi
jl near ptr loc_5c29b0
mov esi, edx
loc_5c2b1f:
mov ecx, dword ptr [esi + 015Ch]
lea eax, [ebx + 018h]
push eax
push esi
call dword ptr [ecx + 4]
add esp, 8
test al, al
je short loc_5c2b65
mov eax, dword ptr [esp + 020h]
inc ebp
cmp ebp, eax
mov dword ptr [esp + 014h], ebp
jbe near ptr loc_5c2990
mov eax, dword ptr [esp + 010h]
loc_5c2b49:
mov dword ptr [ebx + 0Ch], 0
mov ecx, dword ptr [ebx + 014h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jl near ptr loc_5c2974
jmp near ptr loc_5c2945
loc_5c2b65:
mov edx, dword ptr [esp + 010h]
pop edi
pop esi
mov dword ptr [ebx + 0Ch], ebp
pop ebp
mov dword ptr [ebx + 010h], edx
xor al, al
pop ebx
add esp, 02Ch
ret
loc_5c2b79:
mov edx, dword ptr [esi + 0E0h]
mov edi, dword ptr [ecx + 8]
dec edx
cmp edi, edx
mov edx, dword ptr [esi + 0E8h]
jae short loc_5c2ba3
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
loc_5c2ba3:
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
