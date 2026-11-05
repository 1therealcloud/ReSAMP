.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?expand_right_edge@D3DX@@YGXPAPAEHII@Z:near
public ?int_downsample@D3DX@@YGXPAUjpeg_compress_struct@1@PAUjpeg_component_info@1@PAPAE2@Z
public loc_5c7b60
public loc_5c7b80
public loc_5c7b90
public loc_5c7ba0
public loc_5c7bad
public loc_5c7bbb
public loc_5c7bdf
public loc_5c7c04
.text segment byte public use32 'CODE'
?int_downsample@D3DX@@YGXPAUjpeg_compress_struct@1@PAUjpeg_component_info@1@PAPAE2@Z:
sub esp, 020h
mov ecx, dword ptr [esp + 024h]
push ebx
mov ebx, dword ptr [esp + 02Ch]
mov eax, dword ptr [ebx + 01Ch]
shl eax, 3
mov dword ptr [esp + 4], eax
mov eax, dword ptr [ecx + 0D8h]
cdq
idiv dword ptr [ebx + 8]
push ebp
push esi
push edi
mov edi, dword ptr [ecx + 0DCh]
mov ecx, dword ptr [ecx + 01Ch]
mov esi, eax
mov eax, edi
cdq
idiv dword ptr [ebx + 0Ch]
mov ebp, eax
imul eax, esi
mov dword ptr [esp + 02Ch], eax
cdq
sub eax, edx
sar eax, 1
mov dword ptr [esp + 028h], eax
mov eax, esi
imul eax, dword ptr [esp + 010h]
push eax
push ecx
push edi
mov edi, dword ptr [esp + 048h]
push edi
mov dword ptr [esp + 034h], ebp
call near ptr ?expand_right_edge@D3DX@@YGXPAPAEHII@Z
mov eax, dword ptr [ebx + 0Ch]
xor ecx, ecx
add esp, 010h
test eax, eax
mov dword ptr [esp + 020h], ecx
jle near ptr loc_5c7c04
mov dword ptr [esp + 034h], edi
jmp short loc_5c7b60
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_5c7b60:
mov edx, dword ptr [esp + 040h]
mov eax, dword ptr [edx + ecx*4]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esp + 010h]
xor ebx, ebx
test eax, eax
jbe short loc_5c7bdf
mov dword ptr [esp + 01Ch], eax
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5c7b80:
xor edi, edi
test ebp, ebp
jle short loc_5c7bbb
mov edx, dword ptr [esp + 034h]
mov dword ptr [esp + 014h], ebp
mov edi, edi
loc_5c7b90:
mov eax, dword ptr [edx]
add eax, ebx
test esi, esi
jle short loc_5c7bad
mov ecx, esi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5c7ba0:
movzx ebp, byte ptr [eax]
add edi, ebp
inc eax
dec ecx
jne short loc_5c7ba0
mov ebp, dword ptr [esp + 024h]
loc_5c7bad:
mov eax, dword ptr [esp + 014h]
add edx, 4
dec eax
mov dword ptr [esp + 014h], eax
jne short loc_5c7b90
loc_5c7bbb:
mov ecx, dword ptr [esp + 028h]
lea eax, [edi + ecx*1]
cdq
idiv dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 018h]
inc ecx
add ebx, esi
mov dword ptr [esp + 018h], ecx
mov byte ptr [ecx - 1], al
dec dword ptr [esp + 01Ch]
jne short loc_5c7b80
mov ecx, dword ptr [esp + 020h]
loc_5c7bdf:
mov edi, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 038h]
lea eax, [ebp*4]
add edi, eax
mov eax, dword ptr [edx + 0Ch]
inc ecx
cmp ecx, eax
mov dword ptr [esp + 034h], edi
mov dword ptr [esp + 020h], ecx
jl near ptr loc_5c7b60
loc_5c7c04:
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
db 090h,090h,090h,090h
.text ends
end
