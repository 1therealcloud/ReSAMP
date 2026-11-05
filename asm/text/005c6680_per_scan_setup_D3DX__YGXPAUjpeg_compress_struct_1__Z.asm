.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jdiv_round_up@D3DX@@YGJJJ@Z:near
public ?per_scan_setup@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
public loc_5c66cf
public loc_5c66e7
public loc_5c66f2
public loc_5c6717
public loc_5c6770
public loc_5c67a1
public loc_5c67b1
public loc_5c67d2
public loc_5c67d6
public loc_5c67f7
public loc_5c681a
public loc_5c683b
public loc_5c6841
.text segment byte public use32 'CODE'
?per_scan_setup@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
mov eax, dword ptr [esi + 0E4h]
sub esp, 8
push ebx
mov ebx, 1
cmp eax, ebx
push edi
jne short loc_5c66e7
mov ecx, dword ptr [esi + 0E8h]
mov eax, dword ptr [ecx + 01Ch]
mov dword ptr [esi + 0F8h], eax
mov edx, dword ptr [ecx + 020h]
mov dword ptr [esi + 0FCh], edx
mov edi, dword ptr [ecx + 0Ch]
mov eax, dword ptr [ecx + 020h]
xor edx, edx
div edi
mov dword ptr [ecx + 034h], ebx
mov dword ptr [ecx + 038h], ebx
mov dword ptr [ecx + 03Ch], ebx
mov dword ptr [ecx + 040h], 8
mov dword ptr [ecx + 044h], ebx
test edx, edx
jne short loc_5c66cf
mov edx, edi
loc_5c66cf:
mov dword ptr [ecx + 048h], edx
mov dword ptr [esi + 0100h], ebx
mov dword ptr [esi + 0104h], 0
jmp near ptr loc_5c681a
loc_5c66e7:
xor edi, edi
cmp eax, edi
jle short loc_5c66f2
cmp eax, 4
jle short loc_5c6717
loc_5c66f2:
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 01Ah
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 0E4h]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [esi]
mov dword ptr [eax + 01Ch], 4
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c6717:
mov edx, dword ptr [esi + 0D8h]
mov eax, dword ptr [esi + 01Ch]
shl edx, 3
push edx
push eax
call near ptr ?jdiv_round_up@D3DX@@YGJJJ@Z
mov ecx, dword ptr [esi + 0DCh]
mov edx, dword ptr [esi + 020h]
shl ecx, 3
push ecx
push edx
mov dword ptr [esi + 0F8h], eax
call near ptr ?jdiv_round_up@D3DX@@YGJJJ@Z
mov dword ptr [esi + 0FCh], eax
mov eax, dword ptr [esi + 0E4h]
add esp, 010h
cmp eax, edi
mov dword ptr [esi + 0100h], edi
mov dword ptr [esp + 8], edi
jle near ptr loc_5c681a
lea eax, [esi + 0E8h]
mov dword ptr [esp + 0Ch], eax
push ebp
nop
loc_5c6770:
mov ecx, dword ptr [esp + 010h]
mov ecx, dword ptr [ecx]
mov edi, dword ptr [ecx + 8]
mov eax, dword ptr [ecx + 01Ch]
lea edx, [edi*8]
mov ebp, dword ptr [ecx + 0Ch]
mov dword ptr [ecx + 040h], edx
xor edx, edx
div edi
mov ebx, ebp
imul ebx, edi
mov dword ptr [ecx + 034h], edi
mov dword ptr [ecx + 038h], ebp
mov dword ptr [ecx + 03Ch], ebx
test edx, edx
jne short loc_5c67a1
mov edx, edi
loc_5c67a1:
mov eax, dword ptr [ecx + 020h]
mov dword ptr [ecx + 044h], edx
xor edx, edx
div ebp
test edx, edx
jne short loc_5c67b1
mov edx, ebp
loc_5c67b1:
mov dword ptr [ecx + 048h], edx
mov eax, dword ptr [esi + 0100h]
add eax, ebx
cmp eax, 0Ah
jle short loc_5c67d2
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 0Dh
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
loc_5c67d2:
test ebx, ebx
jle short loc_5c67f7
loc_5c67d6:
mov eax, dword ptr [esi + 0100h]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + eax*4 + 0104h], ecx
mov ecx, dword ptr [esi + 0100h]
inc ecx
dec ebx
mov dword ptr [esi + 0100h], ecx
jne short loc_5c67d6
loc_5c67f7:
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [esi + 0E4h]
inc eax
add edx, 4
cmp eax, ecx
mov dword ptr [esp + 0Ch], eax
mov dword ptr [esp + 010h], edx
jl near ptr loc_5c6770
pop ebp
loc_5c681a:
mov ecx, dword ptr [esi + 0C0h]
test ecx, ecx
pop edi
pop ebx
jle short loc_5c6841
mov eax, dword ptr [esi + 0F8h]
imul eax, ecx
cmp eax, 0FFFFh
jl short loc_5c683b
mov eax, 0FFFFh
loc_5c683b:
mov dword ptr [esi + 0BCh], eax
loc_5c6841:
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
