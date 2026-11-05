.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_idct_float@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAFPAPAEI@Z:near
extern unk_86b708:byte
extern unk_86b710:byte
extern unk_86b718:byte
extern unk_86b720:byte
extern unk_86b728:byte
extern unk_86b730:byte
extern unk_86b738:byte
extern unk_86b740:byte
extern unk_86b748:byte
public ?start_pass@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
public loc_5c9546
public loc_5c9565
public loc_5c9580
public loc_5c9591
public loc_5c95d5
public loc_5c95e0
public loc_5c96e0
public loc_5c96fc
.text segment byte public use32 'CODE'
?start_pass@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
sub esp, 0Ch
push ebp
push esi
mov esi, dword ptr [esp + 018h]
mov edx, dword ptr [esi + 024h]
mov eax, dword ptr [esi + 019Ch]
mov ecx, dword ptr [esi + 0C4h]
xor ebp, ebp
cmp edx, ebp
mov dword ptr [esp + 8], ebp
mov dword ptr [esp + 018h], ebp
mov dword ptr [esp + 0Ch], ebp
jle near ptr loc_5c96fc
push ebx
push edi
lea edi, [ecx + 024h]
lea ebx, [eax + 014h]
loc_5c9546:
cmp dword ptr [edi], 8
je short loc_5c9565
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 7
mov ecx, dword ptr [esi]
mov edx, dword ptr [edi]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
jmp short loc_5c9591
loc_5c9565:
mov eax, dword ptr [esi + 044h]
sub eax, 2
je short loc_5c9580
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 030h
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
jmp short loc_5c9591
loc_5c9580:
mov ebp, 2
mov dword ptr [esp + 020h], offset ?jpeg_idct_float@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAFPAPAEI@Z
mov dword ptr [esp + 010h], ebp
loc_5c9591:
mov eax, dword ptr [esp + 020h]
mov dword ptr [ebx - 010h], eax
mov al, byte ptr [edi + 0Ch]
test al, al
je near ptr loc_5c96e0
cmp dword ptr [ebx], ebp
je near ptr loc_5c96e0
mov eax, dword ptr [edi + 028h]
test eax, eax
je near ptr loc_5c96e0
mov ecx, ebp
sub ecx, 2
mov dword ptr [ebx], ebp
je short loc_5c95d5
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 030h
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
jmp near ptr loc_5c96e0
loc_5c95d5:
mov ecx, dword ptr [edi + 02Ch]
mov edx, offset unk_86b708
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5c95e0:
movzx ebp, word ptr [eax]
mov dword ptr [esp + 018h], ebp
add eax, 2
add ecx, 4
fild dword ptr [esp + 018h]
add eax, 2
add ecx, 4
add eax, 2
fmul qword ptr [edx]
add ecx, 4
add eax, 2
add ecx, 4
fmul qword ptr ds:[unk_86b708]
add eax, 2
fstp dword ptr [ecx - 010h]
movzx ebp, word ptr [eax - 8]
mov dword ptr [esp + 018h], ebp
add ecx, 4
add eax, 2
fild dword ptr [esp + 018h]
add ecx, 4
add eax, 2
add ecx, 4
fmul qword ptr [edx]
add edx, 8
add eax, 2
add ecx, 4
cmp edx, offset unk_86b748
fmul qword ptr ds:[unk_86b710]
fstp dword ptr [ecx - 01Ch]
movzx ebp, word ptr [eax - 0Ch]
mov dword ptr [esp + 018h], ebp
fild dword ptr [esp + 018h]
fmul qword ptr [edx - 8]
fmul qword ptr ds:[unk_86b718]
fstp dword ptr [ecx - 018h]
movzx ebp, word ptr [eax - 0Ah]
mov dword ptr [esp + 018h], ebp
fild dword ptr [esp + 018h]
fmul qword ptr [edx - 8]
fmul qword ptr ds:[unk_86b720]
fstp dword ptr [ecx - 014h]
movzx ebp, word ptr [eax - 8]
mov dword ptr [esp + 018h], ebp
fild dword ptr [esp + 018h]
fmul qword ptr [edx - 8]
fmul qword ptr ds:[unk_86b728]
fstp dword ptr [ecx - 010h]
movzx ebp, word ptr [eax - 6]
mov dword ptr [esp + 018h], ebp
fild dword ptr [esp + 018h]
fmul qword ptr [edx - 8]
fmul qword ptr ds:[unk_86b730]
fstp dword ptr [ecx - 0Ch]
movzx ebp, word ptr [eax - 4]
mov dword ptr [esp + 018h], ebp
fild dword ptr [esp + 018h]
fmul qword ptr [edx - 8]
fmul qword ptr ds:[unk_86b738]
fstp dword ptr [ecx - 8]
movzx ebp, word ptr [eax - 2]
mov dword ptr [esp + 018h], ebp
fild dword ptr [esp + 018h]
fmul qword ptr [edx - 8]
fmul qword ptr ds:[unk_86b740]
fstp dword ptr [ecx - 4]
jl near ptr loc_5c95e0
mov ebp, dword ptr [esp + 010h]
loc_5c96e0:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esi + 024h]
inc eax
add ebx, 4
add edi, 054h
cmp eax, ecx
mov dword ptr [esp + 014h], eax
jl near ptr loc_5c9546
pop edi
pop ebx
loc_5c96fc:
pop esi
pop ebp
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
