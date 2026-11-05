.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?compress_output@D3DX@@YGHPAUjpeg_compress_struct@1@PAPAPAE@Z:near
extern ?jzero_far@D3DX@@YGXPAXI@Z:near
public ?compress_first_pass@D3DX@@YGHPAUjpeg_compress_struct@1@PAPAPAE@Z
public loc_5c2e1b
public loc_5c2e23
public loc_5c2e57
public loc_5c2e6d
public loc_5c2e87
public loc_5c2e91
public loc_5c2ee1
public loc_5c2eed
public loc_5c2efe
public loc_5c2f33
public loc_5c2f40
public loc_5c2f70
public loc_5c2f80
public loc_5c2f8b
public loc_5c2f9e
public loc_5c2fa6
public loc_5c2fe1
.text segment byte public use32 'CODE'
?compress_first_pass@D3DX@@YGHPAUjpeg_compress_struct@1@PAPAPAE@Z:
sub esp, 02Ch
mov eax, dword ptr [esp + 030h]
mov ecx, dword ptr [eax + 03Ch]
push ebx
mov ebx, dword ptr [eax + 0E0h]
push esi
mov esi, dword ptr [eax + 044h]
push edi
mov edi, dword ptr [eax + 0148h]
dec ebx
test ecx, ecx
mov dword ptr [esp + 028h], edi
mov dword ptr [esp + 024h], ebx
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 010h], esi
jle near ptr loc_5c2fe1
mov ecx, dword ptr [esp + 040h]
lea edx, [edi + 040h]
push ebp
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 020h], edx
jmp short loc_5c2e23
loc_5c2e1b:
mov edi, dword ptr [esp + 02Ch]
mov ebx, dword ptr [esp + 028h]
loc_5c2e23:
mov ecx, dword ptr [esi + 0Ch]
mov ebp, dword ptr [edi + 8]
mov edx, dword ptr [eax + 4]
imul ebp, ecx
push 1
push ecx
mov ecx, dword ptr [esp + 028h]
mov ecx, dword ptr [ecx]
push ebp
push ecx
push eax
call dword ptr [edx + 020h]
mov ecx, eax
mov eax, dword ptr [edi + 8]
add esp, 014h
cmp eax, ebx
mov dword ptr [esp + 018h], ecx
jae short loc_5c2e57
mov edx, dword ptr [esi + 0Ch]
mov dword ptr [esp + 010h], edx
jmp short loc_5c2e6d
loc_5c2e57:
mov edi, dword ptr [esi + 0Ch]
mov eax, dword ptr [esi + 020h]
xor edx, edx
div edi
test edx, edx
mov dword ptr [esp + 010h], edx
jne short loc_5c2e6d
mov dword ptr [esp + 010h], edi
loc_5c2e6d:
mov ebx, dword ptr [esi + 01Ch]
mov ebp, dword ptr [esi + 8]
xor edx, edx
mov eax, ebx
div ebp
mov dword ptr [esp + 01Ch], ebp
mov edi, edx
test edi, edi
jle short loc_5c2e87
sub ebp, edi
mov edi, ebp
loc_5c2e87:
mov eax, dword ptr [esp + 010h]
xor ebp, ebp
test eax, eax
jle short loc_5c2efe
loc_5c2e91:
mov esi, dword ptr [ecx + ebp*4]
mov eax, dword ptr [esp + 040h]
mov ecx, dword ptr [eax + 0158h]
push ebx
push 0
lea edx, [ebp*8]
push edx
mov edx, dword ptr [esp + 030h]
mov edx, dword ptr [edx]
push esi
push edx
mov edx, dword ptr [esp + 028h]
push edx
push eax
call dword ptr [ecx + 4]
add esp, 01Ch
test edi, edi
jle short loc_5c2eed
mov eax, ebx
mov ecx, edi
shl eax, 7
shl ecx, 7
add esi, eax
push ecx
push esi
call near ptr ?jzero_far@D3DX@@YGXPAXI@Z
mov cx, word ptr [esi - 080h]
add esp, 8
test edi, edi
jle short loc_5c2eed
mov eax, edi
loc_5c2ee1:
mov word ptr [esi], cx
add esi, 080h
dec eax
jne short loc_5c2ee1
loc_5c2eed:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 018h]
inc ebp
cmp ebp, eax
jl short loc_5c2e91
mov esi, dword ptr [esp + 014h]
loc_5c2efe:
mov eax, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 028h]
cmp dword ptr [eax + 8], edx
jne near ptr loc_5c2fa6
add ebx, edi
xor edx, edx
mov eax, ebx
div dword ptr [esp + 01Ch]
mov edx, dword ptr [esi + 0Ch]
mov dword ptr [esp + 038h], eax
mov eax, dword ptr [esp + 010h]
cmp eax, edx
mov ebp, eax
jge short loc_5c2fa6
shl ebx, 7
mov dword ptr [esp + 034h], ebx
jmp short loc_5c2f40
loc_5c2f33:
mov ecx, dword ptr [esp + 018h]
jmp short loc_5c2f40
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5c2f40:
mov edi, dword ptr [ecx + ebp*4]
mov ebx, dword ptr [ecx + ebp*4 - 4]
mov ecx, dword ptr [esp + 034h]
push ecx
push edi
call near ptr ?jzero_far@D3DX@@YGXPAXI@Z
mov eax, dword ptr [esp + 040h]
add esp, 8
test eax, eax
jbe short loc_5c2f9e
mov ecx, dword ptr [esp + 01Ch]
shl ecx, 7
mov dword ptr [esp + 010h], eax
jmp short loc_5c2f70
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5c2f70:
mov edx, dword ptr [esp + 01Ch]
test edx, edx
mov si, word ptr [ecx + ebx*1 - 080h]
jle short loc_5c2f8b
mov eax, edi
nop
loc_5c2f80:
mov word ptr [eax], si
add eax, 080h
dec edx
jne short loc_5c2f80
loc_5c2f8b:
mov eax, dword ptr [esp + 010h]
add edi, ecx
add ebx, ecx
dec eax
mov dword ptr [esp + 010h], eax
jne short loc_5c2f70
mov esi, dword ptr [esp + 014h]
loc_5c2f9e:
mov eax, dword ptr [esi + 0Ch]
inc ebp
cmp ebp, eax
jl short loc_5c2f33
loc_5c2fa6:
mov ebx, dword ptr [esp + 020h]
mov edi, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 040h]
mov ecx, 4
add ebx, ecx
add edi, ecx
mov ecx, dword ptr [edx + 03Ch]
inc eax
add esi, 054h
mov dword ptr [esp + 030h], eax
cmp eax, ecx
mov dword ptr [esp + 020h], ebx
mov dword ptr [esp + 024h], edi
mov dword ptr [esp + 014h], esi
mov eax, edx
jl near ptr loc_5c2e1b
pop ebp
loc_5c2fe1:
pop edi
pop esi
pop ebx
add esp, 02Ch
mov dword ptr [esp + 4], eax
jmp near ptr ?compress_output@D3DX@@YGHPAUjpeg_compress_struct@1@PAPAPAE@Z
.text ends
end
