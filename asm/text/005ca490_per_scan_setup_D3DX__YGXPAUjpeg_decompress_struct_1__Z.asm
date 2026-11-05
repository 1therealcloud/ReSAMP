.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jdiv_round_up@D3DX@@YGJJJ@Z:near
public ?per_scan_setup@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
public loc_5ca4de
public loc_5ca4f7
public loc_5ca502
public loc_5ca527
public loc_5ca580
public loc_5ca5b0
public loc_5ca5c0
public loc_5ca5e1
public loc_5ca5e5
public loc_5ca606
public loc_5ca629
.text segment byte public use32 'CODE'
?per_scan_setup@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
mov eax, dword ptr [esi + 0124h]
sub esp, 8
push ebx
mov ebx, 1
cmp eax, ebx
push edi
jne short loc_5ca4f7
mov ecx, dword ptr [esi + 0128h]
mov eax, dword ptr [ecx + 01Ch]
mov dword ptr [esi + 0138h], eax
mov edx, dword ptr [ecx + 020h]
mov dword ptr [esi + 013Ch], edx
mov eax, dword ptr [ecx + 024h]
mov edi, dword ptr [ecx + 0Ch]
mov dword ptr [ecx + 040h], eax
mov eax, dword ptr [ecx + 020h]
xor edx, edx
div edi
mov dword ptr [ecx + 034h], ebx
mov dword ptr [ecx + 038h], ebx
mov dword ptr [ecx + 03Ch], ebx
mov dword ptr [ecx + 044h], ebx
test edx, edx
jne short loc_5ca4de
mov edx, edi
loc_5ca4de:
mov dword ptr [ecx + 048h], edx
pop edi
mov dword ptr [esi + 0140h], ebx
mov dword ptr [esi + 0144h], 0
pop ebx
add esp, 8
ret
loc_5ca4f7:
xor edi, edi
cmp eax, edi
jle short loc_5ca502
cmp eax, 4
jle short loc_5ca527
loc_5ca502:
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 01Ah
mov edx, dword ptr [esi]
mov eax, dword ptr [esi + 0124h]
mov dword ptr [edx + 018h], eax
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 01Ch], 4
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
loc_5ca527:
mov eax, dword ptr [esi + 0110h]
mov ecx, dword ptr [esi + 01Ch]
shl eax, 3
push eax
push ecx
call near ptr ?jdiv_round_up@D3DX@@YGJJJ@Z
mov edx, dword ptr [esi + 0114h]
shl edx, 3
mov dword ptr [esi + 0138h], eax
mov eax, dword ptr [esi + 020h]
push edx
push eax
call near ptr ?jdiv_round_up@D3DX@@YGJJJ@Z
mov dword ptr [esi + 013Ch], eax
mov eax, dword ptr [esi + 0124h]
add esp, 010h
cmp eax, edi
mov dword ptr [esi + 0140h], edi
mov dword ptr [esp + 8], edi
jle near ptr loc_5ca629
lea ecx, [esi + 0128h]
mov dword ptr [esp + 0Ch], ecx
push ebp
nop
loc_5ca580:
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [edx]
mov edi, dword ptr [ecx + 8]
mov eax, dword ptr [ecx + 024h]
imul eax, edi
mov ebp, dword ptr [ecx + 0Ch]
mov dword ptr [ecx + 040h], eax
mov eax, dword ptr [ecx + 01Ch]
xor edx, edx
div edi
mov ebx, ebp
imul ebx, edi
mov dword ptr [ecx + 034h], edi
mov dword ptr [ecx + 038h], ebp
mov dword ptr [ecx + 03Ch], ebx
test edx, edx
jne short loc_5ca5b0
mov edx, edi
loc_5ca5b0:
mov eax, dword ptr [ecx + 020h]
mov dword ptr [ecx + 044h], edx
xor edx, edx
div ebp
test edx, edx
jne short loc_5ca5c0
mov edx, ebp
loc_5ca5c0:
mov dword ptr [ecx + 048h], edx
mov ecx, dword ptr [esi + 0140h]
add ecx, ebx
cmp ecx, 0Ah
jle short loc_5ca5e1
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 0Dh
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5ca5e1:
test ebx, ebx
jle short loc_5ca606
loc_5ca5e5:
mov ecx, dword ptr [esi + 0140h]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esi + ecx*4 + 0144h], edx
mov ecx, dword ptr [esi + 0140h]
inc ecx
dec ebx
mov dword ptr [esi + 0140h], ecx
jne short loc_5ca5e5
loc_5ca606:
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [esi + 0124h]
inc eax
add edx, 4
cmp eax, ecx
mov dword ptr [esp + 0Ch], eax
mov dword ptr [esp + 010h], edx
jl near ptr loc_5ca580
pop ebp
loc_5ca629:
pop edi
pop ebx
add esp, 8
ret
db 090h
.text ends
end
