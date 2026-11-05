.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jpeg_make_c_derived_tbl@D3DX@@YGXPAUjpeg_compress_struct@1@HHPAPAUc_derived_tbl@1@@Z
public loc_5c440f
public loc_5c442a
public loc_5c4431
public loc_5c4446
public loc_5c444e
public loc_5c4468
public loc_5c4486
public loc_5c44a0
public loc_5c44b7
public loc_5c44c8
public loc_5c44f9
public loc_5c4520
public loc_5c4530
public loc_5c4542
public loc_5c4567
public loc_5c4576
public loc_5c45b0
public loc_5c45c9
public loc_5c45e1
public loc_5c45fb
.text segment byte public use32 'CODE'
?jpeg_make_c_derived_tbl@D3DX@@YGXPAUjpeg_compress_struct@1@HHPAPAUc_derived_tbl@1@@Z:
sub esp, 0514h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 052Ch]
test esi, esi
push edi
mov ebx, 032h
jl short loc_5c440f
cmp esi, 4
jl short loc_5c442a
loc_5c440f:
mov edi, dword ptr [esp + 0528h]
mov eax, dword ptr [edi]
mov dword ptr [eax + 014h], ebx
mov ecx, dword ptr [edi]
mov dword ptr [ecx + 018h], esi
mov edx, dword ptr [edi]
push edi
call dword ptr [edx]
add esp, 4
jmp short loc_5c4431
loc_5c442a:
mov edi, dword ptr [esp + 0528h]
loc_5c4431:
mov al, byte ptr [esp + 052Ch]
test al, al
je short loc_5c4446
mov eax, dword ptr [edi + esi*4 + 058h]
mov dword ptr [esp + 014h], eax
jmp short loc_5c444e
loc_5c4446:
mov ecx, dword ptr [edi + esi*4 + 068h]
mov dword ptr [esp + 014h], ecx
loc_5c444e:
mov eax, dword ptr [esp + 014h]
test eax, eax
jne short loc_5c4468
mov edx, dword ptr [edi]
mov dword ptr [edx + 014h], ebx
mov eax, dword ptr [edi]
mov dword ptr [eax + 018h], esi
mov ecx, dword ptr [edi]
push edi
call dword ptr [ecx]
add esp, 4
loc_5c4468:
mov esi, dword ptr [esp + 0534h]
cmp dword ptr [esi], 0
jne short loc_5c4486
mov edx, dword ptr [edi + 4]
push 0500h
push 1
push edi
call dword ptr [edx]
add esp, 0Ch
mov dword ptr [esi], eax
loc_5c4486:
mov eax, dword ptr [esi]
mov ebx, 1
mov dword ptr [esp + 018h], eax
xor ebp, ebp
mov dword ptr [esp + 010h], ebx
jmp short loc_5c44a0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5c44a0:
mov ecx, dword ptr [esp + 014h]
movzx esi, byte ptr [ebx + ecx*1]
test esi, esi
jl short loc_5c44b7
lea edx, [esi + ebp*1]
cmp edx, 0100h
jle short loc_5c44c8
loc_5c44b7:
mov eax, dword ptr [edi]
mov dword ptr [eax + 014h], 8
mov ecx, dword ptr [edi]
push edi
call dword ptr [ecx]
add esp, 4
loc_5c44c8:
test esi, esi
je short loc_5c44f9
mov bh, bl
mov al, bl
mov ecx, esi
mov edx, ecx
shr ecx, 2
lea edi, [esp + ebp*1 + 01Ch]
mov eax, ebx
shl eax, 010h
mov ax, bx
mov ebx, dword ptr [esp + 010h]
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov edi, dword ptr [esp + 0528h]
add ebp, esi
loc_5c44f9:
inc ebx
cmp ebx, 010h
mov dword ptr [esp + 010h], ebx
jle short loc_5c44a0
mov byte ptr [esp + ebp*1 + 01Ch], 0
mov al, byte ptr [esp + 01Ch]
xor edi, edi
xor esi, esi
test al, al
mov dword ptr [esp + 010h], ebp
movzx ebp, al
je short loc_5c4576
lea eax, [esp + 01Ch]
nop
loc_5c4520:
movzx eax, byte ptr [eax]
cmp eax, ebp
jne short loc_5c4542
jmp short loc_5c4530
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5c4530:
movzx ecx, byte ptr [esp + esi*1 + 01Dh]
mov dword ptr [esp + esi*4 + 0120h], edi
inc esi
inc edi
cmp ecx, ebp
je short loc_5c4530
loc_5c4542:
mov edx, 1
mov ecx, ebp
shl edx, cl
cmp edi, edx
jl short loc_5c4567
mov eax, dword ptr [esp + 0528h]
mov ecx, dword ptr [eax]
mov dword ptr [ecx + 014h], 8
mov edx, dword ptr [eax]
push eax
call dword ptr [edx]
add esp, 4
loc_5c4567:
mov cl, byte ptr [esp + esi*1 + 01Ch]
lea eax, [esp + esi*1 + 01Ch]
shl edi, 1
inc ebp
test cl, cl
jne short loc_5c4520
loc_5c4576:
mov ebx, dword ptr [esp + 018h]
xor eax, eax
lea ebp, [ebx + 0400h]
mov ecx, 040h
mov edi, ebp
rep stosd
mov al, byte ptr [esp + 052Ch]
neg al
sbb eax, eax
and eax, 0FFFFFF10h
add eax, 0FFh
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esp + 010h]
xor esi, esi
test eax, eax
jle short loc_5c45fb
mov edi, edi
loc_5c45b0:
mov eax, dword ptr [esp + 014h]
movzx edi, byte ptr [eax + esi*1 + 011h]
test edi, edi
jl short loc_5c45c9
cmp edi, dword ptr [esp + 018h]
jg short loc_5c45c9
cmp byte ptr [edi + ebp*1], 0
je short loc_5c45e1
loc_5c45c9:
mov eax, dword ptr [esp + 0528h]
mov ecx, dword ptr [eax]
mov dword ptr [ecx + 014h], 8
mov edx, dword ptr [eax]
push eax
call dword ptr [edx]
add esp, 4
loc_5c45e1:
mov eax, dword ptr [esp + esi*4 + 0120h]
mov cl, byte ptr [esp + esi*1 + 01Ch]
mov dword ptr [ebx + edi*4], eax
mov eax, dword ptr [esp + 010h]
inc esi
cmp esi, eax
mov byte ptr [edi + ebp*1], cl
jl short loc_5c45b0
loc_5c45fb:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0514h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
