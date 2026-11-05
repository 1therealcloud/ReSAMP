.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?make_funny_pointers@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
public loc_5ca986
public loc_5ca992
public loc_5ca9d3
public loc_5ca9f5
public loc_5caa20
public loc_5caa3b
public loc_5caa50
public loc_5caa5a
public loc_5caa86
.text segment byte public use32 'CODE'
?make_funny_pointers@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
sub esp, 020h
push ebp
push esi
mov esi, dword ptr [esp + 02Ch]
mov eax, dword ptr [esi + 0118h]
mov edx, dword ptr [esi + 024h]
mov ecx, dword ptr [esi + 0184h]
xor ebp, ebp
test edx, edx
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esi + 0C4h]
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 8], ebp
jle near ptr loc_5caa86
lea edx, [eax + 0Ch]
push ebx
lea eax, [ecx + 8]
push edi
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 014h], eax
jmp short loc_5ca992
loc_5ca986:
mov ecx, dword ptr [esp + 028h]
mov esi, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 018h]
loc_5ca992:
mov eax, dword ptr [edx + 018h]
imul eax, dword ptr [edx]
cdq
idiv dword ptr [esi + 0118h]
mov esi, dword ptr [esp + 020h]
mov edx, dword ptr [ecx + 020h]
mov ebx, dword ptr [edx + ebp*4]
mov ecx, dword ptr [ecx + 024h]
mov edx, dword ptr [esp + 014h]
mov ecx, dword ptr [ecx + ebp*4]
mov edi, dword ptr [edx]
add esi, 2
mov dword ptr [esp + 024h], ebx
imul esi, eax
test esi, esi
jle short loc_5ca9f5
mov ebp, edi
sub ebp, ecx
sub ebx, ecx
mov edx, ecx
mov dword ptr [esp + 02Ch], ebx
mov dword ptr [esp + 01Ch], esi
loc_5ca9d3:
mov ebx, dword ptr [edx + ebp*1]
mov esi, dword ptr [esp + 02Ch]
mov dword ptr [edx], ebx
mov dword ptr [esi + edx*1], ebx
mov esi, dword ptr [esp + 01Ch]
add edx, 4
dec esi
mov dword ptr [esp + 01Ch], esi
jne short loc_5ca9d3
mov ebx, dword ptr [esp + 024h]
mov ebp, dword ptr [esp + 010h]
loc_5ca9f5:
lea edx, [eax + eax*1]
test edx, edx
jle short loc_5caa3b
mov edx, dword ptr [esp + 020h]
mov esi, eax
imul esi, edx
add edx, -2
imul edx, eax
mov ebx, edi
lea esi, [ecx + esi*4]
sub ebx, ecx
lea edx, [edi + edx*4]
sub ecx, edi
lea edi, [eax + eax*1]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5caa20:
mov ebp, dword ptr [esi + ebx*1]
mov dword ptr [ecx + edx*1], ebp
mov ebp, dword ptr [edx]
mov dword ptr [esi], ebp
add edx, 4
add esi, 4
dec edi
jne short loc_5caa20
mov ebx, dword ptr [esp + 024h]
mov ebp, dword ptr [esp + 010h]
loc_5caa3b:
test eax, eax
jle short loc_5caa5a
lea ecx, [eax*4]
mov edx, ecx
mov ecx, ebx
sub ecx, edx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5caa50:
mov edx, dword ptr [ebx]
mov dword ptr [ecx], edx
add ecx, 4
dec eax
jne short loc_5caa50
loc_5caa5a:
mov esi, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 034h]
mov ecx, dword ptr [eax + 024h]
inc ebp
add esi, 4
add edx, 054h
cmp ebp, ecx
mov dword ptr [esp + 010h], ebp
mov dword ptr [esp + 014h], esi
mov dword ptr [esp + 018h], edx
jl near ptr loc_5ca986
pop edi
pop ebx
loc_5caa86:
pop esi
pop ebp
add esp, 020h
ret
db 090h,090h,090h,090h
.text ends
end
