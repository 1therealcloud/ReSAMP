.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jpeg_make_d_derived_tbl@D3DX@@YGXPAUjpeg_decompress_struct@1@HHPAPAUd_derived_tbl@1@@Z
public loc_5c97ae
public loc_5c97c9
public loc_5c97d0
public loc_5c97e9
public loc_5c97f6
public loc_5c980c
public loc_5c982a
public loc_5c9843
public loc_5c9847
public loc_5c985a
public loc_5c986b
public loc_5c989c
public loc_5c98c2
public loc_5c98d0
public loc_5c98e2
public loc_5c9907
public loc_5c9916
public loc_5c9920
public loc_5c994f
public loc_5c9956
public loc_5c9990
public loc_5c99b0
public loc_5c99d5
public loc_5c99eb
public loc_5c9a01
public loc_5c9a23
public loc_5c9a31
public loc_5c9a49
public loc_5c9a4e
.text segment byte public use32 'CODE'
?jpeg_make_d_derived_tbl@D3DX@@YGXPAUjpeg_decompress_struct@1@HHPAPAUd_derived_tbl@1@@Z:
sub esp, 0520h
push ebx
push esi
mov esi, dword ptr [esp + 0534h]
test esi, esi
push edi
mov ebx, 032h
jl short loc_5c97ae
cmp esi, 4
jl short loc_5c97c9
loc_5c97ae:
mov edi, dword ptr [esp + 0530h]
mov eax, dword ptr [edi]
mov dword ptr [eax + 014h], ebx
mov ecx, dword ptr [edi]
mov dword ptr [ecx + 018h], esi
mov edx, dword ptr [edi]
push edi
call dword ptr [edx]
add esp, 4
jmp short loc_5c97d0
loc_5c97c9:
mov edi, dword ptr [esp + 0530h]
loc_5c97d0:
mov al, byte ptr [esp + 0534h]
test al, al
push ebp
je short loc_5c97e9
mov ebp, dword ptr [edi + esi*4 + 0A0h]
mov dword ptr [esp + 014h], ebp
jmp short loc_5c97f6
loc_5c97e9:
mov eax, dword ptr [edi + esi*4 + 0B0h]
mov dword ptr [esp + 014h], eax
mov ebp, eax
loc_5c97f6:
test ebp, ebp
jne short loc_5c980c
mov ecx, dword ptr [edi]
mov dword ptr [ecx + 014h], ebx
mov edx, dword ptr [edi]
mov dword ptr [edx + 018h], esi
mov eax, dword ptr [edi]
push edi
call dword ptr [eax]
add esp, 4
loc_5c980c:
mov esi, dword ptr [esp + 0540h]
cmp dword ptr [esi], 0
jne short loc_5c982a
mov ecx, dword ptr [edi + 4]
push 0590h
push 1
push edi
call dword ptr [ecx]
add esp, 0Ch
mov dword ptr [esi], eax
loc_5c982a:
mov eax, dword ptr [esi]
mov ebx, 1
mov dword ptr [esp + 018h], eax
mov dword ptr [eax + 08Ch], ebp
xor esi, esi
mov dword ptr [esp + 010h], ebx
jmp short loc_5c9847
loc_5c9843:
mov ebp, dword ptr [esp + 014h]
loc_5c9847:
movzx ebp, byte ptr [ebx + ebp*1]
test ebp, ebp
jl short loc_5c985a
lea edx, [esi + ebp*1]
cmp edx, 0100h
jle short loc_5c986b
loc_5c985a:
mov eax, dword ptr [edi]
mov dword ptr [eax + 014h], 8
mov ecx, dword ptr [edi]
push edi
call dword ptr [ecx]
add esp, 4
loc_5c986b:
test ebp, ebp
je short loc_5c989c
mov bh, bl
mov al, bl
mov ecx, ebp
mov edx, ecx
shr ecx, 2
lea edi, [esp + esi*1 + 028h]
mov eax, ebx
shl eax, 010h
mov ax, bx
mov ebx, dword ptr [esp + 010h]
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov edi, dword ptr [esp + 0534h]
add esi, ebp
loc_5c989c:
inc ebx
cmp ebx, 010h
mov dword ptr [esp + 010h], ebx
jle short loc_5c9843
mov byte ptr [esp + esi*1 + 028h], 0
mov al, byte ptr [esp + 028h]
xor ebx, ebx
xor edi, edi
test al, al
mov dword ptr [esp + 024h], esi
movzx ebp, al
je short loc_5c9916
lea eax, [esp + 028h]
loc_5c98c2:
movzx eax, byte ptr [eax]
cmp eax, ebp
jne short loc_5c98e2
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5c98d0:
movzx ecx, byte ptr [esp + edi*1 + 029h]
mov dword ptr [esp + edi*4 + 012Ch], ebx
inc edi
inc ebx
cmp ecx, ebp
je short loc_5c98d0
loc_5c98e2:
mov edx, 1
mov ecx, ebp
shl edx, cl
cmp ebx, edx
jl short loc_5c9907
mov eax, dword ptr [esp + 0534h]
mov ecx, dword ptr [eax]
mov dword ptr [ecx + 014h], 8
mov edx, dword ptr [eax]
push eax
call dword ptr [edx]
add esp, 4
loc_5c9907:
mov cl, byte ptr [esp + edi*1 + 028h]
lea eax, [esp + edi*1 + 028h]
shl ebx, 1
inc ebp
test cl, cl
jne short loc_5c98c2
loc_5c9916:
xor ecx, ecx
mov eax, 1
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5c9920:
mov esi, dword ptr [esp + 014h]
cmp byte ptr [eax + esi*1], 0
mov edx, dword ptr [esp + 018h]
je short loc_5c994f
mov ebp, dword ptr [esp + ecx*4 + 012Ch]
mov edi, ecx
sub edi, ebp
mov dword ptr [edx + eax*4 + 048h], edi
movzx edi, byte ptr [eax + esi*1]
add ecx, edi
mov edi, dword ptr [esp + ecx*4 + 0128h]
mov dword ptr [edx + eax*4], edi
jmp short loc_5c9956
loc_5c994f:
mov dword ptr [edx + eax*4], 0FFFFFFFFh
loc_5c9956:
inc eax
cmp eax, 010h
jle short loc_5c9920
mov edx, dword ptr [esp + 018h]
xor eax, eax
lea edi, [edx + 090h]
mov dword ptr [edx + 044h], 0FFFFFh
mov ecx, 0100h
rep stosd
xor edx, edx
mov ecx, 7
mov dword ptr [esp + 020h], edx
mov edi, 1
mov dword ptr [esp + 010h], ecx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5c9990:
mov al, byte ptr [edi + esi*1]
mov ebx, 1
db 03Ah,0C3h ; cmp al, bl
mov dword ptr [esp + 01Ch], ebx
jb short loc_5c9a01
shl ebx, cl
lea ebp, [edx + esi*1 + 011h]
jmp short loc_5c99b0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_5c99b0:
mov eax, dword ptr [esp + edx*4 + 012Ch]
mov ecx, dword ptr [esp + 010h]
shl eax, cl
test ebx, ebx
jle short loc_5c99eb
mov ecx, dword ptr [esp + 018h]
lea edx, [eax + ecx*1 + 0490h]
lea eax, [ecx + eax*4 + 090h]
mov esi, ebx
loc_5c99d5:
mov dword ptr [eax], edi
mov cl, byte ptr [ebp]
add eax, 4
mov byte ptr [edx], cl
inc edx
dec esi
jne short loc_5c99d5
mov edx, dword ptr [esp + 020h]
mov esi, dword ptr [esp + 014h]
loc_5c99eb:
inc dword ptr [esp + 01Ch]
movzx eax, byte ptr [edi + esi*1]
mov ecx, dword ptr [esp + 01Ch]
inc edx
inc ebp
cmp ecx, eax
mov dword ptr [esp + 020h], edx
jle short loc_5c99b0
loc_5c9a01:
mov ecx, dword ptr [esp + 010h]
inc edi
dec ecx
mov dword ptr [esp + 010h], ecx
jns short loc_5c9990
mov al, byte ptr [esp + 0538h]
test al, al
pop ebp
je short loc_5c9a4e
mov ebx, dword ptr [esp + 020h]
xor edi, edi
test ebx, ebx
jle short loc_5c9a4e
loc_5c9a23:
movzx eax, byte ptr [esi + edi*1 + 011h]
test eax, eax
jl short loc_5c9a31
cmp eax, 0Fh
jle short loc_5c9a49
loc_5c9a31:
mov eax, dword ptr [esp + 0530h]
mov ecx, dword ptr [eax]
mov dword ptr [ecx + 014h], 8
mov edx, dword ptr [eax]
push eax
call dword ptr [edx]
add esp, 4
loc_5c9a49:
inc edi
cmp edi, ebx
jl short loc_5c9a23
loc_5c9a4e:
pop edi
pop esi
pop ebx
add esp, 0520h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
