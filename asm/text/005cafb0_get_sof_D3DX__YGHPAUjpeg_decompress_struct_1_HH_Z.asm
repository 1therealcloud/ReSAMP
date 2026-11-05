.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?get_sof@D3DX@@YGHPAUjpeg_decompress_struct@1@HH@Z
public loc_5cafe8
public loc_5cb00b
public loc_5cb033
public loc_5cb057
public loc_5cb079
public loc_5cb09f
public loc_5cb0c1
public loc_5cb0e7
public loc_5cb14b
public loc_5cb160
public loc_5cb171
public loc_5cb18e
public loc_5cb1b0
public loc_5cb1d0
public loc_5cb1f3
public loc_5cb217
public loc_5cb245
public loc_5cb294
public loc_5cb2b0
.text segment byte public use32 'CODE'
?get_sof@D3DX@@YGHPAUjpeg_decompress_struct@1@HH@Z:
sub esp, 8
push ebx
push ebp
mov ebp, dword ptr [esi + 018h]
mov ebx, dword ptr [ebp + 4]
test ebx, ebx
push edi
mov edi, dword ptr [ebp]
mov dword ptr [esp + 010h], ebp
mov byte ptr [esi + 0C8h], al
mov byte ptr [esi + 0C9h], cl
jne short loc_5cafe8
push esi
call dword ptr [ebp + 0Ch]
add esp, 4
test al, al
je near ptr loc_5cb2b0
mov edi, dword ptr [ebp]
mov ebx, dword ptr [ebp + 4]
loc_5cafe8:
xor edx, edx
mov dh, byte ptr [edi]
dec ebx
inc edi
test ebx, ebx
mov dword ptr [esp + 0Ch], edx
jne short loc_5cb00b
push esi
call dword ptr [ebp + 0Ch]
add esp, 4
test al, al
je near ptr loc_5cb2b0
mov edi, dword ptr [ebp]
mov ebx, dword ptr [ebp + 4]
loc_5cb00b:
movzx eax, byte ptr [edi]
mov edx, dword ptr [esp + 0Ch]
add edx, eax
dec ebx
inc edi
test ebx, ebx
mov dword ptr [esp + 0Ch], edx
jne short loc_5cb033
push esi
call dword ptr [ebp + 0Ch]
add esp, 4
test al, al
je near ptr loc_5cb2b0
mov edi, dword ptr [ebp]
mov ebx, dword ptr [ebp + 4]
loc_5cb033:
movzx ecx, byte ptr [edi]
dec ebx
inc edi
test ebx, ebx
mov dword ptr [esi + 0C0h], ecx
jne short loc_5cb057
push esi
call dword ptr [ebp + 0Ch]
add esp, 4
test al, al
je near ptr loc_5cb2b0
mov edi, dword ptr [ebp]
mov ebx, dword ptr [ebp + 4]
loc_5cb057:
xor edx, edx
mov dh, byte ptr [edi]
dec ebx
inc edi
test ebx, ebx
mov dword ptr [esi + 020h], edx
jne short loc_5cb079
push esi
call dword ptr [ebp + 0Ch]
add esp, 4
test al, al
je near ptr loc_5cb2b0
mov edi, dword ptr [ebp]
mov ebx, dword ptr [ebp + 4]
loc_5cb079:
movzx eax, byte ptr [edi]
mov edx, dword ptr [esi + 020h]
add edx, eax
dec ebx
inc edi
test ebx, ebx
mov dword ptr [esi + 020h], edx
jne short loc_5cb09f
push esi
call dword ptr [ebp + 0Ch]
add esp, 4
test al, al
je near ptr loc_5cb2b0
mov edi, dword ptr [ebp]
mov ebx, dword ptr [ebp + 4]
loc_5cb09f:
xor ecx, ecx
mov ch, byte ptr [edi]
dec ebx
inc edi
test ebx, ebx
mov dword ptr [esi + 01Ch], ecx
jne short loc_5cb0c1
push esi
call dword ptr [ebp + 0Ch]
add esp, 4
test al, al
je near ptr loc_5cb2b0
mov edi, dword ptr [ebp]
mov ebx, dword ptr [ebp + 4]
loc_5cb0c1:
movzx edx, byte ptr [edi]
mov eax, dword ptr [esi + 01Ch]
add eax, edx
dec ebx
inc edi
test ebx, ebx
mov dword ptr [esi + 01Ch], eax
jne short loc_5cb0e7
push esi
call dword ptr [ebp + 0Ch]
add esp, 4
test al, al
je near ptr loc_5cb2b0
mov edi, dword ptr [ebp]
mov ebx, dword ptr [ebp + 4]
loc_5cb0e7:
movzx eax, byte ptr [edi]
mov ecx, dword ptr [esi + 017Ch]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 024h], eax
mov eax, dword ptr [esi]
add eax, 018h
mov dword ptr [eax], ecx
sub edx, 8
mov dword ptr [esp + 0Ch], edx
mov edx, dword ptr [esi + 01Ch]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [esi + 020h]
mov dword ptr [eax + 8], ecx
mov edx, dword ptr [esi + 024h]
mov dword ptr [eax + 0Ch], edx
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 064h
mov ecx, dword ptr [esi]
push 1
dec ebx
push esi
inc edi
call dword ptr [ecx + 4]
mov edx, dword ptr [esi + 0194h]
mov al, byte ptr [edx + 0Dh]
add esp, 8
test al, al
je short loc_5cb14b
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 03Ah
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5cb14b:
mov eax, dword ptr [esi + 020h]
test eax, eax
jbe short loc_5cb160
mov eax, dword ptr [esi + 01Ch]
test eax, eax
jbe short loc_5cb160
mov eax, dword ptr [esi + 024h]
test eax, eax
jg short loc_5cb171
loc_5cb160:
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 020h
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5cb171:
mov eax, dword ptr [esi + 024h]
lea ecx, [eax + eax*2]
cmp dword ptr [esp + 0Ch], ecx
je short loc_5cb18e
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 0Bh
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5cb18e:
mov eax, dword ptr [esi + 0C4h]
test eax, eax
jne short loc_5cb1b0
mov edx, dword ptr [esi + 024h]
mov ecx, dword ptr [esi + 4]
imul edx, edx, 054h
push edx
push 1
push esi
call dword ptr [ecx]
add esp, 0Ch
mov dword ptr [esi + 0C4h], eax
loc_5cb1b0:
mov eax, dword ptr [esi + 024h]
test eax, eax
mov ebp, dword ptr [esi + 0C4h]
mov dword ptr [esp + 0Ch], 0
jle near ptr loc_5cb294
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5cb1d0:
test ebx, ebx
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [ebp + 4], eax
jne short loc_5cb1f3
mov ebx, dword ptr [esp + 010h]
push esi
call dword ptr [ebx + 0Ch]
add esp, 4
test al, al
je near ptr loc_5cb2b0
mov edi, dword ptr [ebx]
mov ebx, dword ptr [ebx + 4]
loc_5cb1f3:
movzx ecx, byte ptr [edi]
dec ebx
inc edi
test ebx, ebx
mov dword ptr [ebp], ecx
jne short loc_5cb217
mov ebx, dword ptr [esp + 010h]
push esi
call dword ptr [ebx + 0Ch]
add esp, 4
test al, al
je near ptr loc_5cb2b0
mov edi, dword ptr [ebx]
mov ebx, dword ptr [ebx + 4]
loc_5cb217:
movzx eax, byte ptr [edi]
mov edx, eax
sar edx, 4
dec ebx
and edx, 0Fh
and eax, 0Fh
inc edi
test ebx, ebx
mov dword ptr [ebp + 8], edx
mov dword ptr [ebp + 0Ch], eax
jne short loc_5cb245
mov ebx, dword ptr [esp + 010h]
push esi
call dword ptr [ebx + 0Ch]
add esp, 4
test al, al
je short loc_5cb2b0
mov edi, dword ptr [ebx]
mov ebx, dword ptr [ebx + 4]
loc_5cb245:
movzx eax, byte ptr [edi]
mov ecx, dword ptr [ebp]
mov dword ptr [ebp + 010h], eax
mov eax, dword ptr [esi]
add eax, 018h
mov dword ptr [eax], ecx
mov edx, dword ptr [ebp + 8]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [ebp + 0Ch]
mov dword ptr [eax + 8], ecx
mov edx, dword ptr [ebp + 010h]
mov dword ptr [eax + 0Ch], edx
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 065h
mov ecx, dword ptr [esi]
push 1
dec ebx
push esi
inc edi
call dword ptr [ecx + 4]
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esi + 024h]
add esp, 8
inc eax
add ebp, 054h
cmp eax, ecx
mov dword ptr [esp + 0Ch], eax
jl near ptr loc_5cb1d0
loc_5cb294:
mov edx, dword ptr [esi + 0194h]
mov eax, dword ptr [esp + 010h]
mov byte ptr [edx + 0Dh], 1
mov dword ptr [eax], edi
pop edi
mov dword ptr [eax + 4], ebx
pop ebp
mov al, 1
pop ebx
add esp, 8
ret
loc_5cb2b0:
pop edi
pop ebp
xor al, al
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
